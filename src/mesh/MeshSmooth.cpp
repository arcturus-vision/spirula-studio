// MeshSmooth.cpp -- see MeshStages.h and docs/notes/mesh-smooth.md.

#include "mesh/MeshStages.h"
#include "mesh/MeshLog.h"

#include <algorithm>
#include <limits>
#include <numeric>

#ifdef _OPENMP
#include <omp.h>
#endif

namespace meshing {

namespace mmsg = spirula::i18n::msg::mesh;

namespace {

using Vec3 = std::array<float,3>;

inline Vec3 sub(const Vec3& a, const Vec3& b) { return {a[0]-b[0], a[1]-b[1], a[2]-b[2]}; }
inline float dot(const Vec3& a, const Vec3& b) { return a[0]*b[0] + a[1]*b[1] + a[2]*b[2]; }
inline Vec3 cross(const Vec3& a, const Vec3& b) {
    return {a[1]*b[2] - a[2]*b[1], a[2]*b[0] - a[0]*b[2], a[0]*b[1] - a[1]*b[0]};
}
inline Vec3 axpy(float s, const Vec3& d, const Vec3& p) {
    return {p[0] + s*d[0], p[1] + s*d[1], p[2] + s*d[2]};
}

// Ericson, Real-Time Collision Detection 5.1.5.
Vec3 closest_on_triangle(const Vec3& p, const Vec3& a, const Vec3& b, const Vec3& c) {
    const Vec3 ab = sub(b, a), ac = sub(c, a), ap = sub(p, a);
    const float d1 = dot(ab, ap), d2 = dot(ac, ap);
    if (d1 <= 0.0f && d2 <= 0.0f) return a;
    const Vec3 bp = sub(p, b);
    const float d3 = dot(ab, bp), d4 = dot(ac, bp);
    if (d3 >= 0.0f && d4 <= d3) return b;
    const float vc = d1*d4 - d3*d2;
    if (vc <= 0.0f && d1 >= 0.0f && d3 <= 0.0f) return axpy(d1 / (d1 - d3), ab, a);
    const Vec3 cp = sub(p, c);
    const float d5 = dot(ab, cp), d6 = dot(ac, cp);
    if (d6 >= 0.0f && d5 <= d6) return c;
    const float vb = d5*d2 - d1*d6;
    if (vb <= 0.0f && d2 >= 0.0f && d6 <= 0.0f) return axpy(d2 / (d2 - d6), ac, a);
    const float va = d3*d6 - d5*d4;
    if (va <= 0.0f && (d4 - d3) >= 0.0f && (d5 - d6) >= 0.0f)
        return axpy((d4 - d3) / ((d4 - d3) + (d5 - d6)), sub(c, b), b);
    const float den = 1.0f / (va + vb + vc);
    return axpy(vc * den, ac, axpy(vb * den, ab, a));
}

// Vertices on an edge with one face.
std::vector<char> open_vertices(const Mesh& mesh, const VertexFaces& vf) {
    const int nv = (int)mesh.V.size();
    std::vector<char> out(nv, 0);
    #pragma omp parallel for schedule(dynamic, 4096)
    for (int v = 0; v < nv; ++v)
        for (int i = vf.off[v]; i < vf.off[v + 1] && !out[v]; ++i)
            for (int w : mesh.F[vf.inc[i]]) {
                if (w == v) continue;
                int n = 0;
                for (int j = vf.off[v]; j < vf.off[v + 1]; ++j) {
                    const auto& g = mesh.F[vf.inc[j]];
                    n += g[0] == w || g[1] == w || g[2] == w;
                }
                if (n == 1) { out[v] = 1; break; }
            }
    return out;
}

// A vertex update may not leave an incident face more than 80 degrees off its
// filtered normal unless it brings it closer; the step is halved up to
// kFoldTries times, then the vertex stays. Without it, folds pile up.
constexpr float kFoldGuardCos = 0.17364818f;
constexpr int kFoldTries = 4;
// Share of the step towards the mean face centroid, in the tangent plane,
// where the filtered normals agree within 30 degrees: it keeps triangles even
// so they do not fold, and leaves creases sharp.
constexpr float kTangential = 1.0f;
constexpr float kTangentialFlatCos = 0.86602540f;

void set_threads(int num_threads) {
#ifdef _OPENMP
    if (num_threads > 0) omp_set_num_threads(num_threads);
#else
    (void)num_threads;
#endif
}

}  // namespace

// Zheng et al. 2011 normal filter with Sun et al. 2007's vertex update.
void bilateral_smooth(Mesh& mesh, const BilateralParams& p, int num_threads) {
    const int nv = (int)mesh.V.size();
    const int nf = (int)mesh.F.size();
    if (nv == 0 || nf == 0) return;
    set_threads(num_threads);
    const VertexFaces vf(mesh);
    const std::vector<char> pinned = open_vertices(mesh, vf);

    // faces sharing a vertex with each face
    std::vector<int> roff(nf + 1, 0), ring;
    #pragma omp parallel
    {
        std::vector<int> tmp;
        #pragma omp for schedule(dynamic, 4096)
        for (int t = 0; t < nf; ++t) {
            tmp.clear();
            for (int v : mesh.F[t])
                for (int i = vf.off[v]; i < vf.off[v + 1]; ++i)
                    if (vf.inc[i] != t) tmp.push_back(vf.inc[i]);
            std::sort(tmp.begin(), tmp.end());
            roff[t + 1] = (int)(std::unique(tmp.begin(), tmp.end()) - tmp.begin());
        }
    }
    for (int t = 0; t < nf; ++t) roff[t + 1] += roff[t];
    ring.resize(roff[nf]);
    #pragma omp parallel
    {
        std::vector<int> tmp;
        #pragma omp for schedule(dynamic, 4096)
        for (int t = 0; t < nf; ++t) {
            tmp.clear();
            for (int v : mesh.F[t])
                for (int i = vf.off[v]; i < vf.off[v + 1]; ++i)
                    if (vf.inc[i] != t) tmp.push_back(vf.inc[i]);
            std::sort(tmp.begin(), tmp.end());
            tmp.erase(std::unique(tmp.begin(), tmp.end()), tmp.end());
            std::copy(tmp.begin(), tmp.end(), ring.begin() + roff[t]);
        }
    }

    auto& V = mesh.V;
    std::vector<Vec3> N(nf), N2(nf), C(nf), V2(nv);
    std::vector<float> A(nf), ws(ring.size());
    for (int round = 0; round < p.rounds; ++round) {
        double edge_sum = 0.0;
        #pragma omp parallel for schedule(static) reduction(+:edge_sum)
        for (int t = 0; t < nf; ++t) {
            const auto& f = mesh.F[t];
            const Vec3 n = cross(sub(V[f[1]], V[f[0]]), sub(V[f[2]], V[f[0]]));
            const float l = std::sqrt(dot(n, n));
            A[t] = 0.5f * l;
            N[t] = l > 0.0f ? Vec3{n[0] / l, n[1] / l, n[2] / l} : Vec3{0.0f, 0.0f, 0.0f};
            for (int a = 0; a < 3; ++a) C[t][a] = (V[f[0]][a] + V[f[1]][a] + V[f[2]][a]) / 3.0f;
            for (int k = 0; k < 3; ++k) {
                const Vec3 e = sub(V[f[(k + 1) % 3]], V[f[k]]);
                edge_sum += std::sqrt(dot(e, e));
            }
        }
        const float sig_s = p.sigma_s_edges * (float)(edge_sum / (3.0 * nf));
        if (!(sig_s > 0.0f)) return;
        const float inv_s = 1.0f / (2.0f * sig_s * sig_s);
        const float inv_r = 1.0f / (2.0f * p.sigma_r * p.sigma_r);
        #pragma omp parallel for schedule(static)
        for (int t = 0; t < nf; ++t)
            for (int j = roff[t]; j < roff[t + 1]; ++j) {
                const Vec3 d = sub(C[t], C[ring[j]]);
                ws[j] = A[ring[j]] * std::exp(-dot(d, d) * inv_s);
            }
        for (int it = 0; it < p.normal_iters; ++it) {
            #pragma omp parallel for schedule(static)
            for (int t = 0; t < nf; ++t) {
                Vec3 s = {A[t] * N[t][0], A[t] * N[t][1], A[t] * N[t][2]};
                for (int j = roff[t]; j < roff[t + 1]; ++j) {
                    const Vec3& m = N[ring[j]];
                    const Vec3 d = sub(N[t], m);
                    const float w = ws[j] * std::exp(-dot(d, d) * inv_r);
                    for (int a = 0; a < 3; ++a) s[a] += w * m[a];
                }
                const float l = std::sqrt(dot(s, s));
                N2[t] = l > 0.0f ? Vec3{s[0] / l, s[1] / l, s[2] / l} : N[t];
            }
            N.swap(N2);
        }
        for (int it = 0; it < p.vertex_iters; ++it) {
            #pragma omp parallel for schedule(static)
            for (int t = 0; t < nf; ++t) {
                const auto& f = mesh.F[t];
                for (int a = 0; a < 3; ++a) C[t][a] = (V[f[0]][a] + V[f[1]][a] + V[f[2]][a]) / 3.0f;
            }
            #pragma omp parallel for schedule(static)
            for (int v = 0; v < nv; ++v) {
                const int n = vf.off[v + 1] - vf.off[v];
                if (pinned[v] || n == 0) { V2[v] = V[v]; continue; }
                Vec3 d = {0.0f, 0.0f, 0.0f}, lap = d, nrm = d;
                for (int i = vf.off[v]; i < vf.off[v + 1]; ++i) {
                    const int t = vf.inc[i];
                    const Vec3 e = sub(C[t], V[v]);
                    const float h = dot(N[t], e);
                    for (int a = 0; a < 3; ++a) {
                        d[a] += h * N[t][a];
                        lap[a] += e[a];
                        nrm[a] += N[t][a];
                    }
                }
                const float nl = std::sqrt(dot(nrm, nrm));
                bool flat = nl > 0.0f;
                for (int i = vf.off[v]; i < vf.off[v + 1] && flat; ++i)
                    flat = dot(N[vf.inc[i]], nrm) > kTangentialFlatCos * nl;
                if (flat) {
                    const float hn = dot(lap, nrm) / (nl * nl);
                    for (int a = 0; a < 3; ++a) d[a] += kTangential * (lap[a] - hn * nrm[a]);
                }
                float step = 1.0f / (float)n;
                V2[v] = V[v];
                for (int tries = 0; tries < kFoldTries; ++tries, step *= 0.5f) {
                    const Vec3 q = axpy(step, d, V[v]);
                    bool ok = true;
                    for (int i = vf.off[v]; i < vf.off[v + 1] && ok; ++i) {
                        const Vec3& m = N[vf.inc[i]];
                        const auto& f = mesh.F[vf.inc[i]];
                        const Vec3 &a = V[f[0]], &b = V[f[1]], &c = V[f[2]];
                        const Vec3 &a2 = f[0] == v ? q : a, &b2 = f[1] == v ? q : b,
                                   &c2 = f[2] == v ? q : c;
                        const Vec3 n0 = cross(sub(b, a), sub(c, a));
                        const Vec3 n1 = cross(sub(b2, a2), sub(c2, a2));
                        const float l0 = std::sqrt(dot(n0, n0)), l1 = std::sqrt(dot(n1, n1));
                        ok = l1 > 0.0f && (dot(n1, m) > kFoldGuardCos * l1 ||
                                           dot(n1, m) * l0 >= dot(n0, m) * l1);
                    }
                    if (ok) { V2[v] = q; break; }
                }
            }
            V.swap(V2);
        }
    }
}

void remove_small_parts(Mesh& mesh, float ratio, bool verbose) {
    const int nv = (int)mesh.V.size();
    const long nf = (long)mesh.F.size();
    if (!(ratio > 0.0f) || nv == 0 || nf == 0) return;
    std::vector<int> parent(nv);
    std::iota(parent.begin(), parent.end(), 0);
    auto find = [&](int x) {
        while (parent[x] != x) { parent[x] = parent[parent[x]]; x = parent[x]; }
        return x;
    };
    for (const auto& f : mesh.F)
        for (int k = 0; k < 2; ++k) {
            const int a = find(f[k]), b = find(f[k + 1]);
            if (a != b) parent[a] = b;
        }
    std::vector<double> area(nv, 0.0);
    for (const auto& f : mesh.F) {
        const Vec3 n = cross(sub(mesh.V[f[1]], mesh.V[f[0]]), sub(mesh.V[f[2]], mesh.V[f[0]]));
        area[find(f[0])] += 0.5 * std::sqrt((double)dot(n, n));
    }
    const double cut = ratio * *std::max_element(area.begin(), area.end());
    const bool colors = mesh.C.size() == (size_t)nv;
    std::vector<int> remap(nv, -1);
    std::vector<std::array<float,3>> newV;
    std::vector<std::array<unsigned char,3>> newC;
    std::vector<std::array<int,3>> newF;
    newF.reserve(nf);
    for (const auto& f : mesh.F) {
        if (area[find(f[0])] < cut) continue;
        std::array<int,3> g;
        for (int k = 0; k < 3; ++k) {
            int& r = remap[f[k]];
            if (r < 0) {
                r = (int)newV.size();
                newV.push_back(mesh.V[f[k]]);
                if (colors) newC.push_back(mesh.C[f[k]]);
            }
            g[k] = r;
        }
        newF.push_back(g);
    }
    const long dropped_f = nf - (long)newF.size();
    const long dropped_v = nv - (long)newV.size();
    mesh.V.swap(newV);
    mesh.F.swap(newF);
    if (colors) mesh.C.swap(newC);
    if (verbose)
        mlog::out(mlog::Stage::Cleanup, mmsg::floaters_removed,
                  {dropped_f, dropped_v, (long long)mesh.V.size(), (long long)mesh.F.size()});
}

void decimate_to(Mesh& mesh, long target_faces, float max_flip_deg, bool verbose,
                 int num_threads) {
    if (target_faces <= 0 || (long)mesh.F.size() <= target_faces) return;
    MergeLimits lim;
    lim.tol.assign(mesh.V.size(), std::numeric_limits<float>::infinity());
    lim.max_edge = lim.tol;
    lim.target_faces = target_faces;
    merge_vertices(mesh, std::move(lim), max_flip_deg, true, verbose, num_threads);
}

SurfaceIndex::SurfaceIndex(const Mesh& surface) {
    ref_.V = surface.V;
    ref_.F = surface.F;
    std::vector<int> faces(ref_.F.size());
    std::iota(faces.begin(), faces.end(), 0);
    bvh_.build(ref_, faces);
}

bool SurfaceIndex::closest(const Vec3& p, float radius, Vec3& q) const {
    if (ref_.F.empty()) return false;
    float r = std::max(radius, 1e-6f);
    for (;;) {
        const Box3 b = {p[0] - r, p[1] - r, p[2] - r, p[0] + r, p[1] + r, p[2] + r};
        float best = std::numeric_limits<float>::infinity();
        bvh_.visit(b, 0, [&](int j) {
            const auto& f = ref_.F[bvh_.face[j]];
            const Vec3 c = closest_on_triangle(p, ref_.V[f[0]], ref_.V[f[1]], ref_.V[f[2]]);
            const Vec3 d = sub(p, c);
            const float d2 = dot(d, d);
            if (d2 < best) { best = d2; q = c; }
            return false;
        });
        // anything closer than r lies in the box, so a hit within r is the closest
        if (best <= r * r) return true;
        r *= 2.0f;
        if (!(r < 1e30f)) return false;
    }
}

long SurfaceIndex::clamp(Mesh& mesh, float max_dist, int num_threads) const {
    if (!(max_dist > 0.0f)) return 0;
    set_threads(num_threads);
    const int nv = (int)mesh.V.size();
    long moved = 0;
    #pragma omp parallel for schedule(dynamic, 1024) reduction(+:moved)
    for (int v = 0; v < nv; ++v) {
        Vec3 q;
        if (!closest(mesh.V[v], max_dist, q)) continue;
        const Vec3 d = sub(mesh.V[v], q);
        const float l = std::sqrt(dot(d, d));
        if (l <= max_dist) continue;
        mesh.V[v] = axpy(max_dist / l, d, q);
        ++moved;
    }
    return moved;
}

constexpr long kPreDecimateFaces = 1000000;
constexpr int kCutRounds = 4;
constexpr BilateralParams kStrongSmooth = {2, 40, 30, 0.30f, 4.0f};
constexpr BilateralParams kLightSmooth = {1, 10, 10, 0.30f, 2.0f};

namespace {

// Strong smoothing folds a few knots over themselves; QEM cannot collapse
// through them, so they are cut out and their holes refilled first.
void cut_knots(Mesh& mesh, const MeshingConfig& cfg) {
    for (int round = 0; round < kCutRounds; ++round) {
        std::vector<char> cut;
        const long n = mark_defects(mesh, cut);
        if (n == 0) break;
        std::vector<char> was_boundary = boundary_vertices(mesh);
        const std::vector<int> kept = cut_faces(mesh, cut);
        for (size_t i = 0; i < kept.size(); ++i) was_boundary[i] = was_boundary[kept[i]];
        was_boundary.resize(kept.size());
        if (cfg.verbose)
            mlog::out(mlog::Stage::Cleanup, mmsg::defects_removed,
                      {n, (long long)mesh.V.size(), (long long)mesh.F.size()});
        split_nonmanifold_vertices(mesh, cfg.verbose);
        was_boundary.resize(mesh.V.size(), 1);
        fill_holes(mesh, cfg.fill_hole_ratio, cfg.fill_hole_max_edges, cfg.verbose, &was_boundary);
        split_nonmanifold_vertices(mesh, cfg.verbose);
        remove_floaters(mesh, cfg.floater_min_faces, cfg.verbose);
    }
}

}  // namespace

void smooth_decimate(Mesh& mesh, const MeshingConfig& cfg) {
    if (cfg.target_triangles <= 0 || mesh.F.empty()) return;
    const long target = cfg.target_triangles;
    auto step = [&](const BilateralParams& p, const SurfaceIndex& raw) {
        const auto t = Clock::now();
        bilateral_smooth(mesh, p, cfg.num_threads);
        const long moved = raw.clamp(mesh, cfg.smooth_clamp, cfg.num_threads);
        if (cfg.verbose)
            mlog::out(mlog::Stage::Quality, mmsg::smooth_result,
                      {p.rounds, mlog::num(cfg.smooth_clamp * 1000.0, 1), moved,
                       mlog::num(secs_since(t), 2)});
    };
    remove_small_parts(mesh, cfg.smooth_min_part_area, cfg.verbose);
    const SurfaceIndex raw(mesh);
    decimate_to(mesh, std::max(kPreDecimateFaces, target), cfg.merge_max_flip_deg,
                cfg.verbose, cfg.num_threads);
    step(kStrongSmooth, raw);
    cut_knots(mesh, cfg);
    decimate_to(mesh, target, cfg.merge_max_flip_deg, cfg.verbose, cfg.num_threads);
    step(kLightSmooth, raw);
    cut_knots(mesh, cfg);
}

} // namespace meshing
