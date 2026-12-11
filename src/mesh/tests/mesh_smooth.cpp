// mesh_smooth -- smoothing, decimation to a face budget and the drift clamp
// (mesh/MeshSmooth.cpp) on surfaces whose answer is known.
//
//   ./build_vulkan/mesh_smooth

#include "core/SourcePath.h"
#include "mesh/MeshCheck.h"
#include "mesh/MeshStages.h"

#include <cmath>
#include <cstdint>
#include <cstdio>
#include <map>
#include <vector>

namespace {

int g_fail = 0;

void check(bool ok, const char* what, int line) {
    if (ok) return;
    std::printf("FAIL %s:%d  %s\n", SS_FILE, line, what);
    g_fail++;
}
#define CHECK(cond) check((cond), #cond, __LINE__)

// Uniform in [-1, 1), the same on every platform.
struct Noise {
    uint32_t s = 12345u;
    float operator()() {
        s = s * 1664525u + 1013904223u;
        return (float)(s >> 8) / 8388608.0f - 1.0f;
    }
};

// An n x n vertex grid of `step` spacing at (x0, 0, 0), two triangles per cell.
void add_grid(meshing::MeshData& m, int n, float step, float x0) {
    const int base = (int)m.V.size();
    for (int j = 0; j < n; ++j)
        for (int i = 0; i < n; ++i) m.V.push_back({x0 + step * (float)i, step * (float)j, 0.0f});
    for (int j = 0; j + 1 < n; ++j)
        for (int i = 0; i + 1 < n; ++i) {
            const int a = base + j * n + i, b = a + 1, c = a + n, d = c + 1;
            m.F.push_back({a, b, d});
            m.F.push_back({a, d, c});
        }
}

// The closed box [0, s]^3, `n` cells per edge, wound outward.
meshing::MeshData make_box(int n, float s) {
    meshing::MeshData m;
    std::map<std::array<int,3>, int> ids;
    auto vid = [&](int x, int y, int z) {
        const std::array<int,3> k = {x, y, z};
        auto it = ids.find(k);
        if (it != ids.end()) return it->second;
        const int id = (int)m.V.size();
        m.V.push_back({s * x / n, s * y / n, s * z / n});
        ids[k] = id;
        return id;
    };
    for (int axis = 0; axis < 3; ++axis)
        for (int side = 0; side < 2; ++side)
            for (int j = 0; j < n; ++j)
                for (int i = 0; i < n; ++i) {
                    auto at = [&](int a, int b) {
                        int p[3];
                        p[axis] = side * n;
                        p[(axis + 1) % 3] = a;
                        p[(axis + 2) % 3] = b;
                        return vid(p[0], p[1], p[2]);
                    };
                    const int q0 = at(i, j), q1 = at(i + 1, j), q2 = at(i + 1, j + 1), q3 = at(i, j + 1);
                    if (side) { m.F.push_back({q0, q1, q2}); m.F.push_back({q0, q2, q3}); }
                    else      { m.F.push_back({q0, q2, q1}); m.F.push_back({q0, q3, q2}); }
                }
    return m;
}

double rms_z(const meshing::MeshData& m) {
    double s = 0.0;
    for (const auto& p : m.V) s += (double)p[2] * p[2];
    return std::sqrt(s / (double)m.V.size());
}

// RMS distance from the box's vertices to their nearest box face.
double box_offset(const meshing::MeshData& m, float s) {
    double sum = 0.0;
    for (const auto& p : m.V) {
        double best = 1e30;
        for (int a = 0; a < 3; ++a)
            best = std::min({best, std::abs((double)p[a]), std::abs((double)p[a] - s)});
        sum += best * best;
    }
    return std::sqrt(sum / (double)m.V.size());
}

meshing::MeshCheckReport report(const meshing::MeshData& m) {
    meshing::MeshCheckLimits lim;
    lim.intersections = true;
    return meshing::check_mesh(m, lim);
}

void plane_flattens() {
    meshing::MeshData m;
    add_grid(m, 80, 0.01f, 0.0f);
    Noise noise;
    for (auto& p : m.V) p[2] = 0.002f * noise();
    const double before = rms_z(m);
    meshing::bilateral_smooth(m, {2, 40, 30, 0.30f, 4.0f}, 0);
    const double after = rms_z(m);
    std::printf("  plane: rms z %.3f -> %.3f mm\n", before * 1e3, after * 1e3);
    CHECK(after < 0.3 * before);
    // the pinned rim keeps its place in x and y
    CHECK(m.V[0][0] == 0.0f && m.V[0][1] == 0.0f);
}

void budget_met() {
    meshing::MeshData m;
    add_grid(m, 200, 0.01f, 0.0f);
    for (auto& p : m.V) p[2] = 0.05f * std::sin(p[0] * 9.0f) * std::cos(p[1] * 6.0f);
    const long target = 8000;
    meshing::decimate_to(m, target, 60.0f, false, 0);
    const meshing::MeshCheckReport r = report(m);
    std::printf("  budget: 79202 -> %zu faces (target %ld)\n", m.F.size(), target);
    CHECK((long)m.F.size() <= target);
    CHECK((long)m.F.size() >= target * 95 / 100);
    CHECK(r.nonmanifold_edges == 0 && r.nonmanifold_vertices == 0);
    CHECK(r.intersecting_pairs == 0);
    CHECK(r.boundary_loops == 1);
}

void small_parts() {
    meshing::MeshData m;
    add_grid(m, 51, 1.0f, 0.0f);     // area 2500
    add_grid(m, 3, 1.0f, 100.0f);    // area 4: 0.16%, dropped
    add_grid(m, 6, 1.0f, 200.0f);    // area 25: 1%, kept
    meshing::remove_small_parts(m, 0.002f, false);
    CHECK(m.F.size() == (size_t)(2 * 50 * 50 + 2 * 5 * 5));
    CHECK(m.V.size() == (size_t)(51 * 51 + 6 * 6));
}

void clamp_pulls_back() {
    meshing::MeshData raw;
    add_grid(raw, 21, 0.1f, 0.0f);
    const meshing::SurfaceIndex index(raw);
    meshing::MeshData m = raw;
    m.V[5][2] = 0.040f;          // past the clamp
    m.V[50][2] = -0.100f;
    m.V[100][2] = 0.005f;        // inside it
    const long moved = index.clamp(m, 0.015f, 0);
    CHECK(moved == 2);
    CHECK(std::abs(m.V[5][2] - 0.015f) < 1e-6f);
    CHECK(std::abs(m.V[50][2] + 0.015f) < 1e-6f);
    CHECK(m.V[100][2] == 0.005f);
    CHECK(m.V[7][2] == 0.0f);
}

void box_pipeline() {
    const float s = 2.0f;
    meshing::MeshData m = make_box(60, s);
    Noise noise;
    // face-interior vertices move along the face normal; edges stay sharp
    for (auto& p : m.V) {
        int on = 0, axis = 0;
        for (int a = 0; a < 3; ++a)
            if (p[a] == 0.0f || p[a] == s) { ++on; axis = a; }
        if (on == 1) p[axis] += 0.003f * noise();
    }
    const meshing::MeshData raw = m;
    const double before = box_offset(m, s);
    meshing::MeshingConfig cfg;
    cfg.verbose = false;
    cfg.smooth_decimate = true;
    cfg.target_triangles = 4000;
    meshing::smooth_decimate(m, cfg);
    const meshing::MeshCheckReport r = report(m);
    const double after = box_offset(m, s);
    std::printf("  box: %zu -> %zu faces, rms offset %.2f -> %.2f mm\n",
                raw.F.size(), m.F.size(), before * 1e3, after * 1e3);
    CHECK((long)m.F.size() <= cfg.target_triangles);
    CHECK((long)m.F.size() >= cfg.target_triangles * 95 / 100);
    CHECK(r.nonmanifold_edges == 0 && r.nonmanifold_vertices == 0);
    CHECK(r.boundary_edges == 0 && r.parts == 1);
    CHECK(r.intersecting_pairs == 0);
    CHECK(after < before);
    const meshing::SurfaceIndex index(raw);
    double drift = 0.0;
    for (const auto& p : m.V) {
        std::array<float,3> q;
        CHECK(index.closest(p, 0.015f, q));
        const double d = std::sqrt((double)(p[0]-q[0])*(p[0]-q[0]) + (double)(p[1]-q[1])*(p[1]-q[1]) +
                                   (double)(p[2]-q[2])*(p[2]-q[2]));
        drift = std::max(drift, d);
    }
    CHECK(drift <= cfg.smooth_clamp + 1e-5);
}

}  // namespace

int main() {
    plane_flattens();
    budget_met();
    small_parts();
    clamp_pulls_back();
    box_pipeline();
    if (g_fail == 0) std::printf("mesh_smooth: all passed\n");
    return g_fail == 0 ? 0 : 1;
}
