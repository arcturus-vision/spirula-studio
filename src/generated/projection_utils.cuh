#pragma once

#include "generated/slang.cuh"

struct SurfelHit_0
{
    float g_0;
    float t_hit_0;
};

inline __device__ SurfelHit_0 SurfelHit_x24_syn_dzero_0()
{
    SurfelHit_0 result_0;
    (&result_0)->g_0 = 0.0f;
    (&result_0)->t_hit_0 = 0.0f;
    return result_0;
}

inline __device__ SurfelHit_0 SurfelHit_x24_syn_dadd_0(SurfelHit_0 * SLANG_anonymous_0_0, SurfelHit_0 * SLANG_anonymous_1_0)
{
    SurfelHit_0 result_1;
    (&result_1)->g_0 = SLANG_anonymous_0_0->g_0 + SLANG_anonymous_1_0->g_0;
    (&result_1)->t_hit_0 = SLANG_anonymous_0_0->t_hit_0 + SLANG_anonymous_1_0->t_hit_0;
    return result_1;
}

inline __device__ Matrix<float, 3, 3>  transpose_0(Matrix<float, 3, 3>  x_0)
{
    Matrix<float, 3, 3>  result_2;
    int r_0 = int(0);
    for(;;)
    {
        if(r_0 < int(3))
        {
        }
        else
        {
            break;
        }
        int c_0 = int(0);
        for(;;)
        {
            if(c_0 < int(3))
            {
            }
            else
            {
                break;
            }
            *_slang_vector_get_element_ptr(((&result_2)->rows + (r_0)), c_0) = _slang_vector_get_element(x_0.rows[c_0], r_0);
            c_0 = c_0 + int(1);
        }
        r_0 = r_0 + int(1);
    }
    return result_2;
}

inline __device__ Matrix<float, 2, 2>  transpose_1(Matrix<float, 2, 2>  x_1)
{
    Matrix<float, 2, 2>  result_3;
    int r_1 = int(0);
    for(;;)
    {
        if(r_1 < int(2))
        {
        }
        else
        {
            break;
        }
        int c_1 = int(0);
        for(;;)
        {
            if(c_1 < int(2))
            {
            }
            else
            {
                break;
            }
            *_slang_vector_get_element_ptr(((&result_3)->rows + (r_1)), c_1) = _slang_vector_get_element(x_1.rows[c_1], r_1);
            c_1 = c_1 + int(1);
        }
        r_1 = r_1 + int(1);
    }
    return result_3;
}

inline __device__ Matrix<float, 3, 3>  normalized_quat_to_rotmat(float4  quat_0)
{
    float x_2 = quat_0.y;
    float x2_0 = x_2 * x_2;
    float y2_0 = quat_0.z * quat_0.z;
    float z2_0 = quat_0.w * quat_0.w;
    float xy_0 = quat_0.y * quat_0.z;
    float xz_0 = quat_0.y * quat_0.w;
    float yz_0 = quat_0.z * quat_0.w;
    float wx_0 = quat_0.x * quat_0.y;
    float wy_0 = quat_0.x * quat_0.z;
    float wz_0 = quat_0.x * quat_0.w;
    return transpose_0(makeMatrix<float, 3, 3> (1.0f - 2.0f * (y2_0 + z2_0), 2.0f * (xy_0 + wz_0), 2.0f * (xz_0 - wy_0), 2.0f * (xy_0 - wz_0), 1.0f - 2.0f * (x2_0 + z2_0), 2.0f * (yz_0 + wx_0), 2.0f * (xz_0 + wy_0), 2.0f * (yz_0 - wx_0), 1.0f - 2.0f * (x2_0 + y2_0)));
}

struct DiffPair_matrixx3Cfloatx2C3x2C3x3E_0
{
    Matrix<float, 3, 3>  primal_0;
    Matrix<float, 3, 3>  differential_0;
};

inline __device__ void mul_0(DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * left_0, DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * right_0, Matrix<float, 3, 3>  dOut_0)
{
    Matrix<float, 3, 3>  left_d_result_0;
    *&(((&left_d_result_0)->rows + (int(0)))->x) = 0.0f;
    *&(((&left_d_result_0)->rows + (int(0)))->y) = 0.0f;
    *&(((&left_d_result_0)->rows + (int(0)))->z) = 0.0f;
    *&(((&left_d_result_0)->rows + (int(1)))->x) = 0.0f;
    *&(((&left_d_result_0)->rows + (int(1)))->y) = 0.0f;
    *&(((&left_d_result_0)->rows + (int(1)))->z) = 0.0f;
    *&(((&left_d_result_0)->rows + (int(2)))->x) = 0.0f;
    *&(((&left_d_result_0)->rows + (int(2)))->y) = 0.0f;
    *&(((&left_d_result_0)->rows + (int(2)))->z) = 0.0f;
    Matrix<float, 3, 3>  right_d_result_0;
    *&(((&right_d_result_0)->rows + (int(0)))->x) = 0.0f;
    *&(((&right_d_result_0)->rows + (int(0)))->y) = 0.0f;
    *&(((&right_d_result_0)->rows + (int(0)))->z) = 0.0f;
    *&(((&right_d_result_0)->rows + (int(1)))->x) = 0.0f;
    *&(((&right_d_result_0)->rows + (int(1)))->y) = 0.0f;
    *&(((&right_d_result_0)->rows + (int(1)))->z) = 0.0f;
    *&(((&right_d_result_0)->rows + (int(2)))->x) = 0.0f;
    *&(((&right_d_result_0)->rows + (int(2)))->y) = 0.0f;
    *&(((&right_d_result_0)->rows + (int(2)))->z) = 0.0f;
    *&(((&left_d_result_0)->rows + (int(0)))->x) = *&(((&left_d_result_0)->rows + (int(0)))->x) + (*right_0).primal_0.rows[int(0)].x * dOut_0.rows[int(0)].x;
    *&(((&right_d_result_0)->rows + (int(0)))->x) = *&(((&right_d_result_0)->rows + (int(0)))->x) + (*left_0).primal_0.rows[int(0)].x * dOut_0.rows[int(0)].x;
    *&(((&left_d_result_0)->rows + (int(0)))->y) = *&(((&left_d_result_0)->rows + (int(0)))->y) + (*right_0).primal_0.rows[int(1)].x * dOut_0.rows[int(0)].x;
    *&(((&right_d_result_0)->rows + (int(1)))->x) = *&(((&right_d_result_0)->rows + (int(1)))->x) + (*left_0).primal_0.rows[int(0)].y * dOut_0.rows[int(0)].x;
    *&(((&left_d_result_0)->rows + (int(0)))->z) = *&(((&left_d_result_0)->rows + (int(0)))->z) + (*right_0).primal_0.rows[int(2)].x * dOut_0.rows[int(0)].x;
    *&(((&right_d_result_0)->rows + (int(2)))->x) = *&(((&right_d_result_0)->rows + (int(2)))->x) + (*left_0).primal_0.rows[int(0)].z * dOut_0.rows[int(0)].x;
    *&(((&left_d_result_0)->rows + (int(0)))->x) = *&(((&left_d_result_0)->rows + (int(0)))->x) + (*right_0).primal_0.rows[int(0)].y * dOut_0.rows[int(0)].y;
    *&(((&right_d_result_0)->rows + (int(0)))->y) = *&(((&right_d_result_0)->rows + (int(0)))->y) + (*left_0).primal_0.rows[int(0)].x * dOut_0.rows[int(0)].y;
    *&(((&left_d_result_0)->rows + (int(0)))->y) = *&(((&left_d_result_0)->rows + (int(0)))->y) + (*right_0).primal_0.rows[int(1)].y * dOut_0.rows[int(0)].y;
    *&(((&right_d_result_0)->rows + (int(1)))->y) = *&(((&right_d_result_0)->rows + (int(1)))->y) + (*left_0).primal_0.rows[int(0)].y * dOut_0.rows[int(0)].y;
    *&(((&left_d_result_0)->rows + (int(0)))->z) = *&(((&left_d_result_0)->rows + (int(0)))->z) + (*right_0).primal_0.rows[int(2)].y * dOut_0.rows[int(0)].y;
    *&(((&right_d_result_0)->rows + (int(2)))->y) = *&(((&right_d_result_0)->rows + (int(2)))->y) + (*left_0).primal_0.rows[int(0)].z * dOut_0.rows[int(0)].y;
    *&(((&left_d_result_0)->rows + (int(0)))->x) = *&(((&left_d_result_0)->rows + (int(0)))->x) + (*right_0).primal_0.rows[int(0)].z * dOut_0.rows[int(0)].z;
    *&(((&right_d_result_0)->rows + (int(0)))->z) = *&(((&right_d_result_0)->rows + (int(0)))->z) + (*left_0).primal_0.rows[int(0)].x * dOut_0.rows[int(0)].z;
    *&(((&left_d_result_0)->rows + (int(0)))->y) = *&(((&left_d_result_0)->rows + (int(0)))->y) + (*right_0).primal_0.rows[int(1)].z * dOut_0.rows[int(0)].z;
    *&(((&right_d_result_0)->rows + (int(1)))->z) = *&(((&right_d_result_0)->rows + (int(1)))->z) + (*left_0).primal_0.rows[int(0)].y * dOut_0.rows[int(0)].z;
    *&(((&left_d_result_0)->rows + (int(0)))->z) = *&(((&left_d_result_0)->rows + (int(0)))->z) + (*right_0).primal_0.rows[int(2)].z * dOut_0.rows[int(0)].z;
    *&(((&right_d_result_0)->rows + (int(2)))->z) = *&(((&right_d_result_0)->rows + (int(2)))->z) + (*left_0).primal_0.rows[int(0)].z * dOut_0.rows[int(0)].z;
    *&(((&left_d_result_0)->rows + (int(1)))->x) = *&(((&left_d_result_0)->rows + (int(1)))->x) + (*right_0).primal_0.rows[int(0)].x * dOut_0.rows[int(1)].x;
    *&(((&right_d_result_0)->rows + (int(0)))->x) = *&(((&right_d_result_0)->rows + (int(0)))->x) + (*left_0).primal_0.rows[int(1)].x * dOut_0.rows[int(1)].x;
    *&(((&left_d_result_0)->rows + (int(1)))->y) = *&(((&left_d_result_0)->rows + (int(1)))->y) + (*right_0).primal_0.rows[int(1)].x * dOut_0.rows[int(1)].x;
    *&(((&right_d_result_0)->rows + (int(1)))->x) = *&(((&right_d_result_0)->rows + (int(1)))->x) + (*left_0).primal_0.rows[int(1)].y * dOut_0.rows[int(1)].x;
    *&(((&left_d_result_0)->rows + (int(1)))->z) = *&(((&left_d_result_0)->rows + (int(1)))->z) + (*right_0).primal_0.rows[int(2)].x * dOut_0.rows[int(1)].x;
    *&(((&right_d_result_0)->rows + (int(2)))->x) = *&(((&right_d_result_0)->rows + (int(2)))->x) + (*left_0).primal_0.rows[int(1)].z * dOut_0.rows[int(1)].x;
    *&(((&left_d_result_0)->rows + (int(1)))->x) = *&(((&left_d_result_0)->rows + (int(1)))->x) + (*right_0).primal_0.rows[int(0)].y * dOut_0.rows[int(1)].y;
    *&(((&right_d_result_0)->rows + (int(0)))->y) = *&(((&right_d_result_0)->rows + (int(0)))->y) + (*left_0).primal_0.rows[int(1)].x * dOut_0.rows[int(1)].y;
    *&(((&left_d_result_0)->rows + (int(1)))->y) = *&(((&left_d_result_0)->rows + (int(1)))->y) + (*right_0).primal_0.rows[int(1)].y * dOut_0.rows[int(1)].y;
    *&(((&right_d_result_0)->rows + (int(1)))->y) = *&(((&right_d_result_0)->rows + (int(1)))->y) + (*left_0).primal_0.rows[int(1)].y * dOut_0.rows[int(1)].y;
    *&(((&left_d_result_0)->rows + (int(1)))->z) = *&(((&left_d_result_0)->rows + (int(1)))->z) + (*right_0).primal_0.rows[int(2)].y * dOut_0.rows[int(1)].y;
    *&(((&right_d_result_0)->rows + (int(2)))->y) = *&(((&right_d_result_0)->rows + (int(2)))->y) + (*left_0).primal_0.rows[int(1)].z * dOut_0.rows[int(1)].y;
    *&(((&left_d_result_0)->rows + (int(1)))->x) = *&(((&left_d_result_0)->rows + (int(1)))->x) + (*right_0).primal_0.rows[int(0)].z * dOut_0.rows[int(1)].z;
    *&(((&right_d_result_0)->rows + (int(0)))->z) = *&(((&right_d_result_0)->rows + (int(0)))->z) + (*left_0).primal_0.rows[int(1)].x * dOut_0.rows[int(1)].z;
    *&(((&left_d_result_0)->rows + (int(1)))->y) = *&(((&left_d_result_0)->rows + (int(1)))->y) + (*right_0).primal_0.rows[int(1)].z * dOut_0.rows[int(1)].z;
    *&(((&right_d_result_0)->rows + (int(1)))->z) = *&(((&right_d_result_0)->rows + (int(1)))->z) + (*left_0).primal_0.rows[int(1)].y * dOut_0.rows[int(1)].z;
    *&(((&left_d_result_0)->rows + (int(1)))->z) = *&(((&left_d_result_0)->rows + (int(1)))->z) + (*right_0).primal_0.rows[int(2)].z * dOut_0.rows[int(1)].z;
    *&(((&right_d_result_0)->rows + (int(2)))->z) = *&(((&right_d_result_0)->rows + (int(2)))->z) + (*left_0).primal_0.rows[int(1)].z * dOut_0.rows[int(1)].z;
    *&(((&left_d_result_0)->rows + (int(2)))->x) = *&(((&left_d_result_0)->rows + (int(2)))->x) + (*right_0).primal_0.rows[int(0)].x * dOut_0.rows[int(2)].x;
    *&(((&right_d_result_0)->rows + (int(0)))->x) = *&(((&right_d_result_0)->rows + (int(0)))->x) + (*left_0).primal_0.rows[int(2)].x * dOut_0.rows[int(2)].x;
    *&(((&left_d_result_0)->rows + (int(2)))->y) = *&(((&left_d_result_0)->rows + (int(2)))->y) + (*right_0).primal_0.rows[int(1)].x * dOut_0.rows[int(2)].x;
    *&(((&right_d_result_0)->rows + (int(1)))->x) = *&(((&right_d_result_0)->rows + (int(1)))->x) + (*left_0).primal_0.rows[int(2)].y * dOut_0.rows[int(2)].x;
    *&(((&left_d_result_0)->rows + (int(2)))->z) = *&(((&left_d_result_0)->rows + (int(2)))->z) + (*right_0).primal_0.rows[int(2)].x * dOut_0.rows[int(2)].x;
    *&(((&right_d_result_0)->rows + (int(2)))->x) = *&(((&right_d_result_0)->rows + (int(2)))->x) + (*left_0).primal_0.rows[int(2)].z * dOut_0.rows[int(2)].x;
    *&(((&left_d_result_0)->rows + (int(2)))->x) = *&(((&left_d_result_0)->rows + (int(2)))->x) + (*right_0).primal_0.rows[int(0)].y * dOut_0.rows[int(2)].y;
    *&(((&right_d_result_0)->rows + (int(0)))->y) = *&(((&right_d_result_0)->rows + (int(0)))->y) + (*left_0).primal_0.rows[int(2)].x * dOut_0.rows[int(2)].y;
    *&(((&left_d_result_0)->rows + (int(2)))->y) = *&(((&left_d_result_0)->rows + (int(2)))->y) + (*right_0).primal_0.rows[int(1)].y * dOut_0.rows[int(2)].y;
    *&(((&right_d_result_0)->rows + (int(1)))->y) = *&(((&right_d_result_0)->rows + (int(1)))->y) + (*left_0).primal_0.rows[int(2)].y * dOut_0.rows[int(2)].y;
    *&(((&left_d_result_0)->rows + (int(2)))->z) = *&(((&left_d_result_0)->rows + (int(2)))->z) + (*right_0).primal_0.rows[int(2)].y * dOut_0.rows[int(2)].y;
    *&(((&right_d_result_0)->rows + (int(2)))->y) = *&(((&right_d_result_0)->rows + (int(2)))->y) + (*left_0).primal_0.rows[int(2)].z * dOut_0.rows[int(2)].y;
    *&(((&left_d_result_0)->rows + (int(2)))->x) = *&(((&left_d_result_0)->rows + (int(2)))->x) + (*right_0).primal_0.rows[int(0)].z * dOut_0.rows[int(2)].z;
    *&(((&right_d_result_0)->rows + (int(0)))->z) = *&(((&right_d_result_0)->rows + (int(0)))->z) + (*left_0).primal_0.rows[int(2)].x * dOut_0.rows[int(2)].z;
    *&(((&left_d_result_0)->rows + (int(2)))->y) = *&(((&left_d_result_0)->rows + (int(2)))->y) + (*right_0).primal_0.rows[int(1)].z * dOut_0.rows[int(2)].z;
    *&(((&right_d_result_0)->rows + (int(1)))->z) = *&(((&right_d_result_0)->rows + (int(1)))->z) + (*left_0).primal_0.rows[int(2)].y * dOut_0.rows[int(2)].z;
    *&(((&left_d_result_0)->rows + (int(2)))->z) = *&(((&left_d_result_0)->rows + (int(2)))->z) + (*right_0).primal_0.rows[int(2)].z * dOut_0.rows[int(2)].z;
    *&(((&right_d_result_0)->rows + (int(2)))->z) = *&(((&right_d_result_0)->rows + (int(2)))->z) + (*left_0).primal_0.rows[int(2)].z * dOut_0.rows[int(2)].z;
    left_0->primal_0 = (*left_0).primal_0;
    left_0->differential_0 = left_d_result_0;
    right_0->primal_0 = (*right_0).primal_0;
    right_0->differential_0 = right_d_result_0;
    return;
}

inline __device__ Matrix<float, 3, 3>  mul_1(Matrix<float, 3, 3>  left_1, Matrix<float, 3, 3>  right_1)
{
    Matrix<float, 3, 3>  result_4;
    int r_2 = int(0);
    for(;;)
    {
        if(r_2 < int(3))
        {
        }
        else
        {
            break;
        }
        int c_2 = int(0);
        for(;;)
        {
            if(c_2 < int(3))
            {
            }
            else
            {
                break;
            }
            int i_0 = int(0);
            float sum_0 = 0.0f;
            for(;;)
            {
                if(i_0 < int(3))
                {
                }
                else
                {
                    break;
                }
                float sum_1 = sum_0 + _slang_vector_get_element(left_1.rows[r_2], i_0) * _slang_vector_get_element(right_1.rows[i_0], c_2);
                i_0 = i_0 + int(1);
                sum_0 = sum_1;
            }
            *_slang_vector_get_element_ptr(((&result_4)->rows + (r_2)), c_2) = sum_0;
            c_2 = c_2 + int(1);
        }
        r_2 = r_2 + int(1);
    }
    return result_4;
}

inline __device__ void quat_scale_to_covar(float4  quat_1, float3  scale_0, Matrix<float, 3, 3>  * covar_0)
{
    float x_3 = quat_1.y;
    float x2_1 = x_3 * x_3;
    float y2_1 = quat_1.z * quat_1.z;
    float z2_1 = quat_1.w * quat_1.w;
    float xy_1 = quat_1.y * quat_1.z;
    float xz_1 = quat_1.y * quat_1.w;
    float yz_1 = quat_1.z * quat_1.w;
    float wx_1 = quat_1.x * quat_1.y;
    float wy_1 = quat_1.x * quat_1.z;
    float wz_1 = quat_1.x * quat_1.w;
    Matrix<float, 3, 3>  M_0 = mul_1(transpose_0(makeMatrix<float, 3, 3> (1.0f - 2.0f * (y2_1 + z2_1), 2.0f * (xy_1 + wz_1), 2.0f * (xz_1 - wy_1), 2.0f * (xy_1 - wz_1), 1.0f - 2.0f * (x2_1 + z2_1), 2.0f * (yz_1 + wx_1), 2.0f * (xz_1 + wy_1), 2.0f * (yz_1 - wx_1), 1.0f - 2.0f * (x2_1 + y2_1))), makeMatrix<float, 3, 3> (scale_0.x, 0.0f, 0.0f, 0.0f, scale_0.y, 0.0f, 0.0f, 0.0f, scale_0.z));
    *covar_0 = mul_1(M_0, transpose_0(M_0));
    return;
}

inline __device__ void quat_scale_to_sqrt_covar(float4  quat_2, float3  scale_1, Matrix<float, 3, 3>  * M_1)
{
    float x_4 = quat_2.y;
    float x2_2 = x_4 * x_4;
    float y2_2 = quat_2.z * quat_2.z;
    float z2_2 = quat_2.w * quat_2.w;
    float xy_2 = quat_2.y * quat_2.z;
    float xz_2 = quat_2.y * quat_2.w;
    float yz_2 = quat_2.z * quat_2.w;
    float wx_2 = quat_2.x * quat_2.y;
    float wy_2 = quat_2.x * quat_2.z;
    float wz_2 = quat_2.x * quat_2.w;
    *M_1 = mul_1(transpose_0(makeMatrix<float, 3, 3> (1.0f - 2.0f * (y2_2 + z2_2), 2.0f * (xy_2 + wz_2), 2.0f * (xz_2 - wy_2), 2.0f * (xy_2 - wz_2), 1.0f - 2.0f * (x2_2 + z2_2), 2.0f * (yz_2 + wx_2), 2.0f * (xz_2 + wy_2), 2.0f * (yz_2 - wx_2), 1.0f - 2.0f * (x2_2 + y2_2))), makeMatrix<float, 3, 3> (scale_1.x, 0.0f, 0.0f, 0.0f, scale_1.y, 0.0f, 0.0f, 0.0f, scale_1.z));
    return;
}

struct DiffPair_vectorx3Cfloatx2C3x3E_0
{
    float3  primal_0;
    float3  differential_0;
};

inline __device__ void _d_mul_0(DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * left_2, DiffPair_vectorx3Cfloatx2C3x3E_0 * right_2, float3  dOut_1)
{
    float _S1 = (*left_2).primal_0.rows[int(0)].x * dOut_1.x;
    Matrix<float, 3, 3>  left_d_result_1;
    *&(((&left_d_result_1)->rows + (int(0)))->x) = (*right_2).primal_0.x * dOut_1.x;
    float sum_2 = _S1 + (*left_2).primal_0.rows[int(1)].x * dOut_1.y;
    *&(((&left_d_result_1)->rows + (int(1)))->x) = (*right_2).primal_0.x * dOut_1.y;
    float sum_3 = sum_2 + (*left_2).primal_0.rows[int(2)].x * dOut_1.z;
    *&(((&left_d_result_1)->rows + (int(2)))->x) = (*right_2).primal_0.x * dOut_1.z;
    float3  right_d_result_1;
    *&((&right_d_result_1)->x) = sum_3;
    float _S2 = (*left_2).primal_0.rows[int(0)].y * dOut_1.x;
    *&(((&left_d_result_1)->rows + (int(0)))->y) = (*right_2).primal_0.y * dOut_1.x;
    float sum_4 = _S2 + (*left_2).primal_0.rows[int(1)].y * dOut_1.y;
    *&(((&left_d_result_1)->rows + (int(1)))->y) = (*right_2).primal_0.y * dOut_1.y;
    float sum_5 = sum_4 + (*left_2).primal_0.rows[int(2)].y * dOut_1.z;
    *&(((&left_d_result_1)->rows + (int(2)))->y) = (*right_2).primal_0.y * dOut_1.z;
    *&((&right_d_result_1)->y) = sum_5;
    float _S3 = (*left_2).primal_0.rows[int(0)].z * dOut_1.x;
    *&(((&left_d_result_1)->rows + (int(0)))->z) = (*right_2).primal_0.z * dOut_1.x;
    float sum_6 = _S3 + (*left_2).primal_0.rows[int(1)].z * dOut_1.y;
    *&(((&left_d_result_1)->rows + (int(1)))->z) = (*right_2).primal_0.z * dOut_1.y;
    float sum_7 = sum_6 + (*left_2).primal_0.rows[int(2)].z * dOut_1.z;
    *&(((&left_d_result_1)->rows + (int(2)))->z) = (*right_2).primal_0.z * dOut_1.z;
    *&((&right_d_result_1)->z) = sum_7;
    left_2->primal_0 = (*left_2).primal_0;
    left_2->differential_0 = left_d_result_1;
    right_2->primal_0 = (*right_2).primal_0;
    right_2->differential_0 = right_d_result_1;
    return;
}

inline __device__ float3  mul_2(Matrix<float, 3, 3>  left_3, float3  right_3)
{
    float3  result_5;
    int i_1 = int(0);
    for(;;)
    {
        if(i_1 < int(3))
        {
        }
        else
        {
            break;
        }
        int j_0 = int(0);
        float sum_8 = 0.0f;
        for(;;)
        {
            if(j_0 < int(3))
            {
            }
            else
            {
                break;
            }
            float sum_9 = sum_8 + _slang_vector_get_element(left_3.rows[i_1], j_0) * _slang_vector_get_element(right_3, j_0);
            j_0 = j_0 + int(1);
            sum_8 = sum_9;
        }
        *_slang_vector_get_element_ptr(&result_5, i_1) = sum_8;
        i_1 = i_1 + int(1);
    }
    return result_5;
}

inline __device__ float3  apply_sqrt_covar_to_vec(float4  quat_3, float3  scale_2, float3  vec_0)
{
    float x_5 = quat_3.y;
    float x2_3 = x_5 * x_5;
    float y2_3 = quat_3.z * quat_3.z;
    float z2_3 = quat_3.w * quat_3.w;
    float xy_3 = quat_3.y * quat_3.z;
    float xz_3 = quat_3.y * quat_3.w;
    float yz_3 = quat_3.z * quat_3.w;
    float wx_3 = quat_3.x * quat_3.y;
    float wy_3 = quat_3.x * quat_3.z;
    float wz_3 = quat_3.x * quat_3.w;
    return mul_2(transpose_0(makeMatrix<float, 3, 3> (1.0f - 2.0f * (y2_3 + z2_3), 2.0f * (xy_3 + wz_3), 2.0f * (xz_3 - wy_3), 2.0f * (xy_3 - wz_3), 1.0f - 2.0f * (x2_3 + z2_3), 2.0f * (yz_3 + wx_3), 2.0f * (xz_3 + wy_3), 2.0f * (yz_3 - wx_3), 1.0f - 2.0f * (x2_3 + y2_3))), scale_2 * vec_0);
}

inline __device__ float3  apply_covar_to_vec(float4  quat_4, float3  scale_3, float3  vec_1)
{
    float x_6 = quat_4.y;
    float x2_4 = x_6 * x_6;
    float y2_4 = quat_4.z * quat_4.z;
    float z2_4 = quat_4.w * quat_4.w;
    float xy_4 = quat_4.y * quat_4.z;
    float xz_4 = quat_4.y * quat_4.w;
    float yz_4 = quat_4.z * quat_4.w;
    float wx_4 = quat_4.x * quat_4.y;
    float wy_4 = quat_4.x * quat_4.z;
    float wz_4 = quat_4.x * quat_4.w;
    Matrix<float, 3, 3>  M_2 = mul_1(transpose_0(makeMatrix<float, 3, 3> (1.0f - 2.0f * (y2_4 + z2_4), 2.0f * (xy_4 + wz_4), 2.0f * (xz_4 - wy_4), 2.0f * (xy_4 - wz_4), 1.0f - 2.0f * (x2_4 + z2_4), 2.0f * (yz_4 + wx_4), 2.0f * (xz_4 + wy_4), 2.0f * (yz_4 - wx_4), 1.0f - 2.0f * (x2_4 + y2_4))), makeMatrix<float, 3, 3> (scale_3.x, 0.0f, 0.0f, 0.0f, scale_3.y, 0.0f, 0.0f, 0.0f, scale_3.z));
    return mul_2(mul_1(M_2, transpose_0(M_2)), vec_1);
}

struct DiffPair_float_0
{
    float primal_0;
    float differential_0;
};

inline __device__ DiffPair_float_0 _d_atan2_0(DiffPair_float_0 * dpy_0, DiffPair_float_0 * dpx_0)
{
    float _S4 = dpx_0->primal_0 * dpx_0->primal_0 + dpy_0->primal_0 * dpy_0->primal_0;
    DiffPair_float_0 _S5 = { (F32_atan2((dpy_0->primal_0), (dpx_0->primal_0))), - dpy_0->primal_0 / _S4 * dpx_0->differential_0 + dpx_0->primal_0 / _S4 * dpy_0->differential_0 };
    return _S5;
}

inline __device__ DiffPair_float_0 _d_sqrt_0(DiffPair_float_0 * dpx_1)
{
    DiffPair_float_0 _S6 = { (F32_sqrt((dpx_1->primal_0))), 0.5f / (F32_sqrt(((F32_max((1.00000001168609742e-07f), (dpx_1->primal_0)))))) * dpx_1->differential_0 };
    return _S6;
}

struct DiffPair_vectorx3Cfloatx2C2x3E_0
{
    float2  primal_0;
    float2  differential_0;
};

inline __device__ void _d_dot_0(DiffPair_vectorx3Cfloatx2C2x3E_0 * dpx_2, DiffPair_vectorx3Cfloatx2C2x3E_0 * dpy_1, float dOut_2)
{
    float2  x_d_result_0;
    *&((&x_d_result_0)->x) = (*dpy_1).primal_0.x * dOut_2;
    float2  y_d_result_0;
    *&((&y_d_result_0)->x) = (*dpx_2).primal_0.x * dOut_2;
    *&((&x_d_result_0)->y) = (*dpy_1).primal_0.y * dOut_2;
    *&((&y_d_result_0)->y) = (*dpx_2).primal_0.y * dOut_2;
    dpx_2->primal_0 = (*dpx_2).primal_0;
    dpx_2->differential_0 = x_d_result_0;
    dpy_1->primal_0 = (*dpy_1).primal_0;
    dpy_1->differential_0 = y_d_result_0;
    return;
}

inline __device__ void _d_dot_1(DiffPair_vectorx3Cfloatx2C3x3E_0 * dpx_3, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpy_2, float dOut_3)
{
    float3  x_d_result_1;
    *&((&x_d_result_1)->x) = (*dpy_2).primal_0.x * dOut_3;
    float3  y_d_result_1;
    *&((&y_d_result_1)->x) = (*dpx_3).primal_0.x * dOut_3;
    *&((&x_d_result_1)->y) = (*dpy_2).primal_0.y * dOut_3;
    *&((&y_d_result_1)->y) = (*dpx_3).primal_0.y * dOut_3;
    *&((&x_d_result_1)->z) = (*dpy_2).primal_0.z * dOut_3;
    *&((&y_d_result_1)->z) = (*dpx_3).primal_0.z * dOut_3;
    dpx_3->primal_0 = (*dpx_3).primal_0;
    dpx_3->differential_0 = x_d_result_1;
    dpy_2->primal_0 = (*dpy_2).primal_0;
    dpy_2->differential_0 = y_d_result_1;
    return;
}

inline __device__ DiffPair_float_0 _d_dot_2(DiffPair_vectorx3Cfloatx2C2x3E_0 * dpx_4, DiffPair_vectorx3Cfloatx2C2x3E_0 * dpy_3)
{
    DiffPair_float_0 _S7 = { *&((&dpx_4->primal_0)->x) * *&((&dpy_3->primal_0)->x) + *&((&dpx_4->primal_0)->y) * *&((&dpy_3->primal_0)->y), *&((&dpx_4->primal_0)->x) * *&((&dpy_3->differential_0)->x) + *&((&dpy_3->primal_0)->x) * *&((&dpx_4->differential_0)->x) + *&((&dpx_4->primal_0)->y) * *&((&dpy_3->differential_0)->y) + *&((&dpy_3->primal_0)->y) * *&((&dpx_4->differential_0)->y) };
    return _S7;
}

inline __device__ float dot_0(float2  x_7, float2  y_0)
{
    int i_2 = int(0);
    float result_6 = 0.0f;
    for(;;)
    {
        if(i_2 < int(2))
        {
        }
        else
        {
            break;
        }
        float result_7 = result_6 + _slang_vector_get_element(x_7, i_2) * _slang_vector_get_element(y_0, i_2);
        i_2 = i_2 + int(1);
        result_6 = result_7;
    }
    return result_6;
}

inline __device__ float dot_1(float3  x_8, float3  y_1)
{
    int i_3 = int(0);
    float result_8 = 0.0f;
    for(;;)
    {
        if(i_3 < int(3))
        {
        }
        else
        {
            break;
        }
        float result_9 = result_8 + _slang_vector_get_element(x_8, i_3) * _slang_vector_get_element(y_1, i_3);
        i_3 = i_3 + int(1);
        result_8 = result_9;
    }
    return result_8;
}

inline __device__ float dot_2(float4  x_9, float4  y_2)
{
    int i_4 = int(0);
    float result_10 = 0.0f;
    for(;;)
    {
        if(i_4 < int(4))
        {
        }
        else
        {
            break;
        }
        float result_11 = result_10 + _slang_vector_get_element(x_9, i_4) * _slang_vector_get_element(y_2, i_4);
        i_4 = i_4 + int(1);
        result_10 = result_11;
    }
    return result_10;
}

inline __device__ float length_0(float2  x_10)
{
    return (F32_sqrt((dot_0(x_10, x_10))));
}

inline __device__ float length_1(float3  x_11)
{
    return (F32_sqrt((dot_1(x_11, x_11))));
}

inline __device__ float length_2(float4  x_12)
{
    return (F32_sqrt((dot_2(x_12, x_12))));
}

inline __device__ bool equirect_proj_nav(float3  p_view_0, float4  intrins_0, float2  * uv_0)
{
    *uv_0 = make_float2 (intrins_0.x * (F32_atan2((p_view_0.x), (p_view_0.z))) + intrins_0.z, intrins_0.y * (F32_atan2((p_view_0.y), (length_0(float2 {p_view_0.x, p_view_0.z})))) + intrins_0.w);
    return true;
}

inline __device__ DiffPair_float_0 s_fwd_length_impl_0(DiffPair_vectorx3Cfloatx2C2x3E_0 * dpx_5)
{
    float _S8 = *&((&dpx_5->differential_0)->x) * *&((&dpx_5->primal_0)->x);
    float _S9 = *&((&dpx_5->differential_0)->y) * *&((&dpx_5->primal_0)->y);
    float s_diff_len_0 = _S8 + _S8 + (_S9 + _S9);
    DiffPair_float_0 _S10;
    (&_S10)->primal_0 = *&((&dpx_5->primal_0)->x) * *&((&dpx_5->primal_0)->x) + *&((&dpx_5->primal_0)->y) * *&((&dpx_5->primal_0)->y);
    (&_S10)->differential_0 = s_diff_len_0;
    DiffPair_float_0 _S11 = _d_sqrt_0(&_S10);
    DiffPair_float_0 _S12 = { _S11.primal_0, _S11.differential_0 };
    return _S12;
}

inline __device__ Matrix<float, 2, 3>  equirect_proj_jac(float3  p_view_1, float4  intrins_1)
{
    float _S13 = p_view_1.x;
    float _S14 = p_view_1.z;
    DiffPair_float_0 _S15;
    (&_S15)->primal_0 = _S13;
    (&_S15)->differential_0 = 1.0f;
    DiffPair_float_0 _S16;
    (&_S16)->primal_0 = _S14;
    (&_S16)->differential_0 = 0.0f;
    DiffPair_float_0 _S17 = _d_atan2_0(&_S15, &_S16);
    float _S18 = p_view_1.y;
    float2  _S19 = float2 {p_view_1.x, p_view_1.z};
    float2  _S20 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S21;
    (&_S21)->primal_0 = _S19;
    (&_S21)->differential_0 = _S20;
    DiffPair_float_0 _S22 = s_fwd_length_impl_0(&_S21);
    DiffPair_float_0 _S23;
    (&_S23)->primal_0 = _S18;
    (&_S23)->differential_0 = 0.0f;
    DiffPair_float_0 _S24;
    (&_S24)->primal_0 = _S22.primal_0;
    (&_S24)->differential_0 = _S22.differential_0;
    DiffPair_float_0 _S25 = _d_atan2_0(&_S23, &_S24);
    float fx_0 = intrins_1.x;
    float fy_0 = intrins_1.y;
    float _S26 = _S25.differential_0 * fy_0;
    Matrix<float, 2, 3>  J_0;
    *&(((&J_0)->rows + (int(0)))->x) = _S17.differential_0 * fx_0;
    *&(((&J_0)->rows + (int(1)))->x) = _S26;
    DiffPair_float_0 _S27;
    (&_S27)->primal_0 = _S13;
    (&_S27)->differential_0 = 0.0f;
    DiffPair_float_0 _S28;
    (&_S28)->primal_0 = _S14;
    (&_S28)->differential_0 = 0.0f;
    DiffPair_float_0 _S29 = _d_atan2_0(&_S27, &_S28);
    float2  _S30 = make_float2 (0.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S31;
    (&_S31)->primal_0 = _S19;
    (&_S31)->differential_0 = _S30;
    DiffPair_float_0 _S32 = s_fwd_length_impl_0(&_S31);
    DiffPair_float_0 _S33;
    (&_S33)->primal_0 = _S18;
    (&_S33)->differential_0 = 1.0f;
    DiffPair_float_0 _S34;
    (&_S34)->primal_0 = _S32.primal_0;
    (&_S34)->differential_0 = _S32.differential_0;
    DiffPair_float_0 _S35 = _d_atan2_0(&_S33, &_S34);
    float _S36 = _S35.differential_0 * fy_0;
    *&(((&J_0)->rows + (int(0)))->y) = _S29.differential_0 * fx_0;
    *&(((&J_0)->rows + (int(1)))->y) = _S36;
    DiffPair_float_0 _S37;
    (&_S37)->primal_0 = _S13;
    (&_S37)->differential_0 = 0.0f;
    DiffPair_float_0 _S38;
    (&_S38)->primal_0 = _S14;
    (&_S38)->differential_0 = 1.0f;
    DiffPair_float_0 _S39 = _d_atan2_0(&_S37, &_S38);
    float2  _S40 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S41;
    (&_S41)->primal_0 = _S19;
    (&_S41)->differential_0 = _S40;
    DiffPair_float_0 _S42 = s_fwd_length_impl_0(&_S41);
    DiffPair_float_0 _S43;
    (&_S43)->primal_0 = _S18;
    (&_S43)->differential_0 = 0.0f;
    DiffPair_float_0 _S44;
    (&_S44)->primal_0 = _S42.primal_0;
    (&_S44)->differential_0 = _S42.differential_0;
    DiffPair_float_0 _S45 = _d_atan2_0(&_S43, &_S44);
    float _S46 = _S45.differential_0 * fy_0;
    *&(((&J_0)->rows + (int(0)))->z) = _S39.differential_0 * fx_0;
    *&(((&J_0)->rows + (int(1)))->z) = _S46;
    return J_0;
}

inline __device__ float determinant_0(Matrix<float, 2, 2>  m_0)
{
    return m_0.rows[int(0)].x * m_0.rows[int(1)].y - m_0.rows[int(0)].y * m_0.rows[int(1)].x;
}

inline __device__ bool is_valid_distortion_none(float2  uv_1, FixedArray<float, 1>  dist_coeffs_0)
{
    return true;
}

inline __device__ float2  DistNone_distort_0(float2  uv_2, FixedArray<float, 1>  * coeffs_0)
{
    return uv_2;
}

inline __device__ bool persp_proj_nav_none(float3  p_view_2, float4  intrins_2, FixedArray<float, 1>  dist_coeffs_1, float2  * uv_3)
{
    bool _S47;
    for(;;)
    {
        float2  _S48 = float2 {p_view_2.x, p_view_2.y};
        float _S49 = p_view_2.z;
        float2  uv0_0 = _S48 / make_float2 (_S49);
        bool _S50 = _S49 < 0.0f;
        if(_S50)
        {
            *uv_3 = uv0_0;
            _S47 = false;
            break;
        }
        float2  uv_4 = _S48 / make_float2 (_S49);
        FixedArray<float, 1>  _S51 = dist_coeffs_1;
        float2  _S52 = DistNone_distort_0(uv_4, &_S51);
        *uv_3 = make_float2 (intrins_2.x * _S52.x + intrins_2.z, intrins_2.y * _S52.y + intrins_2.w);
        _S47 = true;
        break;
    }
    return _S47;
}

inline __device__ bool fisheye_proj_nav_none(float3  p_view_3, float4  intrins_3, FixedArray<float, 1>  dist_coeffs_2, float2  * uv_5)
{
    float2  _S53 = float2 {p_view_3.x, p_view_3.y};
    float r_3 = length_0(_S53);
    float _S54 = p_view_3.z;
    float theta_0 = (F32_atan2((r_3), (_S54)));
    float k_0;
    if(theta_0 < 0.00100000004749745f)
    {
        k_0 = (1.0f - theta_0 * theta_0 / 3.0f) / _S54;
    }
    else
    {
        k_0 = theta_0 / r_3;
    }
    float2  _S55 = _S53 * make_float2 (k_0);
    FixedArray<float, 1>  _S56 = dist_coeffs_2;
    float2  _S57 = DistNone_distort_0(_S55, &_S56);
    *uv_5 = make_float2 (intrins_3.x * _S57.x + intrins_3.z, intrins_3.y * _S57.y + intrins_3.w);
    return true;
}

inline __device__ DiffPair_float_0 _d_sin_0(DiffPair_float_0 * dpx_6)
{
    DiffPair_float_0 _S58 = { (F32_sin((dpx_6->primal_0))), (F32_cos((dpx_6->primal_0))) * dpx_6->differential_0 };
    return _S58;
}

inline __device__ bool equisolid_proj_nav_none(float3  p_view_4, float4  intrins_4, FixedArray<float, 1>  dist_coeffs_3, float2  * uv_6)
{
    float2  _S59 = float2 {p_view_4.x, p_view_4.y};
    float r_4 = length_0(_S59);
    float _S60 = p_view_4.z;
    float theta_1 = (F32_atan2((r_4), (_S60)));
    float k_1;
    if(r_4 < 9.99999997475242708e-07f)
    {
        k_1 = (1.0f - theta_1 * theta_1 / 24.0f) / _S60;
    }
    else
    {
        k_1 = 2.0f * (F32_sin((0.5f * theta_1))) / r_4;
    }
    float2  _S61 = _S59 * make_float2 (k_1);
    FixedArray<float, 1>  _S62 = dist_coeffs_3;
    float2  _S63 = DistNone_distort_0(_S61, &_S62);
    *uv_6 = make_float2 (intrins_4.x * _S63.x + intrins_4.z, intrins_4.y * _S63.y + intrins_4.w);
    return true;
}

inline __device__ DiffPair_vectorx3Cfloatx2C2x3E_0 s_fwd_DistNone_distort_0(DiffPair_vectorx3Cfloatx2C2x3E_0 * dpuv_0, FixedArray<float, 1>  * coeffs_1)
{
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S64 = { dpuv_0->primal_0, dpuv_0->differential_0 };
    return _S64;
}

inline __device__ Matrix<float, 2, 3>  persp_proj_jac_none(float3  p_view_5, float4  intrins_5, FixedArray<float, 1>  dist_coeffs_4)
{
    float2  _S65 = float2 {p_view_5.x, p_view_5.y};
    float _S66 = p_view_5.z;
    float2  _S67 = _S65 * make_float2 (0.0f);
    float _S68 = _S66 * _S66;
    float2  s_diff_uv_0 = (make_float2 (1.0f, 0.0f) * make_float2 (_S66) - _S67) / make_float2 (_S68);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S69;
    (&_S69)->primal_0 = _S65 / make_float2 (_S66);
    (&_S69)->differential_0 = s_diff_uv_0;
    FixedArray<float, 1>  _S70 = dist_coeffs_4;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S71 = s_fwd_DistNone_distort_0(&_S69, &_S70);
    float fx_1 = intrins_5.x;
    float fy_1 = intrins_5.y;
    float _S72 = _S71.differential_0.y * fy_1;
    Matrix<float, 2, 3>  J_1;
    *&(((&J_1)->rows + (int(0)))->x) = _S71.differential_0.x * fx_1;
    *&(((&J_1)->rows + (int(1)))->x) = _S72;
    float2  s_diff_uv_1 = (make_float2 (0.0f, 1.0f) * make_float2 (_S66) - _S67) / make_float2 (_S68);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S73;
    (&_S73)->primal_0 = _S65 / make_float2 (_S66);
    (&_S73)->differential_0 = s_diff_uv_1;
    FixedArray<float, 1>  _S74 = dist_coeffs_4;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S75 = s_fwd_DistNone_distort_0(&_S73, &_S74);
    float _S76 = _S75.differential_0.y * fy_1;
    *&(((&J_1)->rows + (int(0)))->y) = _S75.differential_0.x * fx_1;
    *&(((&J_1)->rows + (int(1)))->y) = _S76;
    float2  s_diff_uv_2 = (make_float2 (0.0f, 0.0f) * make_float2 (_S66) - _S65) / make_float2 (_S68);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S77;
    (&_S77)->primal_0 = _S65 / make_float2 (_S66);
    (&_S77)->differential_0 = s_diff_uv_2;
    FixedArray<float, 1>  _S78 = dist_coeffs_4;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S79 = s_fwd_DistNone_distort_0(&_S77, &_S78);
    float _S80 = _S79.differential_0.y * fy_1;
    *&(((&J_1)->rows + (int(0)))->z) = _S79.differential_0.x * fx_1;
    *&(((&J_1)->rows + (int(1)))->z) = _S80;
    return J_1;
}

inline __device__ Matrix<float, 2, 3>  fisheye_proj_jac_none(float3  p_view_6, float4  intrins_6, FixedArray<float, 1>  dist_coeffs_5)
{
    Matrix<float, 2, 3>  J_2;
    float2  _S81 = float2 {p_view_6.x, p_view_6.y};
    float2  _S82 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S83;
    (&_S83)->primal_0 = _S81;
    (&_S83)->differential_0 = _S82;
    DiffPair_float_0 _S84 = s_fwd_length_impl_0(&_S83);
    float _S85 = p_view_6.z;
    DiffPair_float_0 _S86;
    (&_S86)->primal_0 = _S84.primal_0;
    (&_S86)->differential_0 = _S84.differential_0;
    DiffPair_float_0 _S87;
    (&_S87)->primal_0 = _S85;
    (&_S87)->differential_0 = 0.0f;
    DiffPair_float_0 _S88 = _d_atan2_0(&_S86, &_S87);
    float k_2;
    float s_diff_k_0;
    if((_S88.primal_0) < 0.00100000004749745f)
    {
        float _S89 = _S88.differential_0 * _S88.primal_0;
        float _S90 = 1.0f - _S88.primal_0 * _S88.primal_0 / 3.0f;
        float _S91 = ((0.0f - (_S89 + _S89) * 0.3333333432674408f) * _S85 - _S90 * 0.0f) / (_S85 * _S85);
        k_2 = _S90 / _S85;
        s_diff_k_0 = _S91;
    }
    else
    {
        float _S92 = (_S88.differential_0 * _S84.primal_0 - _S88.primal_0 * _S84.differential_0) / (_S84.primal_0 * _S84.primal_0);
        k_2 = _S88.primal_0 / _S84.primal_0;
        s_diff_k_0 = _S92;
    }
    float2  _S93 = _S81 * make_float2 (k_2);
    float2  _S94 = _S82 * make_float2 (k_2) + make_float2 (s_diff_k_0) * _S81;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S95;
    (&_S95)->primal_0 = _S93;
    (&_S95)->differential_0 = _S94;
    FixedArray<float, 1>  _S96 = dist_coeffs_5;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S97 = s_fwd_DistNone_distort_0(&_S95, &_S96);
    float fx_2 = intrins_6.x;
    float fy_2 = intrins_6.y;
    float _S98 = _S97.differential_0.y * fy_2;
    *&(((&J_2)->rows + (int(0)))->x) = _S97.differential_0.x * fx_2;
    *&(((&J_2)->rows + (int(1)))->x) = _S98;
    float2  _S99 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S100;
    (&_S100)->primal_0 = _S81;
    (&_S100)->differential_0 = _S99;
    DiffPair_float_0 _S101 = s_fwd_length_impl_0(&_S100);
    DiffPair_float_0 _S102;
    (&_S102)->primal_0 = _S101.primal_0;
    (&_S102)->differential_0 = _S101.differential_0;
    DiffPair_float_0 _S103;
    (&_S103)->primal_0 = _S85;
    (&_S103)->differential_0 = 0.0f;
    DiffPair_float_0 _S104 = _d_atan2_0(&_S102, &_S103);
    if((_S104.primal_0) < 0.00100000004749745f)
    {
        float _S105 = _S104.differential_0 * _S104.primal_0;
        float _S106 = 1.0f - _S104.primal_0 * _S104.primal_0 / 3.0f;
        float _S107 = ((0.0f - (_S105 + _S105) * 0.3333333432674408f) * _S85 - _S106 * 0.0f) / (_S85 * _S85);
        k_2 = _S106 / _S85;
        s_diff_k_0 = _S107;
    }
    else
    {
        float _S108 = (_S104.differential_0 * _S101.primal_0 - _S104.primal_0 * _S101.differential_0) / (_S101.primal_0 * _S101.primal_0);
        k_2 = _S104.primal_0 / _S101.primal_0;
        s_diff_k_0 = _S108;
    }
    float2  _S109 = _S81 * make_float2 (k_2);
    float2  _S110 = _S99 * make_float2 (k_2) + make_float2 (s_diff_k_0) * _S81;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S111;
    (&_S111)->primal_0 = _S109;
    (&_S111)->differential_0 = _S110;
    FixedArray<float, 1>  _S112 = dist_coeffs_5;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S113 = s_fwd_DistNone_distort_0(&_S111, &_S112);
    float _S114 = _S113.differential_0.y * fy_2;
    *&(((&J_2)->rows + (int(0)))->y) = _S113.differential_0.x * fx_2;
    *&(((&J_2)->rows + (int(1)))->y) = _S114;
    float2  _S115 = make_float2 (0.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S116;
    (&_S116)->primal_0 = _S81;
    (&_S116)->differential_0 = _S115;
    DiffPair_float_0 _S117 = s_fwd_length_impl_0(&_S116);
    DiffPair_float_0 _S118;
    (&_S118)->primal_0 = _S117.primal_0;
    (&_S118)->differential_0 = _S117.differential_0;
    DiffPair_float_0 _S119;
    (&_S119)->primal_0 = _S85;
    (&_S119)->differential_0 = 1.0f;
    DiffPair_float_0 _S120 = _d_atan2_0(&_S118, &_S119);
    if((_S120.primal_0) < 0.00100000004749745f)
    {
        float _S121 = _S120.differential_0 * _S120.primal_0;
        float _S122 = 1.0f - _S120.primal_0 * _S120.primal_0 / 3.0f;
        float _S123 = ((0.0f - (_S121 + _S121) * 0.3333333432674408f) * _S85 - _S122) / (_S85 * _S85);
        k_2 = _S122 / _S85;
        s_diff_k_0 = _S123;
    }
    else
    {
        float _S124 = (_S120.differential_0 * _S117.primal_0 - _S120.primal_0 * _S117.differential_0) / (_S117.primal_0 * _S117.primal_0);
        k_2 = _S120.primal_0 / _S117.primal_0;
        s_diff_k_0 = _S124;
    }
    float2  _S125 = _S81 * make_float2 (k_2);
    float2  _S126 = _S115 * make_float2 (k_2) + make_float2 (s_diff_k_0) * _S81;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S127;
    (&_S127)->primal_0 = _S125;
    (&_S127)->differential_0 = _S126;
    FixedArray<float, 1>  _S128 = dist_coeffs_5;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S129 = s_fwd_DistNone_distort_0(&_S127, &_S128);
    float _S130 = _S129.differential_0.y * fy_2;
    *&(((&J_2)->rows + (int(0)))->z) = _S129.differential_0.x * fx_2;
    *&(((&J_2)->rows + (int(1)))->z) = _S130;
    return J_2;
}

inline __device__ Matrix<float, 2, 3>  equisolid_proj_jac_none(float3  p_view_7, float4  intrins_7, FixedArray<float, 1>  dist_coeffs_6)
{
    Matrix<float, 2, 3>  J_3;
    float2  _S131 = float2 {p_view_7.x, p_view_7.y};
    float2  _S132 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S133;
    (&_S133)->primal_0 = _S131;
    (&_S133)->differential_0 = _S132;
    DiffPair_float_0 _S134 = s_fwd_length_impl_0(&_S133);
    float _S135 = p_view_7.z;
    DiffPair_float_0 _S136;
    (&_S136)->primal_0 = _S134.primal_0;
    (&_S136)->differential_0 = _S134.differential_0;
    DiffPair_float_0 _S137;
    (&_S137)->primal_0 = _S135;
    (&_S137)->differential_0 = 0.0f;
    DiffPair_float_0 _S138 = _d_atan2_0(&_S136, &_S137);
    float k_3;
    float s_diff_k_1;
    if((_S134.primal_0) < 9.99999997475242708e-07f)
    {
        float _S139 = _S138.differential_0 * _S138.primal_0;
        float _S140 = 1.0f - _S138.primal_0 * _S138.primal_0 / 24.0f;
        float _S141 = ((0.0f - (_S139 + _S139) * 0.0416666679084301f) * _S135 - _S140 * 0.0f) / (_S135 * _S135);
        k_3 = _S140 / _S135;
        s_diff_k_1 = _S141;
    }
    else
    {
        float _S142 = _S138.differential_0 * 0.5f;
        DiffPair_float_0 _S143;
        (&_S143)->primal_0 = 0.5f * _S138.primal_0;
        (&_S143)->differential_0 = _S142;
        DiffPair_float_0 _S144 = _d_sin_0(&_S143);
        float _S145 = 2.0f * _S144.primal_0;
        float _S146 = (_S144.differential_0 * 2.0f * _S134.primal_0 - _S145 * _S134.differential_0) / (_S134.primal_0 * _S134.primal_0);
        k_3 = _S145 / _S134.primal_0;
        s_diff_k_1 = _S146;
    }
    float2  _S147 = _S131 * make_float2 (k_3);
    float2  _S148 = _S132 * make_float2 (k_3) + make_float2 (s_diff_k_1) * _S131;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S149;
    (&_S149)->primal_0 = _S147;
    (&_S149)->differential_0 = _S148;
    FixedArray<float, 1>  _S150 = dist_coeffs_6;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S151 = s_fwd_DistNone_distort_0(&_S149, &_S150);
    float fx_3 = intrins_7.x;
    float fy_3 = intrins_7.y;
    float _S152 = _S151.differential_0.y * fy_3;
    *&(((&J_3)->rows + (int(0)))->x) = _S151.differential_0.x * fx_3;
    *&(((&J_3)->rows + (int(1)))->x) = _S152;
    float2  _S153 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S154;
    (&_S154)->primal_0 = _S131;
    (&_S154)->differential_0 = _S153;
    DiffPair_float_0 _S155 = s_fwd_length_impl_0(&_S154);
    DiffPair_float_0 _S156;
    (&_S156)->primal_0 = _S155.primal_0;
    (&_S156)->differential_0 = _S155.differential_0;
    DiffPair_float_0 _S157;
    (&_S157)->primal_0 = _S135;
    (&_S157)->differential_0 = 0.0f;
    DiffPair_float_0 _S158 = _d_atan2_0(&_S156, &_S157);
    if((_S155.primal_0) < 9.99999997475242708e-07f)
    {
        float _S159 = _S158.differential_0 * _S158.primal_0;
        float _S160 = 1.0f - _S158.primal_0 * _S158.primal_0 / 24.0f;
        float _S161 = ((0.0f - (_S159 + _S159) * 0.0416666679084301f) * _S135 - _S160 * 0.0f) / (_S135 * _S135);
        k_3 = _S160 / _S135;
        s_diff_k_1 = _S161;
    }
    else
    {
        float _S162 = _S158.differential_0 * 0.5f;
        DiffPair_float_0 _S163;
        (&_S163)->primal_0 = 0.5f * _S158.primal_0;
        (&_S163)->differential_0 = _S162;
        DiffPair_float_0 _S164 = _d_sin_0(&_S163);
        float _S165 = 2.0f * _S164.primal_0;
        float _S166 = (_S164.differential_0 * 2.0f * _S155.primal_0 - _S165 * _S155.differential_0) / (_S155.primal_0 * _S155.primal_0);
        k_3 = _S165 / _S155.primal_0;
        s_diff_k_1 = _S166;
    }
    float2  _S167 = _S131 * make_float2 (k_3);
    float2  _S168 = _S153 * make_float2 (k_3) + make_float2 (s_diff_k_1) * _S131;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S169;
    (&_S169)->primal_0 = _S167;
    (&_S169)->differential_0 = _S168;
    FixedArray<float, 1>  _S170 = dist_coeffs_6;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S171 = s_fwd_DistNone_distort_0(&_S169, &_S170);
    float _S172 = _S171.differential_0.y * fy_3;
    *&(((&J_3)->rows + (int(0)))->y) = _S171.differential_0.x * fx_3;
    *&(((&J_3)->rows + (int(1)))->y) = _S172;
    float2  _S173 = make_float2 (0.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S174;
    (&_S174)->primal_0 = _S131;
    (&_S174)->differential_0 = _S173;
    DiffPair_float_0 _S175 = s_fwd_length_impl_0(&_S174);
    DiffPair_float_0 _S176;
    (&_S176)->primal_0 = _S175.primal_0;
    (&_S176)->differential_0 = _S175.differential_0;
    DiffPair_float_0 _S177;
    (&_S177)->primal_0 = _S135;
    (&_S177)->differential_0 = 1.0f;
    DiffPair_float_0 _S178 = _d_atan2_0(&_S176, &_S177);
    if((_S175.primal_0) < 9.99999997475242708e-07f)
    {
        float _S179 = _S178.differential_0 * _S178.primal_0;
        float _S180 = 1.0f - _S178.primal_0 * _S178.primal_0 / 24.0f;
        float _S181 = ((0.0f - (_S179 + _S179) * 0.0416666679084301f) * _S135 - _S180) / (_S135 * _S135);
        k_3 = _S180 / _S135;
        s_diff_k_1 = _S181;
    }
    else
    {
        float _S182 = _S178.differential_0 * 0.5f;
        DiffPair_float_0 _S183;
        (&_S183)->primal_0 = 0.5f * _S178.primal_0;
        (&_S183)->differential_0 = _S182;
        DiffPair_float_0 _S184 = _d_sin_0(&_S183);
        float _S185 = 2.0f * _S184.primal_0;
        float _S186 = (_S184.differential_0 * 2.0f * _S175.primal_0 - _S185 * _S175.differential_0) / (_S175.primal_0 * _S175.primal_0);
        k_3 = _S185 / _S175.primal_0;
        s_diff_k_1 = _S186;
    }
    float2  _S187 = _S131 * make_float2 (k_3);
    float2  _S188 = _S173 * make_float2 (k_3) + make_float2 (s_diff_k_1) * _S131;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S189;
    (&_S189)->primal_0 = _S187;
    (&_S189)->differential_0 = _S188;
    FixedArray<float, 1>  _S190 = dist_coeffs_6;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S191 = s_fwd_DistNone_distort_0(&_S189, &_S190);
    float _S192 = _S191.differential_0.y * fy_3;
    *&(((&J_3)->rows + (int(0)))->z) = _S191.differential_0.x * fx_3;
    *&(((&J_3)->rows + (int(1)))->z) = _S192;
    return J_3;
}

inline __device__ float2  distort_point_none(float2  uv_7, int camera_model_0, FixedArray<float, 1>  dist_coeffs_7)
{
    float2  _S193;
    for(;;)
    {
        if(camera_model_0 == int(3))
        {
            _S193 = uv_7;
            break;
        }
        float k_4;
        if(camera_model_0 == int(1))
        {
            float r_5 = length_0(uv_7);
            float theta_2 = (F32_atan((r_5)));
            if(r_5 < 0.00100000004749745f)
            {
                k_4 = 1.0f - theta_2 * theta_2 / 6.0f;
            }
            else
            {
                k_4 = theta_2 / r_5;
            }
            _S193 = uv_7 * make_float2 (k_4);
        }
        else
        {
            if(camera_model_0 == int(2))
            {
                float r_6 = length_0(uv_7);
                float theta_3 = (F32_atan((r_6)));
                if(r_6 < 0.00100000004749745f)
                {
                    k_4 = 1.0f - theta_3 * theta_3 / 24.0f;
                }
                else
                {
                    k_4 = 2.0f * (F32_sin((0.5f * theta_3))) / r_6;
                }
                _S193 = uv_7 * make_float2 (k_4);
            }
            else
            {
                _S193 = uv_7;
            }
        }
        FixedArray<float, 1>  _S194 = dist_coeffs_7;
        float2  _S195 = DistNone_distort_0(_S193, &_S194);
        _S193 = _S195;
        break;
    }
    return _S193;
}

inline __device__ bool undistort_point_0(float2  uv_8, FixedArray<float, 1>  * dist_coeffs_8, int maxiter_0, float2  * uv_undist_0)
{
    *uv_undist_0 = uv_8;
    return true;
}

inline __device__ float2  DistOpenCV_distort_0(float2  uv_9, FixedArray<float, 4>  * coeffs_2)
{
    float u_0 = uv_9.x;
    float v_0 = uv_9.y;
    float r2_0 = u_0 * u_0 + v_0 * v_0;
    return uv_9 * make_float2 (1.0f + r2_0 * ((*coeffs_2)[int(0)] + r2_0 * (*coeffs_2)[int(1)])) + make_float2 (2.0f * (*coeffs_2)[int(2)] * u_0 * v_0 + (*coeffs_2)[int(3)] * (r2_0 + 2.0f * u_0 * u_0), 2.0f * (*coeffs_2)[int(3)] * u_0 * v_0 + (*coeffs_2)[int(2)] * (r2_0 + 2.0f * v_0 * v_0));
}

inline __device__ DiffPair_vectorx3Cfloatx2C2x3E_0 s_fwd_DistOpenCV_distort_0(DiffPair_vectorx3Cfloatx2C2x3E_0 * dpuv_1, FixedArray<float, 4>  * coeffs_3)
{
    float u_1 = dpuv_1->primal_0.x;
    float s_diff_u_0 = dpuv_1->differential_0.x;
    float v_1 = dpuv_1->primal_0.y;
    float s_diff_v_0 = dpuv_1->differential_0.y;
    float _S196 = s_diff_u_0 * u_1;
    float _S197 = s_diff_v_0 * v_1;
    float r2_1 = u_1 * u_1 + v_1 * v_1;
    float s_diff_r2_0 = _S196 + _S196 + (_S197 + _S197);
    float _S198 = (*coeffs_3)[int(0)] + r2_1 * (*coeffs_3)[int(1)];
    float radial_0 = 1.0f + r2_1 * _S198;
    float _S199 = 2.0f * (*coeffs_3)[int(2)];
    float _S200 = _S199 * u_1;
    float _S201 = 2.0f * u_1;
    float _S202 = 2.0f * (*coeffs_3)[int(3)];
    float _S203 = _S202 * u_1;
    float _S204 = 2.0f * v_1;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S205 = { dpuv_1->primal_0 * make_float2 (radial_0) + make_float2 (_S200 * v_1 + (*coeffs_3)[int(3)] * (r2_1 + _S201 * u_1), _S203 * v_1 + (*coeffs_3)[int(2)] * (r2_1 + _S204 * v_1)), dpuv_1->differential_0 * make_float2 (radial_0) + make_float2 (s_diff_r2_0 * _S198 + s_diff_r2_0 * (*coeffs_3)[int(1)] * r2_1) * dpuv_1->primal_0 + make_float2 (s_diff_u_0 * _S199 * v_1 + s_diff_v_0 * _S200 + (s_diff_r2_0 + (s_diff_u_0 * 2.0f * u_1 + s_diff_u_0 * _S201)) * (*coeffs_3)[int(3)], s_diff_u_0 * _S202 * v_1 + s_diff_v_0 * _S203 + (s_diff_r2_0 + (s_diff_v_0 * 2.0f * v_1 + s_diff_v_0 * _S204)) * (*coeffs_3)[int(2)]) };
    return _S205;
}

inline __device__ bool undistort_point_1(float2  uv_10, FixedArray<float, 4>  * dist_coeffs_9, int maxiter_1, float2  * uv_undist_1)
{
    int i_5 = int(0);
    float2  q_0 = uv_10;
    for(;;)
    {
        if(i_5 < maxiter_1)
        {
        }
        else
        {
            break;
        }
        float2  _S206 = DistOpenCV_distort_0(q_0, dist_coeffs_9);
        float2  r_7 = _S206 - uv_10;
        float2  _S207 = make_float2 (1.0f, 0.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S208;
        (&_S208)->primal_0 = q_0;
        (&_S208)->differential_0 = _S207;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S209 = s_fwd_DistOpenCV_distort_0(&_S208, dist_coeffs_9);
        float2  _S210 = make_float2 (0.0f, 1.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S211;
        (&_S211)->primal_0 = q_0;
        (&_S211)->differential_0 = _S210;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S212 = s_fwd_DistOpenCV_distort_0(&_S211, dist_coeffs_9);
        Matrix<float, 2, 2>  _S213 = transpose_1(makeMatrix<float, 2, 2> (_S209.differential_0, _S212.differential_0));
        float inv_det_0 = 1.0f / (_S213.rows[int(0)].x * _S213.rows[int(1)].y - _S213.rows[int(0)].y * _S213.rows[int(1)].x);
        float _S214 = r_7.x;
        float _S215 = r_7.y;
        float2  q_1 = q_0 - make_float2 ((_S214 * _S213.rows[int(1)].y - _S215 * _S213.rows[int(0)].y) * inv_det_0, (- _S214 * _S213.rows[int(1)].x + _S215 * _S213.rows[int(0)].x) * inv_det_0);
        i_5 = i_5 + int(1);
        q_0 = q_1;
    }
    *uv_undist_1 = q_0;
    float2  _S216 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S217;
    (&_S217)->primal_0 = q_0;
    (&_S217)->differential_0 = _S216;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S218 = s_fwd_DistOpenCV_distort_0(&_S217, dist_coeffs_9);
    float2  _S219 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S220;
    (&_S220)->primal_0 = q_0;
    (&_S220)->differential_0 = _S219;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S221 = s_fwd_DistOpenCV_distort_0(&_S220, dist_coeffs_9);
    Matrix<float, 2, 2>  _S222 = transpose_1(makeMatrix<float, 2, 2> (_S218.differential_0, _S221.differential_0));
    float _S223 = (F32_min((determinant_0(_S222)), ((F32_min((_S222.rows[int(0)].x), (_S222.rows[int(1)].y))))));
    bool _S224;
    if(_S223 > 0.25f)
    {
        _S224 = _S223 < 4.0f;
    }
    else
    {
        _S224 = false;
    }
    if(_S224)
    {
        float2  _S225 = DistOpenCV_distort_0(q_0, dist_coeffs_9);
        _S224 = (dot_0(q_0, _S225)) >= 0.0f;
    }
    else
    {
        _S224 = false;
    }
    if(_S224)
    {
        float2  _S226 = DistOpenCV_distort_0(*uv_undist_1, dist_coeffs_9);
        _S224 = (length_0(_S226 - uv_10)) < 0.00999999977648258f;
    }
    else
    {
        _S224 = false;
    }
    return _S224;
}

inline __device__ float2  DistThinPrism_distort_0(float2  uv_11, FixedArray<float, 8>  * coeffs_4)
{
    float u_2 = uv_11.x;
    float v_2 = uv_11.y;
    float r2_2 = u_2 * u_2 + v_2 * v_2;
    return uv_11 * make_float2 (1.0f + r2_2 * ((*coeffs_4)[int(0)] + r2_2 * ((*coeffs_4)[int(1)] + r2_2 * ((*coeffs_4)[int(2)] + r2_2 * (*coeffs_4)[int(3)])))) + make_float2 (2.0f * (*coeffs_4)[int(4)] * u_2 * v_2 + (*coeffs_4)[int(5)] * (r2_2 + 2.0f * u_2 * u_2) + (*coeffs_4)[int(6)] * r2_2, 2.0f * (*coeffs_4)[int(5)] * u_2 * v_2 + (*coeffs_4)[int(4)] * (r2_2 + 2.0f * v_2 * v_2) + (*coeffs_4)[int(7)] * r2_2);
}

inline __device__ DiffPair_vectorx3Cfloatx2C2x3E_0 s_fwd_DistThinPrism_distort_0(DiffPair_vectorx3Cfloatx2C2x3E_0 * dpuv_2, FixedArray<float, 8>  * coeffs_5)
{
    float u_3 = dpuv_2->primal_0.x;
    float s_diff_u_1 = dpuv_2->differential_0.x;
    float v_3 = dpuv_2->primal_0.y;
    float s_diff_v_1 = dpuv_2->differential_0.y;
    float _S227 = s_diff_u_1 * u_3;
    float _S228 = s_diff_v_1 * v_3;
    float r2_3 = u_3 * u_3 + v_3 * v_3;
    float s_diff_r2_1 = _S227 + _S227 + (_S228 + _S228);
    float _S229 = (*coeffs_5)[int(2)] + r2_3 * (*coeffs_5)[int(3)];
    float _S230 = (*coeffs_5)[int(1)] + r2_3 * _S229;
    float _S231 = (*coeffs_5)[int(0)] + r2_3 * _S230;
    float radial_1 = 1.0f + r2_3 * _S231;
    float _S232 = 2.0f * (*coeffs_5)[int(4)];
    float _S233 = _S232 * u_3;
    float _S234 = 2.0f * u_3;
    float _S235 = 2.0f * (*coeffs_5)[int(5)];
    float _S236 = _S235 * u_3;
    float _S237 = 2.0f * v_3;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S238 = { dpuv_2->primal_0 * make_float2 (radial_1) + make_float2 (_S233 * v_3 + (*coeffs_5)[int(5)] * (r2_3 + _S234 * u_3) + (*coeffs_5)[int(6)] * r2_3, _S236 * v_3 + (*coeffs_5)[int(4)] * (r2_3 + _S237 * v_3) + (*coeffs_5)[int(7)] * r2_3), dpuv_2->differential_0 * make_float2 (radial_1) + make_float2 (s_diff_r2_1 * _S231 + (s_diff_r2_1 * _S230 + (s_diff_r2_1 * _S229 + s_diff_r2_1 * (*coeffs_5)[int(3)] * r2_3) * r2_3) * r2_3) * dpuv_2->primal_0 + make_float2 (s_diff_u_1 * _S232 * v_3 + s_diff_v_1 * _S233 + (s_diff_r2_1 + (s_diff_u_1 * 2.0f * u_3 + s_diff_u_1 * _S234)) * (*coeffs_5)[int(5)] + s_diff_r2_1 * (*coeffs_5)[int(6)], s_diff_u_1 * _S235 * v_3 + s_diff_v_1 * _S236 + (s_diff_r2_1 + (s_diff_v_1 * 2.0f * v_3 + s_diff_v_1 * _S237)) * (*coeffs_5)[int(4)] + s_diff_r2_1 * (*coeffs_5)[int(7)]) };
    return _S238;
}

inline __device__ bool undistort_point_2(float2  uv_12, FixedArray<float, 8>  * dist_coeffs_10, int maxiter_2, float2  * uv_undist_2)
{
    int i_6 = int(0);
    float2  q_2 = uv_12;
    for(;;)
    {
        if(i_6 < maxiter_2)
        {
        }
        else
        {
            break;
        }
        float2  _S239 = DistThinPrism_distort_0(q_2, dist_coeffs_10);
        float2  r_8 = _S239 - uv_12;
        float2  _S240 = make_float2 (1.0f, 0.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S241;
        (&_S241)->primal_0 = q_2;
        (&_S241)->differential_0 = _S240;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S242 = s_fwd_DistThinPrism_distort_0(&_S241, dist_coeffs_10);
        float2  _S243 = make_float2 (0.0f, 1.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S244;
        (&_S244)->primal_0 = q_2;
        (&_S244)->differential_0 = _S243;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S245 = s_fwd_DistThinPrism_distort_0(&_S244, dist_coeffs_10);
        Matrix<float, 2, 2>  _S246 = transpose_1(makeMatrix<float, 2, 2> (_S242.differential_0, _S245.differential_0));
        float inv_det_1 = 1.0f / (_S246.rows[int(0)].x * _S246.rows[int(1)].y - _S246.rows[int(0)].y * _S246.rows[int(1)].x);
        float _S247 = r_8.x;
        float _S248 = r_8.y;
        float2  q_3 = q_2 - make_float2 ((_S247 * _S246.rows[int(1)].y - _S248 * _S246.rows[int(0)].y) * inv_det_1, (- _S247 * _S246.rows[int(1)].x + _S248 * _S246.rows[int(0)].x) * inv_det_1);
        i_6 = i_6 + int(1);
        q_2 = q_3;
    }
    *uv_undist_2 = q_2;
    float2  _S249 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S250;
    (&_S250)->primal_0 = q_2;
    (&_S250)->differential_0 = _S249;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S251 = s_fwd_DistThinPrism_distort_0(&_S250, dist_coeffs_10);
    float2  _S252 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S253;
    (&_S253)->primal_0 = q_2;
    (&_S253)->differential_0 = _S252;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S254 = s_fwd_DistThinPrism_distort_0(&_S253, dist_coeffs_10);
    Matrix<float, 2, 2>  _S255 = transpose_1(makeMatrix<float, 2, 2> (_S251.differential_0, _S254.differential_0));
    float _S256 = (F32_min((determinant_0(_S255)), ((F32_min((_S255.rows[int(0)].x), (_S255.rows[int(1)].y))))));
    bool _S257;
    if(_S256 > 0.25f)
    {
        _S257 = _S256 < 4.0f;
    }
    else
    {
        _S257 = false;
    }
    if(_S257)
    {
        float2  _S258 = DistThinPrism_distort_0(q_2, dist_coeffs_10);
        _S257 = (dot_0(q_2, _S258)) >= 0.0f;
    }
    else
    {
        _S257 = false;
    }
    if(_S257)
    {
        float2  _S259 = DistThinPrism_distort_0(*uv_undist_2, dist_coeffs_10);
        _S257 = (length_0(_S259 - uv_12)) < 0.00999999977648258f;
    }
    else
    {
        _S257 = false;
    }
    return _S257;
}

inline __device__ int clamp_0(int x_13, int minBound_0, int maxBound_0)
{
    return (I32_min(((I32_max((x_13), (minBound_0)))), (maxBound_0)));
}

inline __device__ float DistKBPolarSpline_cubic_0(float a_0, float b_0, float c_3, float d_0, float t_0)
{
    return b_0 + 0.5f * t_0 * (c_3 - a_0 + t_0 * (2.0f * a_0 - 5.0f * b_0 + 4.0f * c_3 - d_0 + t_0 * (3.0f * (b_0 - c_3) + d_0 - a_0)));
}

inline __device__ float2  DistKBPolarSpline_distort_0(float2  uv_13, FixedArray<float, 58>  * coeffs_6)
{
    float r2_4 = dot_0(uv_13, uv_13);
    float2  kb_0 = uv_13 * make_float2 (1.0f + r2_4 * ((*coeffs_6)[int(0)] + r2_4 * ((*coeffs_6)[int(1)] + r2_4 * ((*coeffs_6)[int(2)] + r2_4 * (*coeffs_6)[int(3)]))));
    float2  grid_0 = kb_0 * make_float2 ((*coeffs_6)[int(4)], (*coeffs_6)[int(5)]);
    if((dot_0(grid_0, grid_0)) < 9.99999968265522539e-21f)
    {
        return kb_0;
    }
    float radius_0 = length_0(grid_0);
    float _S260 = grid_0.y;
    float _S261 = grid_0.x;
    float theta_4 = (F32_atan2((_S260), (_S261))) * 0.79577469825744629f;
    float theta_5;
    if(theta_4 < 0.0f)
    {
        theta_5 = theta_4 + 5.0f;
    }
    else
    {
        theta_5 = theta_4;
    }
    int _S262 = int((F32_floor((radius_0))));
    int _S263 = int((F32_floor((theta_5))));
    int2  _S264 = make_int2 (int(0));
    float2  _S265 = make_float2 ((float)_S264.x, (float)_S264.y);
    float2  rt_0 = _S265;
    FixedArray<float, 4>  rows_0;
    int _S266 = clamp_0(_S262 - int(1), int(0), int(6));
    int col_0 = (_S263 + int(4)) % int(5);
    FixedArray<float, 4>  nodes_0;
    bool _S267 = _S266 < int(2);
    float _S268;
    if(_S267)
    {
        _S268 = 0.0f;
    }
    else
    {
        _S268 = (*coeffs_6)[int(8) + (_S266 - int(2)) * int(5) + col_0];
    }
    nodes_0[int(0)] = _S268;
    int col_1 = (_S263 + int(1) + int(4)) % int(5);
    if(_S267)
    {
        _S268 = 0.0f;
    }
    else
    {
        _S268 = (*coeffs_6)[int(8) + (_S266 - int(2)) * int(5) + col_1];
    }
    nodes_0[int(1)] = _S268;
    int col_2 = (_S263 + int(2) + int(4)) % int(5);
    if(_S267)
    {
        _S268 = 0.0f;
    }
    else
    {
        _S268 = (*coeffs_6)[int(8) + (_S266 - int(2)) * int(5) + col_2];
    }
    nodes_0[int(2)] = _S268;
    int col_3 = (_S263 + int(3) + int(4)) % int(5);
    if(_S267)
    {
        _S268 = 0.0f;
    }
    else
    {
        _S268 = (*coeffs_6)[int(8) + (_S266 - int(2)) * int(5) + col_3];
    }
    nodes_0[int(3)] = _S268;
    float _S269 = theta_5 - float(_S263);
    rows_0[int(0)] = DistKBPolarSpline_cubic_0(nodes_0[int(0)], nodes_0[int(1)], nodes_0[int(2)], nodes_0[int(3)], _S269);
    int _S270 = clamp_0(_S262 + int(1) - int(1), int(0), int(6));
    FixedArray<float, 4>  nodes_1;
    bool _S271 = _S270 < int(2);
    if(_S271)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(8) + (_S270 - int(2)) * int(5) + col_0];
    }
    nodes_1[int(0)] = theta_5;
    if(_S271)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(8) + (_S270 - int(2)) * int(5) + col_1];
    }
    nodes_1[int(1)] = theta_5;
    if(_S271)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(8) + (_S270 - int(2)) * int(5) + col_2];
    }
    nodes_1[int(2)] = theta_5;
    if(_S271)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(8) + (_S270 - int(2)) * int(5) + col_3];
    }
    nodes_1[int(3)] = theta_5;
    rows_0[int(1)] = DistKBPolarSpline_cubic_0(nodes_1[int(0)], nodes_1[int(1)], nodes_1[int(2)], nodes_1[int(3)], _S269);
    int _S272 = clamp_0(_S262 + int(2) - int(1), int(0), int(6));
    FixedArray<float, 4>  nodes_2;
    bool _S273 = _S272 < int(2);
    if(_S273)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(8) + (_S272 - int(2)) * int(5) + col_0];
    }
    nodes_2[int(0)] = theta_5;
    if(_S273)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(8) + (_S272 - int(2)) * int(5) + col_1];
    }
    nodes_2[int(1)] = theta_5;
    if(_S273)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(8) + (_S272 - int(2)) * int(5) + col_2];
    }
    nodes_2[int(2)] = theta_5;
    if(_S273)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(8) + (_S272 - int(2)) * int(5) + col_3];
    }
    nodes_2[int(3)] = theta_5;
    rows_0[int(2)] = DistKBPolarSpline_cubic_0(nodes_2[int(0)], nodes_2[int(1)], nodes_2[int(2)], nodes_2[int(3)], _S269);
    int _S274 = clamp_0(_S262 + int(3) - int(1), int(0), int(6));
    FixedArray<float, 4>  nodes_3;
    bool _S275 = _S274 < int(2);
    if(_S275)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(8) + (_S274 - int(2)) * int(5) + col_0];
    }
    nodes_3[int(0)] = theta_5;
    if(_S275)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(8) + (_S274 - int(2)) * int(5) + col_1];
    }
    nodes_3[int(1)] = theta_5;
    if(_S275)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(8) + (_S274 - int(2)) * int(5) + col_2];
    }
    nodes_3[int(2)] = theta_5;
    if(_S275)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(8) + (_S274 - int(2)) * int(5) + col_3];
    }
    nodes_3[int(3)] = theta_5;
    float _S276 = DistKBPolarSpline_cubic_0(nodes_3[int(0)], nodes_3[int(1)], nodes_3[int(2)], nodes_3[int(3)], _S269);
    rows_0[int(3)] = _S276;
    float _S277 = radius_0 - float(_S262);
    *&((&rt_0)->x) = DistKBPolarSpline_cubic_0(rows_0[int(0)], rows_0[int(1)], rows_0[int(2)], _S276, _S277);
    FixedArray<float, 4>  rows_1;
    FixedArray<float, 4>  nodes_4;
    if(_S267)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(33) + (_S266 - int(2)) * int(5) + col_0];
    }
    nodes_4[int(0)] = theta_5;
    if(_S267)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(33) + (_S266 - int(2)) * int(5) + col_1];
    }
    nodes_4[int(1)] = theta_5;
    if(_S267)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(33) + (_S266 - int(2)) * int(5) + col_2];
    }
    nodes_4[int(2)] = theta_5;
    if(_S267)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(33) + (_S266 - int(2)) * int(5) + col_3];
    }
    nodes_4[int(3)] = theta_5;
    rows_1[int(0)] = DistKBPolarSpline_cubic_0(nodes_4[int(0)], nodes_4[int(1)], nodes_4[int(2)], nodes_4[int(3)], _S269);
    FixedArray<float, 4>  nodes_5;
    if(_S271)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(33) + (_S270 - int(2)) * int(5) + col_0];
    }
    nodes_5[int(0)] = theta_5;
    if(_S271)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(33) + (_S270 - int(2)) * int(5) + col_1];
    }
    nodes_5[int(1)] = theta_5;
    if(_S271)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(33) + (_S270 - int(2)) * int(5) + col_2];
    }
    nodes_5[int(2)] = theta_5;
    if(_S271)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(33) + (_S270 - int(2)) * int(5) + col_3];
    }
    nodes_5[int(3)] = theta_5;
    rows_1[int(1)] = DistKBPolarSpline_cubic_0(nodes_5[int(0)], nodes_5[int(1)], nodes_5[int(2)], nodes_5[int(3)], _S269);
    FixedArray<float, 4>  nodes_6;
    if(_S273)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(33) + (_S272 - int(2)) * int(5) + col_0];
    }
    nodes_6[int(0)] = theta_5;
    if(_S273)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(33) + (_S272 - int(2)) * int(5) + col_1];
    }
    nodes_6[int(1)] = theta_5;
    if(_S273)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(33) + (_S272 - int(2)) * int(5) + col_2];
    }
    nodes_6[int(2)] = theta_5;
    if(_S273)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(33) + (_S272 - int(2)) * int(5) + col_3];
    }
    nodes_6[int(3)] = theta_5;
    rows_1[int(2)] = DistKBPolarSpline_cubic_0(nodes_6[int(0)], nodes_6[int(1)], nodes_6[int(2)], nodes_6[int(3)], _S269);
    FixedArray<float, 4>  nodes_7;
    if(_S275)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(33) + (_S274 - int(2)) * int(5) + col_0];
    }
    nodes_7[int(0)] = theta_5;
    if(_S275)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(33) + (_S274 - int(2)) * int(5) + col_1];
    }
    nodes_7[int(1)] = theta_5;
    if(_S275)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(33) + (_S274 - int(2)) * int(5) + col_2];
    }
    nodes_7[int(2)] = theta_5;
    if(_S275)
    {
        theta_5 = 0.0f;
    }
    else
    {
        theta_5 = (*coeffs_6)[int(33) + (_S274 - int(2)) * int(5) + col_3];
    }
    nodes_7[int(3)] = theta_5;
    float _S278 = DistKBPolarSpline_cubic_0(nodes_7[int(0)], nodes_7[int(1)], nodes_7[int(2)], nodes_7[int(3)], _S269);
    rows_1[int(3)] = _S278;
    *&((&rt_0)->y) = DistKBPolarSpline_cubic_0(rows_1[int(0)], rows_1[int(1)], rows_1[int(2)], _S278, _S277);
    return kb_0 + make_float2 (rt_0.x * _S261 - rt_0.y * _S260, rt_0.x * _S260 + rt_0.y * _S261) / make_float2 (radius_0) * make_float2 ((*coeffs_6)[int(6)], (*coeffs_6)[int(7)]);
}

inline __device__ DiffPair_float_0 s_fwd_DistKBPolarSpline_cubic_0(DiffPair_float_0 * dpa_0, DiffPair_float_0 * dpb_0, DiffPair_float_0 * dpc_0, DiffPair_float_0 * dpd_0, DiffPair_float_0 * dpt_0)
{
    float _S279 = 0.5f * dpt_0->primal_0;
    float _S280 = 3.0f * (dpb_0->primal_0 - dpc_0->primal_0) + dpd_0->primal_0 - dpa_0->primal_0;
    float _S281 = 2.0f * dpa_0->primal_0 - 5.0f * dpb_0->primal_0 + 4.0f * dpc_0->primal_0 - dpd_0->primal_0 + dpt_0->primal_0 * _S280;
    float _S282 = dpc_0->primal_0 - dpa_0->primal_0 + dpt_0->primal_0 * _S281;
    DiffPair_float_0 _S283 = { dpb_0->primal_0 + _S279 * _S282, dpb_0->differential_0 + (dpt_0->differential_0 * 0.5f * _S282 + (dpc_0->differential_0 - dpa_0->differential_0 + (dpt_0->differential_0 * _S281 + (dpa_0->differential_0 * 2.0f - dpb_0->differential_0 * 5.0f + dpc_0->differential_0 * 4.0f - dpd_0->differential_0 + (dpt_0->differential_0 * _S280 + ((dpb_0->differential_0 - dpc_0->differential_0) * 3.0f + dpd_0->differential_0 - dpa_0->differential_0) * dpt_0->primal_0)) * dpt_0->primal_0)) * _S279) };
    return _S283;
}

inline __device__ DiffPair_vectorx3Cfloatx2C2x3E_0 s_fwd_DistKBPolarSpline_distort_0(DiffPair_vectorx3Cfloatx2C2x3E_0 * dpuv_3, FixedArray<float, 58>  * coeffs_7)
{
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S284;
    (&_S284)->primal_0 = dpuv_3->primal_0;
    (&_S284)->differential_0 = dpuv_3->differential_0;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S285;
    (&_S285)->primal_0 = dpuv_3->primal_0;
    (&_S285)->differential_0 = dpuv_3->differential_0;
    DiffPair_float_0 _S286 = _d_dot_2(&_S284, &_S285);
    float _S287 = (*coeffs_7)[int(2)] + _S286.primal_0 * (*coeffs_7)[int(3)];
    float _S288 = (*coeffs_7)[int(1)] + _S286.primal_0 * _S287;
    float _S289 = (*coeffs_7)[int(0)] + _S286.primal_0 * _S288;
    float radial_2 = 1.0f + _S286.primal_0 * _S289;
    float2  kb_1 = dpuv_3->primal_0 * make_float2 (radial_2);
    float2  s_diff_kb_0 = dpuv_3->differential_0 * make_float2 (radial_2) + make_float2 (_S286.differential_0 * _S289 + (_S286.differential_0 * _S288 + (_S286.differential_0 * _S287 + _S286.differential_0 * (*coeffs_7)[int(3)] * _S286.primal_0) * _S286.primal_0) * _S286.primal_0) * dpuv_3->primal_0;
    float2  _S290 = make_float2 ((*coeffs_7)[int(4)], (*coeffs_7)[int(5)]);
    float2  grid_1 = kb_1 * _S290;
    float2  _S291 = s_diff_kb_0 * _S290;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S292;
    (&_S292)->primal_0 = grid_1;
    (&_S292)->differential_0 = _S291;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S293;
    (&_S293)->primal_0 = grid_1;
    (&_S293)->differential_0 = _S291;
    DiffPair_float_0 _S294 = _d_dot_2(&_S292, &_S293);
    if((_S294.primal_0) < 9.99999968265522539e-21f)
    {
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S295 = { kb_1, s_diff_kb_0 };
        return _S295;
    }
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S296;
    (&_S296)->primal_0 = grid_1;
    (&_S296)->differential_0 = _S291;
    DiffPair_float_0 _S297 = s_fwd_length_impl_0(&_S296);
    float _S298 = grid_1.y;
    float _S299 = _S291.y;
    float _S300 = grid_1.x;
    float _S301 = _S291.x;
    DiffPair_float_0 _S302;
    (&_S302)->primal_0 = _S298;
    (&_S302)->differential_0 = _S299;
    DiffPair_float_0 _S303;
    (&_S303)->primal_0 = _S300;
    (&_S303)->differential_0 = _S301;
    DiffPair_float_0 _S304 = _d_atan2_0(&_S302, &_S303);
    float theta_6 = _S304.primal_0 * 0.79577469825744629f;
    float _S305 = _S304.differential_0 * 0.79577469825744629f;
    float theta_7;
    if(theta_6 < 0.0f)
    {
        theta_7 = theta_6 + 5.0f;
    }
    else
    {
        theta_7 = theta_6;
    }
    int _S306 = int((F32_floor((_S297.primal_0))));
    int _S307 = int((F32_floor((theta_7))));
    int2  _S308 = make_int2 (int(0));
    float2  rt_1 = make_float2 ((float)_S308.x, (float)_S308.y);
    int _S309 = clamp_0(_S306 - int(1), int(0), int(6));
    int col_4 = (_S307 + int(4)) % int(5);
    bool _S310 = _S309 < int(2);
    int _S311 = (_S309 - int(2)) * int(5);
    int _S312 = int(8) + _S311;
    float _S313 = (*coeffs_7)[_S312 + col_4];
    int col_5 = (_S307 + int(1) + int(4)) % int(5);
    float _S314 = (*coeffs_7)[_S312 + col_5];
    int col_6 = (_S307 + int(2) + int(4)) % int(5);
    float _S315 = (*coeffs_7)[_S312 + col_6];
    int col_7 = (_S307 + int(3) + int(4)) % int(5);
    float _S316 = (*coeffs_7)[_S312 + col_7];
    float _S317 = theta_7 - float(_S307);
    int _S318 = clamp_0(_S306 + int(1) - int(1), int(0), int(6));
    bool _S319 = _S318 < int(2);
    int _S320 = (_S318 - int(2)) * int(5);
    int _S321 = int(8) + _S320;
    float _S322 = (*coeffs_7)[_S321 + col_4];
    float _S323 = (*coeffs_7)[_S321 + col_5];
    float _S324 = (*coeffs_7)[_S321 + col_6];
    float _S325 = (*coeffs_7)[_S321 + col_7];
    int _S326 = clamp_0(_S306 + int(2) - int(1), int(0), int(6));
    bool _S327 = _S326 < int(2);
    int _S328 = (_S326 - int(2)) * int(5);
    int _S329 = int(8) + _S328;
    float _S330 = (*coeffs_7)[_S329 + col_4];
    float _S331 = (*coeffs_7)[_S329 + col_5];
    float _S332 = (*coeffs_7)[_S329 + col_6];
    float _S333 = (*coeffs_7)[_S329 + col_7];
    int _S334 = clamp_0(_S306 + int(3) - int(1), int(0), int(6));
    bool _S335 = _S334 < int(2);
    int _S336 = (_S334 - int(2)) * int(5);
    int _S337 = int(8) + _S336;
    float _S338 = (*coeffs_7)[_S337 + col_4];
    float _S339 = (*coeffs_7)[_S337 + col_5];
    float _S340 = (*coeffs_7)[_S337 + col_6];
    float _S341 = (*coeffs_7)[_S337 + col_7];
    float _S342 = _S297.primal_0 - float(_S306);
    int _S343 = int(33) + _S311;
    float _S344 = (*coeffs_7)[_S343 + col_4];
    float _S345 = (*coeffs_7)[_S343 + col_5];
    float _S346 = (*coeffs_7)[_S343 + col_6];
    float _S347 = (*coeffs_7)[_S343 + col_7];
    int _S348 = int(33) + _S320;
    float _S349 = (*coeffs_7)[_S348 + col_4];
    float _S350 = (*coeffs_7)[_S348 + col_5];
    float _S351 = (*coeffs_7)[_S348 + col_6];
    float _S352 = (*coeffs_7)[_S348 + col_7];
    int _S353 = int(33) + _S328;
    float _S354 = (*coeffs_7)[_S353 + col_4];
    float _S355 = (*coeffs_7)[_S353 + col_5];
    float _S356 = (*coeffs_7)[_S353 + col_6];
    float _S357 = (*coeffs_7)[_S353 + col_7];
    int _S358 = int(33) + _S336;
    float _S359 = (*coeffs_7)[_S358 + col_4];
    float _S360 = (*coeffs_7)[_S358 + col_5];
    float _S361 = (*coeffs_7)[_S358 + col_6];
    float _S362 = (*coeffs_7)[_S358 + col_7];
    float2  _S363 = make_float2 ((*coeffs_7)[int(6)], (*coeffs_7)[int(7)]);
    if(_S310)
    {
        theta_7 = 0.0f;
    }
    else
    {
        theta_7 = _S313;
    }
    float _S364;
    if(_S310)
    {
        _S364 = 0.0f;
    }
    else
    {
        _S364 = _S314;
    }
    float _S365;
    if(_S310)
    {
        _S365 = 0.0f;
    }
    else
    {
        _S365 = _S315;
    }
    float _S366;
    if(_S310)
    {
        _S366 = 0.0f;
    }
    else
    {
        _S366 = _S316;
    }
    DiffPair_float_0 _S367;
    (&_S367)->primal_0 = theta_7;
    (&_S367)->differential_0 = 0.0f;
    DiffPair_float_0 _S368;
    (&_S368)->primal_0 = _S364;
    (&_S368)->differential_0 = 0.0f;
    DiffPair_float_0 _S369;
    (&_S369)->primal_0 = _S365;
    (&_S369)->differential_0 = 0.0f;
    DiffPair_float_0 _S370;
    (&_S370)->primal_0 = _S366;
    (&_S370)->differential_0 = 0.0f;
    DiffPair_float_0 _S371;
    (&_S371)->primal_0 = _S317;
    (&_S371)->differential_0 = _S305;
    DiffPair_float_0 _S372 = s_fwd_DistKBPolarSpline_cubic_0(&_S367, &_S368, &_S369, &_S370, &_S371);
    if(_S319)
    {
        theta_7 = 0.0f;
    }
    else
    {
        theta_7 = _S322;
    }
    if(_S319)
    {
        _S364 = 0.0f;
    }
    else
    {
        _S364 = _S323;
    }
    if(_S319)
    {
        _S365 = 0.0f;
    }
    else
    {
        _S365 = _S324;
    }
    if(_S319)
    {
        _S366 = 0.0f;
    }
    else
    {
        _S366 = _S325;
    }
    DiffPair_float_0 _S373;
    (&_S373)->primal_0 = theta_7;
    (&_S373)->differential_0 = 0.0f;
    DiffPair_float_0 _S374;
    (&_S374)->primal_0 = _S364;
    (&_S374)->differential_0 = 0.0f;
    DiffPair_float_0 _S375;
    (&_S375)->primal_0 = _S365;
    (&_S375)->differential_0 = 0.0f;
    DiffPair_float_0 _S376;
    (&_S376)->primal_0 = _S366;
    (&_S376)->differential_0 = 0.0f;
    DiffPair_float_0 _S377;
    (&_S377)->primal_0 = _S317;
    (&_S377)->differential_0 = _S305;
    DiffPair_float_0 _S378 = s_fwd_DistKBPolarSpline_cubic_0(&_S373, &_S374, &_S375, &_S376, &_S377);
    if(_S327)
    {
        theta_7 = 0.0f;
    }
    else
    {
        theta_7 = _S330;
    }
    if(_S327)
    {
        _S364 = 0.0f;
    }
    else
    {
        _S364 = _S331;
    }
    if(_S327)
    {
        _S365 = 0.0f;
    }
    else
    {
        _S365 = _S332;
    }
    if(_S327)
    {
        _S366 = 0.0f;
    }
    else
    {
        _S366 = _S333;
    }
    DiffPair_float_0 _S379;
    (&_S379)->primal_0 = theta_7;
    (&_S379)->differential_0 = 0.0f;
    DiffPair_float_0 _S380;
    (&_S380)->primal_0 = _S364;
    (&_S380)->differential_0 = 0.0f;
    DiffPair_float_0 _S381;
    (&_S381)->primal_0 = _S365;
    (&_S381)->differential_0 = 0.0f;
    DiffPair_float_0 _S382;
    (&_S382)->primal_0 = _S366;
    (&_S382)->differential_0 = 0.0f;
    DiffPair_float_0 _S383;
    (&_S383)->primal_0 = _S317;
    (&_S383)->differential_0 = _S305;
    DiffPair_float_0 _S384 = s_fwd_DistKBPolarSpline_cubic_0(&_S379, &_S380, &_S381, &_S382, &_S383);
    if(_S335)
    {
        theta_7 = 0.0f;
    }
    else
    {
        theta_7 = _S338;
    }
    if(_S335)
    {
        _S364 = 0.0f;
    }
    else
    {
        _S364 = _S339;
    }
    if(_S335)
    {
        _S365 = 0.0f;
    }
    else
    {
        _S365 = _S340;
    }
    if(_S335)
    {
        _S366 = 0.0f;
    }
    else
    {
        _S366 = _S341;
    }
    DiffPair_float_0 _S385;
    (&_S385)->primal_0 = theta_7;
    (&_S385)->differential_0 = 0.0f;
    DiffPair_float_0 _S386;
    (&_S386)->primal_0 = _S364;
    (&_S386)->differential_0 = 0.0f;
    DiffPair_float_0 _S387;
    (&_S387)->primal_0 = _S365;
    (&_S387)->differential_0 = 0.0f;
    DiffPair_float_0 _S388;
    (&_S388)->primal_0 = _S366;
    (&_S388)->differential_0 = 0.0f;
    DiffPair_float_0 _S389;
    (&_S389)->primal_0 = _S317;
    (&_S389)->differential_0 = _S305;
    DiffPair_float_0 _S390 = s_fwd_DistKBPolarSpline_cubic_0(&_S385, &_S386, &_S387, &_S388, &_S389);
    DiffPair_float_0 _S391;
    (&_S391)->primal_0 = _S372.primal_0;
    (&_S391)->differential_0 = _S372.differential_0;
    DiffPair_float_0 _S392;
    (&_S392)->primal_0 = _S378.primal_0;
    (&_S392)->differential_0 = _S378.differential_0;
    DiffPair_float_0 _S393;
    (&_S393)->primal_0 = _S384.primal_0;
    (&_S393)->differential_0 = _S384.differential_0;
    DiffPair_float_0 _S394;
    (&_S394)->primal_0 = _S390.primal_0;
    (&_S394)->differential_0 = _S390.differential_0;
    DiffPair_float_0 _S395;
    (&_S395)->primal_0 = _S342;
    (&_S395)->differential_0 = _S297.differential_0;
    DiffPair_float_0 _S396 = s_fwd_DistKBPolarSpline_cubic_0(&_S391, &_S392, &_S393, &_S394, &_S395);
    float2  _S397 = rt_1;
    *&((&_S397)->x) = _S396.primal_0;
    float2  _S398 = make_float2 (0.0f);
    *&((&_S398)->x) = _S396.differential_0;
    if(_S310)
    {
        theta_7 = 0.0f;
    }
    else
    {
        theta_7 = _S344;
    }
    if(_S310)
    {
        _S364 = 0.0f;
    }
    else
    {
        _S364 = _S345;
    }
    if(_S310)
    {
        _S365 = 0.0f;
    }
    else
    {
        _S365 = _S346;
    }
    if(_S310)
    {
        _S366 = 0.0f;
    }
    else
    {
        _S366 = _S347;
    }
    DiffPair_float_0 _S399;
    (&_S399)->primal_0 = theta_7;
    (&_S399)->differential_0 = 0.0f;
    DiffPair_float_0 _S400;
    (&_S400)->primal_0 = _S364;
    (&_S400)->differential_0 = 0.0f;
    DiffPair_float_0 _S401;
    (&_S401)->primal_0 = _S365;
    (&_S401)->differential_0 = 0.0f;
    DiffPair_float_0 _S402;
    (&_S402)->primal_0 = _S366;
    (&_S402)->differential_0 = 0.0f;
    DiffPair_float_0 _S403;
    (&_S403)->primal_0 = _S317;
    (&_S403)->differential_0 = _S305;
    DiffPair_float_0 _S404 = s_fwd_DistKBPolarSpline_cubic_0(&_S399, &_S400, &_S401, &_S402, &_S403);
    if(_S319)
    {
        theta_7 = 0.0f;
    }
    else
    {
        theta_7 = _S349;
    }
    if(_S319)
    {
        _S364 = 0.0f;
    }
    else
    {
        _S364 = _S350;
    }
    if(_S319)
    {
        _S365 = 0.0f;
    }
    else
    {
        _S365 = _S351;
    }
    if(_S319)
    {
        _S366 = 0.0f;
    }
    else
    {
        _S366 = _S352;
    }
    DiffPair_float_0 _S405;
    (&_S405)->primal_0 = theta_7;
    (&_S405)->differential_0 = 0.0f;
    DiffPair_float_0 _S406;
    (&_S406)->primal_0 = _S364;
    (&_S406)->differential_0 = 0.0f;
    DiffPair_float_0 _S407;
    (&_S407)->primal_0 = _S365;
    (&_S407)->differential_0 = 0.0f;
    DiffPair_float_0 _S408;
    (&_S408)->primal_0 = _S366;
    (&_S408)->differential_0 = 0.0f;
    DiffPair_float_0 _S409;
    (&_S409)->primal_0 = _S317;
    (&_S409)->differential_0 = _S305;
    DiffPair_float_0 _S410 = s_fwd_DistKBPolarSpline_cubic_0(&_S405, &_S406, &_S407, &_S408, &_S409);
    if(_S327)
    {
        theta_7 = 0.0f;
    }
    else
    {
        theta_7 = _S354;
    }
    if(_S327)
    {
        _S364 = 0.0f;
    }
    else
    {
        _S364 = _S355;
    }
    if(_S327)
    {
        _S365 = 0.0f;
    }
    else
    {
        _S365 = _S356;
    }
    if(_S327)
    {
        _S366 = 0.0f;
    }
    else
    {
        _S366 = _S357;
    }
    DiffPair_float_0 _S411;
    (&_S411)->primal_0 = theta_7;
    (&_S411)->differential_0 = 0.0f;
    DiffPair_float_0 _S412;
    (&_S412)->primal_0 = _S364;
    (&_S412)->differential_0 = 0.0f;
    DiffPair_float_0 _S413;
    (&_S413)->primal_0 = _S365;
    (&_S413)->differential_0 = 0.0f;
    DiffPair_float_0 _S414;
    (&_S414)->primal_0 = _S366;
    (&_S414)->differential_0 = 0.0f;
    DiffPair_float_0 _S415;
    (&_S415)->primal_0 = _S317;
    (&_S415)->differential_0 = _S305;
    DiffPair_float_0 _S416 = s_fwd_DistKBPolarSpline_cubic_0(&_S411, &_S412, &_S413, &_S414, &_S415);
    if(_S335)
    {
        theta_7 = 0.0f;
    }
    else
    {
        theta_7 = _S359;
    }
    if(_S335)
    {
        _S364 = 0.0f;
    }
    else
    {
        _S364 = _S360;
    }
    if(_S335)
    {
        _S365 = 0.0f;
    }
    else
    {
        _S365 = _S361;
    }
    if(_S335)
    {
        _S366 = 0.0f;
    }
    else
    {
        _S366 = _S362;
    }
    DiffPair_float_0 _S417;
    (&_S417)->primal_0 = theta_7;
    (&_S417)->differential_0 = 0.0f;
    DiffPair_float_0 _S418;
    (&_S418)->primal_0 = _S364;
    (&_S418)->differential_0 = 0.0f;
    DiffPair_float_0 _S419;
    (&_S419)->primal_0 = _S365;
    (&_S419)->differential_0 = 0.0f;
    DiffPair_float_0 _S420;
    (&_S420)->primal_0 = _S366;
    (&_S420)->differential_0 = 0.0f;
    DiffPair_float_0 _S421;
    (&_S421)->primal_0 = _S317;
    (&_S421)->differential_0 = _S305;
    DiffPair_float_0 _S422 = s_fwd_DistKBPolarSpline_cubic_0(&_S417, &_S418, &_S419, &_S420, &_S421);
    DiffPair_float_0 _S423;
    (&_S423)->primal_0 = _S404.primal_0;
    (&_S423)->differential_0 = _S404.differential_0;
    DiffPair_float_0 _S424;
    (&_S424)->primal_0 = _S410.primal_0;
    (&_S424)->differential_0 = _S410.differential_0;
    DiffPair_float_0 _S425;
    (&_S425)->primal_0 = _S416.primal_0;
    (&_S425)->differential_0 = _S416.differential_0;
    DiffPair_float_0 _S426;
    (&_S426)->primal_0 = _S422.primal_0;
    (&_S426)->differential_0 = _S422.differential_0;
    DiffPair_float_0 _S427;
    (&_S427)->primal_0 = _S342;
    (&_S427)->differential_0 = _S297.differential_0;
    DiffPair_float_0 _S428 = s_fwd_DistKBPolarSpline_cubic_0(&_S423, &_S424, &_S425, &_S426, &_S427);
    *&((&_S397)->y) = _S428.primal_0;
    *&((&_S398)->y) = _S428.differential_0;
    float _S429 = _S397.x;
    float _S430 = _S398.x;
    float _S431 = _S397.y;
    float _S432 = _S398.y;
    float2  _S433 = make_float2 (_S429 * _S300 - _S431 * _S298, _S429 * _S298 + _S431 * _S300);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S434 = { kb_1 + _S433 / make_float2 (_S297.primal_0) * _S363, s_diff_kb_0 + (make_float2 (_S430 * _S300 + _S301 * _S429 - (_S432 * _S298 + _S299 * _S431), _S430 * _S298 + _S299 * _S429 + (_S432 * _S300 + _S301 * _S431)) * make_float2 (_S297.primal_0) - _S433 * make_float2 (_S297.differential_0)) / make_float2 (_S297.primal_0 * _S297.primal_0) * _S363 };
    return _S434;
}

inline __device__ bool undistort_point_3(float2  uv_14, FixedArray<float, 58>  * dist_coeffs_11, int maxiter_3, float2  * uv_undist_3)
{
    int i_7 = int(0);
    float2  q_4 = uv_14;
    for(;;)
    {
        if(i_7 < maxiter_3)
        {
        }
        else
        {
            break;
        }
        float2  _S435 = DistKBPolarSpline_distort_0(q_4, dist_coeffs_11);
        float2  r_9 = _S435 - uv_14;
        float2  _S436 = make_float2 (1.0f, 0.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S437;
        (&_S437)->primal_0 = q_4;
        (&_S437)->differential_0 = _S436;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S438 = s_fwd_DistKBPolarSpline_distort_0(&_S437, dist_coeffs_11);
        float2  _S439 = make_float2 (0.0f, 1.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S440;
        (&_S440)->primal_0 = q_4;
        (&_S440)->differential_0 = _S439;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S441 = s_fwd_DistKBPolarSpline_distort_0(&_S440, dist_coeffs_11);
        Matrix<float, 2, 2>  _S442 = transpose_1(makeMatrix<float, 2, 2> (_S438.differential_0, _S441.differential_0));
        float inv_det_2 = 1.0f / (_S442.rows[int(0)].x * _S442.rows[int(1)].y - _S442.rows[int(0)].y * _S442.rows[int(1)].x);
        float _S443 = r_9.x;
        float _S444 = r_9.y;
        float2  q_5 = q_4 - make_float2 ((_S443 * _S442.rows[int(1)].y - _S444 * _S442.rows[int(0)].y) * inv_det_2, (- _S443 * _S442.rows[int(1)].x + _S444 * _S442.rows[int(0)].x) * inv_det_2);
        i_7 = i_7 + int(1);
        q_4 = q_5;
    }
    *uv_undist_3 = q_4;
    float2  _S445 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S446;
    (&_S446)->primal_0 = q_4;
    (&_S446)->differential_0 = _S445;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S447 = s_fwd_DistKBPolarSpline_distort_0(&_S446, dist_coeffs_11);
    float2  _S448 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S449;
    (&_S449)->primal_0 = q_4;
    (&_S449)->differential_0 = _S448;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S450 = s_fwd_DistKBPolarSpline_distort_0(&_S449, dist_coeffs_11);
    Matrix<float, 2, 2>  _S451 = transpose_1(makeMatrix<float, 2, 2> (_S447.differential_0, _S450.differential_0));
    float _S452 = (F32_min((determinant_0(_S451)), ((F32_min((_S451.rows[int(0)].x), (_S451.rows[int(1)].y))))));
    bool _S453;
    if(_S452 > 0.25f)
    {
        _S453 = _S452 < 4.0f;
    }
    else
    {
        _S453 = false;
    }
    if(_S453)
    {
        float2  _S454 = DistKBPolarSpline_distort_0(q_4, dist_coeffs_11);
        _S453 = (dot_0(q_4, _S454)) >= 0.0f;
    }
    else
    {
        _S453 = false;
    }
    if(_S453)
    {
        float2  _S455 = DistKBPolarSpline_distort_0(*uv_undist_3, dist_coeffs_11);
        _S453 = (length_0(_S455 - uv_14)) < 0.00999999977648258f;
    }
    else
    {
        _S453 = false;
    }
    return _S453;
}

inline __device__ bool undistort_point_none(float2  uv_15, int camera_model_1, FixedArray<float, 1>  dist_coeffs_12, float2  * uv_undist_4)
{
    bool _S456;
    for(;;)
    {
        *uv_undist_4 = make_float2 (0.0f);
        if(camera_model_1 == int(3))
        {
            float lon_0 = uv_15.x;
            float lat_0 = uv_15.y;
            float cl_0 = (F32_cos((lat_0)));
            *uv_undist_4 = make_float2 (cl_0 * (F32_sin((lon_0))), (F32_sin((lat_0)))) / make_float2 ((F32_max((cl_0 * (F32_cos((lon_0)))), (9.999999960041972e-13f))));
            _S456 = true;
            break;
        }
        FixedArray<float, 1>  _S457 = dist_coeffs_12;
        float2  uv_u_0;
        bool _S458 = undistort_point_0(uv_15, &_S457, int(8), &uv_u_0);
        if(!_S458)
        {
            _S456 = false;
            break;
        }
        float2  _S459 = uv_u_0;
        float3  raydir_0;
        if(camera_model_1 == int(1))
        {
            float r_10 = length_0(_S459);
            float s_0;
            if(r_10 < 0.00100000004749745f)
            {
                s_0 = 1.0f - r_10 * r_10 / 6.0f;
            }
            else
            {
                s_0 = (F32_sin((r_10))) / r_10;
            }
            raydir_0 = make_float3 ((_S459 * make_float2 (s_0)).x, (_S459 * make_float2 (s_0)).y, (F32_cos((r_10))));
        }
        else
        {
            if(camera_model_1 == int(2))
            {
                float r_11 = length_0(_S459);
                raydir_0 = make_float3 ((_S459 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_11 * r_11)))))))).x, (_S459 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_11 * r_11)))))))).y, 1.0f - 0.5f * r_11 * r_11);
            }
            else
            {
                raydir_0 = make_float3 (_S459.x, _S459.y, 1.0f);
            }
        }
        *uv_undist_4 = float2 {raydir_0.x, raydir_0.y} / make_float2 ((F32_max((raydir_0.z), (9.999999960041972e-13f))));
        _S456 = true;
        break;
    }
    return _S456;
}

inline __device__ bool unproject_point_none(float2  uv_16, int camera_model_2, FixedArray<float, 1>  dist_coeffs_13, float3  * raydir_1)
{
    bool _S460;
    for(;;)
    {
        if(camera_model_2 == int(4))
        {
            *raydir_1 = make_float3 (0.0f, 0.0f, 1.0f);
            _S460 = true;
            break;
        }
        int3  _S461 = make_int3 (int(0));
        float3  _S462 = make_float3 ((float)_S461.x, (float)_S461.y, (float)_S461.z);
        *raydir_1 = _S462;
        if(camera_model_2 == int(3))
        {
            float lon_1 = uv_16.x;
            float lat_1 = uv_16.y;
            float cl_1 = (F32_cos((lat_1)));
            *raydir_1 = make_float3 (cl_1 * (F32_sin((lon_1))), (F32_sin((lat_1))), cl_1 * (F32_cos((lon_1))));
            _S460 = true;
            break;
        }
        FixedArray<float, 1>  _S463 = dist_coeffs_13;
        float2  uv_u_1;
        bool _S464 = undistort_point_0(uv_16, &_S463, int(8), &uv_u_1);
        if(!_S464)
        {
            _S460 = false;
            break;
        }
        float2  _S465 = uv_u_1;
        if(camera_model_2 == int(1))
        {
            float r_12 = length_0(_S465);
            float s_1;
            if(r_12 < 0.00100000004749745f)
            {
                s_1 = 1.0f - r_12 * r_12 / 6.0f;
            }
            else
            {
                s_1 = (F32_sin((r_12))) / r_12;
            }
            *raydir_1 = make_float3 ((_S465 * make_float2 (s_1)).x, (_S465 * make_float2 (s_1)).y, (F32_cos((r_12))));
        }
        else
        {
            if(camera_model_2 == int(2))
            {
                float r_13 = length_0(_S465);
                *raydir_1 = make_float3 ((_S465 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_13 * r_13)))))))).x, (_S465 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_13 * r_13)))))))).y, 1.0f - 0.5f * r_13 * r_13);
            }
            else
            {
                *raydir_1 = make_float3 (_S465.x, _S465.y, 1.0f);
            }
        }
        _S460 = true;
        break;
    }
    return _S460;
}

inline __device__ float3  normalize_0(float3  x_14)
{
    return x_14 / make_float3 (length_1(x_14));
}

inline __device__ float4  normalize_1(float4  x_15)
{
    return x_15 / make_float4 (length_2(x_15));
}

inline __device__ bool generate_ray_none(float2  uv_17, int camera_model_3, FixedArray<float, 1>  dist_coeffs_14, float3  * raydir_2)
{
    bool _S466;
    for(;;)
    {
        if(camera_model_3 == int(4))
        {
            *raydir_2 = make_float3 (0.0f, 0.0f, 1.0f);
            _S466 = true;
            break;
        }
        if(camera_model_3 == int(3))
        {
            float _S467 = uv_17.x;
            if((F32_abs((_S467))) > 3.14159274101257324f)
            {
                _S466 = true;
            }
            else
            {
                _S466 = (F32_abs((uv_17.y))) > 1.57079637050628662f;
            }
            if(_S466)
            {
                int3  _S468 = make_int3 (int(0));
                float3  _S469 = make_float3 ((float)_S468.x, (float)_S468.y, (float)_S468.z);
                *raydir_2 = _S469;
                _S466 = false;
                break;
            }
            float lat_2 = uv_17.y;
            float cl_2 = (F32_cos((lat_2)));
            *raydir_2 = make_float3 (cl_2 * (F32_sin((_S467))), (F32_sin((lat_2))), cl_2 * (F32_cos((_S467))));
            _S466 = true;
            break;
        }
        FixedArray<float, 1>  _S470 = dist_coeffs_14;
        float2  uv_u_2;
        bool _S471 = undistort_point_0(uv_17, &_S470, int(8), &uv_u_2);
        if(!_S471)
        {
            int3  _S472 = make_int3 (int(0));
            float3  _S473 = make_float3 ((float)_S472.x, (float)_S472.y, (float)_S472.z);
            *raydir_2 = _S473;
            _S466 = false;
            break;
        }
        float2  _S474 = uv_u_2;
        if(camera_model_3 == int(1))
        {
            float r_14 = length_0(_S474);
            if(r_14 >= 3.14159274101257324f)
            {
                int3  _S475 = make_int3 (int(0));
                float3  _S476 = make_float3 ((float)_S475.x, (float)_S475.y, (float)_S475.z);
                *raydir_2 = _S476;
                _S466 = false;
                break;
            }
            float s_2;
            if(r_14 < 0.00100000004749745f)
            {
                s_2 = 1.0f - r_14 * r_14 / 6.0f;
            }
            else
            {
                s_2 = (F32_sin((r_14))) / r_14;
            }
            *raydir_2 = make_float3 ((_S474 * make_float2 (s_2)).x, (_S474 * make_float2 (s_2)).y, (F32_cos((r_14))));
        }
        else
        {
            if(camera_model_3 == int(2))
            {
                float r_15 = length_0(_S474);
                if(r_15 >= 2.0f)
                {
                    int3  _S477 = make_int3 (int(0));
                    float3  _S478 = make_float3 ((float)_S477.x, (float)_S477.y, (float)_S477.z);
                    *raydir_2 = _S478;
                    _S466 = false;
                    break;
                }
                *raydir_2 = make_float3 ((_S474 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_15 * r_15)))))))).x, (_S474 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_15 * r_15)))))))).y, 1.0f - 0.5f * r_15 * r_15);
            }
            else
            {
                *raydir_2 = make_float3 (_S474.x, _S474.y, 1.0f);
            }
        }
        *raydir_2 = normalize_0(*raydir_2);
        _S466 = true;
        break;
    }
    return _S466;
}

inline __device__ void _d_cross_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * a_1, DiffPair_vectorx3Cfloatx2C3x3E_0 * b_1, float3  dOut_4)
{
    float _S479 = dOut_4.y;
    float _S480 = dOut_4.z;
    float _S481 = dOut_4.x;
    float _S482 = (*a_1).primal_0.z * _S479 + - (*a_1).primal_0.y * _S480;
    float _S483 = - (*a_1).primal_0.z * _S481 + (*a_1).primal_0.x * _S480;
    float _S484 = (*a_1).primal_0.y * _S481 + - (*a_1).primal_0.x * _S479;
    float3  _S485 = make_float3 (- (*b_1).primal_0.z * _S479 + (*b_1).primal_0.y * _S480, (*b_1).primal_0.z * _S481 + - (*b_1).primal_0.x * _S480, - (*b_1).primal_0.y * _S481 + (*b_1).primal_0.x * _S479);
    a_1->primal_0 = (*a_1).primal_0;
    a_1->differential_0 = _S485;
    float3  _S486 = make_float3 (_S482, _S483, _S484);
    b_1->primal_0 = (*b_1).primal_0;
    b_1->differential_0 = _S486;
    return;
}

inline __device__ float3  cross_0(float3  left_4, float3  right_4)
{
    float _S487 = left_4.y;
    float _S488 = right_4.z;
    float _S489 = left_4.z;
    float _S490 = right_4.y;
    float _S491 = right_4.x;
    float _S492 = left_4.x;
    return make_float3 (_S487 * _S488 - _S489 * _S490, _S489 * _S491 - _S492 * _S488, _S492 * _S490 - _S487 * _S491);
}

inline __device__ void _d_rsqrt_0(DiffPair_float_0 * dpx_7, float dOut_5)
{
    float _S493 = -0.5f / ((*dpx_7).primal_0 * (F32_sqrt(((*dpx_7).primal_0)))) * dOut_5;
    dpx_7->primal_0 = (*dpx_7).primal_0;
    dpx_7->differential_0 = _S493;
    return;
}

inline __device__ bool pixel_rect_quad_0(int camera_model_4, float4  intrins_8, FixedArray<float, 1>  * dist_coeffs_15, float2  lo_0, float2  hi_0, float3  * q0_0, float3  * q1_0, float3  * q2_0, float3  * q3_0)
{
    bool ok_0;
    float s_3;
    float2  _S494;
    float2  _S495;
    float3  * _S496;
    bool _S497;
    float3  _S498 = make_float3 (0.0f);
    *q0_0 = _S498;
    *q1_0 = _S498;
    *q2_0 = *q0_0;
    *q3_0 = *q0_0;
    float2  _S499 = make_float2 (hi_0.x, lo_0.y);
    float2  _S500 = make_float2 (lo_0.x, hi_0.y);
    FixedArray<float3 , 4>  r_16;
    FixedArray<float3 , 4>  n_0;
    for(;;)
    {
        float2  _S501 = float2 {intrins_8.z, intrins_8.w};
        _S494 = _S501;
        float2  _S502 = lo_0 - _S501;
        float2  _S503 = float2 {intrins_8.x, intrins_8.y};
        _S495 = _S503;
        float2  _S504 = _S502 / _S503;
        _S496 = &r_16[int(0)];
        for(;;)
        {
            bool _S505 = camera_model_4 == int(4);
            _S497 = _S505;
            if(_S505)
            {
                r_16[int(0)] = make_float3 (0.0f, 0.0f, 1.0f);
                ok_0 = true;
                break;
            }
            if(camera_model_4 == int(3))
            {
                float _S506 = _S504.x;
                if((F32_abs((_S506))) > 3.14159274101257324f)
                {
                    ok_0 = true;
                }
                else
                {
                    ok_0 = (F32_abs((_S504.y))) > 1.57079637050628662f;
                }
                if(ok_0)
                {
                    int3  _S507 = make_int3 (int(0));
                    float3  _S508 = make_float3 ((float)_S507.x, (float)_S507.y, (float)_S507.z);
                    r_16[int(0)] = _S508;
                    ok_0 = false;
                    break;
                }
                float lat_3 = _S504.y;
                float cl_3 = (F32_cos((lat_3)));
                r_16[int(0)] = make_float3 (cl_3 * (F32_sin((_S506))), (F32_sin((lat_3))), cl_3 * (F32_cos((_S506))));
                ok_0 = true;
                break;
            }
            float2  uv_u_3;
            bool _S509 = undistort_point_0(_S504, dist_coeffs_15, int(8), &uv_u_3);
            if(!_S509)
            {
                int3  _S510 = make_int3 (int(0));
                float3  _S511 = make_float3 ((float)_S510.x, (float)_S510.y, (float)_S510.z);
                r_16[int(0)] = _S511;
                ok_0 = false;
                break;
            }
            float2  _S512 = uv_u_3;
            if(camera_model_4 == int(1))
            {
                float r_17 = length_0(_S512);
                if(r_17 >= 3.14159274101257324f)
                {
                    int3  _S513 = make_int3 (int(0));
                    float3  _S514 = make_float3 ((float)_S513.x, (float)_S513.y, (float)_S513.z);
                    r_16[int(0)] = _S514;
                    ok_0 = false;
                    break;
                }
                if(r_17 < 0.00100000004749745f)
                {
                    s_3 = 1.0f - r_17 * r_17 / 6.0f;
                }
                else
                {
                    s_3 = (F32_sin((r_17))) / r_17;
                }
                r_16[int(0)] = make_float3 ((_S512 * make_float2 (s_3)).x, (_S512 * make_float2 (s_3)).y, (F32_cos((r_17))));
            }
            else
            {
                if(camera_model_4 == int(2))
                {
                    float r_18 = length_0(_S512);
                    if(r_18 >= 2.0f)
                    {
                        int3  _S515 = make_int3 (int(0));
                        float3  _S516 = make_float3 ((float)_S515.x, (float)_S515.y, (float)_S515.z);
                        r_16[int(0)] = _S516;
                        ok_0 = false;
                        break;
                    }
                    r_16[int(0)] = make_float3 ((_S512 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_18 * r_18)))))))).x, (_S512 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_18 * r_18)))))))).y, 1.0f - 0.5f * r_18 * r_18);
                }
                else
                {
                    r_16[int(0)] = make_float3 (_S512.x, _S512.y, 1.0f);
                }
            }
            r_16[int(0)] = normalize_0(r_16[int(0)]);
            ok_0 = true;
            break;
        }
        if(ok_0)
        {
            float2  _S517 = (_S499 - _S501) / _S503;
            for(;;)
            {
                if(_S497)
                {
                    r_16[int(1)] = make_float3 (0.0f, 0.0f, 1.0f);
                    ok_0 = true;
                    break;
                }
                if(camera_model_4 == int(3))
                {
                    float _S518 = _S517.x;
                    if((F32_abs((_S518))) > 3.14159274101257324f)
                    {
                        ok_0 = true;
                    }
                    else
                    {
                        ok_0 = (F32_abs((_S517.y))) > 1.57079637050628662f;
                    }
                    if(ok_0)
                    {
                        int3  _S519 = make_int3 (int(0));
                        float3  _S520 = make_float3 ((float)_S519.x, (float)_S519.y, (float)_S519.z);
                        r_16[int(1)] = _S520;
                        ok_0 = false;
                        break;
                    }
                    float lat_4 = _S517.y;
                    float cl_4 = (F32_cos((lat_4)));
                    r_16[int(1)] = make_float3 (cl_4 * (F32_sin((_S518))), (F32_sin((lat_4))), cl_4 * (F32_cos((_S518))));
                    ok_0 = true;
                    break;
                }
                float2  uv_u_4;
                bool _S521 = undistort_point_0(_S517, dist_coeffs_15, int(8), &uv_u_4);
                if(!_S521)
                {
                    int3  _S522 = make_int3 (int(0));
                    float3  _S523 = make_float3 ((float)_S522.x, (float)_S522.y, (float)_S522.z);
                    r_16[int(1)] = _S523;
                    ok_0 = false;
                    break;
                }
                float2  _S524 = uv_u_4;
                if(camera_model_4 == int(1))
                {
                    float r_19 = length_0(_S524);
                    if(r_19 >= 3.14159274101257324f)
                    {
                        int3  _S525 = make_int3 (int(0));
                        float3  _S526 = make_float3 ((float)_S525.x, (float)_S525.y, (float)_S525.z);
                        r_16[int(1)] = _S526;
                        ok_0 = false;
                        break;
                    }
                    if(r_19 < 0.00100000004749745f)
                    {
                        s_3 = 1.0f - r_19 * r_19 / 6.0f;
                    }
                    else
                    {
                        s_3 = (F32_sin((r_19))) / r_19;
                    }
                    r_16[int(1)] = make_float3 ((_S524 * make_float2 (s_3)).x, (_S524 * make_float2 (s_3)).y, (F32_cos((r_19))));
                }
                else
                {
                    if(camera_model_4 == int(2))
                    {
                        float r_20 = length_0(_S524);
                        if(r_20 >= 2.0f)
                        {
                            int3  _S527 = make_int3 (int(0));
                            float3  _S528 = make_float3 ((float)_S527.x, (float)_S527.y, (float)_S527.z);
                            r_16[int(1)] = _S528;
                            ok_0 = false;
                            break;
                        }
                        r_16[int(1)] = make_float3 ((_S524 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_20 * r_20)))))))).x, (_S524 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_20 * r_20)))))))).y, 1.0f - 0.5f * r_20 * r_20);
                    }
                    else
                    {
                        r_16[int(1)] = make_float3 (_S524.x, _S524.y, 1.0f);
                    }
                }
                r_16[int(1)] = normalize_0(r_16[int(1)]);
                ok_0 = true;
                break;
            }
        }
        else
        {
            ok_0 = false;
        }
        if(ok_0)
        {
            float2  _S529 = (hi_0 - _S501) / _S503;
            for(;;)
            {
                if(_S497)
                {
                    r_16[int(2)] = make_float3 (0.0f, 0.0f, 1.0f);
                    ok_0 = true;
                    break;
                }
                if(camera_model_4 == int(3))
                {
                    float _S530 = _S529.x;
                    if((F32_abs((_S530))) > 3.14159274101257324f)
                    {
                        ok_0 = true;
                    }
                    else
                    {
                        ok_0 = (F32_abs((_S529.y))) > 1.57079637050628662f;
                    }
                    if(ok_0)
                    {
                        int3  _S531 = make_int3 (int(0));
                        float3  _S532 = make_float3 ((float)_S531.x, (float)_S531.y, (float)_S531.z);
                        r_16[int(2)] = _S532;
                        ok_0 = false;
                        break;
                    }
                    float lat_5 = _S529.y;
                    float cl_5 = (F32_cos((lat_5)));
                    r_16[int(2)] = make_float3 (cl_5 * (F32_sin((_S530))), (F32_sin((lat_5))), cl_5 * (F32_cos((_S530))));
                    ok_0 = true;
                    break;
                }
                float2  uv_u_5;
                bool _S533 = undistort_point_0(_S529, dist_coeffs_15, int(8), &uv_u_5);
                if(!_S533)
                {
                    int3  _S534 = make_int3 (int(0));
                    float3  _S535 = make_float3 ((float)_S534.x, (float)_S534.y, (float)_S534.z);
                    r_16[int(2)] = _S535;
                    ok_0 = false;
                    break;
                }
                float2  _S536 = uv_u_5;
                if(camera_model_4 == int(1))
                {
                    float r_21 = length_0(_S536);
                    if(r_21 >= 3.14159274101257324f)
                    {
                        int3  _S537 = make_int3 (int(0));
                        float3  _S538 = make_float3 ((float)_S537.x, (float)_S537.y, (float)_S537.z);
                        r_16[int(2)] = _S538;
                        ok_0 = false;
                        break;
                    }
                    if(r_21 < 0.00100000004749745f)
                    {
                        s_3 = 1.0f - r_21 * r_21 / 6.0f;
                    }
                    else
                    {
                        s_3 = (F32_sin((r_21))) / r_21;
                    }
                    r_16[int(2)] = make_float3 ((_S536 * make_float2 (s_3)).x, (_S536 * make_float2 (s_3)).y, (F32_cos((r_21))));
                }
                else
                {
                    if(camera_model_4 == int(2))
                    {
                        float r_22 = length_0(_S536);
                        if(r_22 >= 2.0f)
                        {
                            int3  _S539 = make_int3 (int(0));
                            float3  _S540 = make_float3 ((float)_S539.x, (float)_S539.y, (float)_S539.z);
                            r_16[int(2)] = _S540;
                            ok_0 = false;
                            break;
                        }
                        r_16[int(2)] = make_float3 ((_S536 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_22 * r_22)))))))).x, (_S536 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_22 * r_22)))))))).y, 1.0f - 0.5f * r_22 * r_22);
                    }
                    else
                    {
                        r_16[int(2)] = make_float3 (_S536.x, _S536.y, 1.0f);
                    }
                }
                r_16[int(2)] = normalize_0(r_16[int(2)]);
                ok_0 = true;
                break;
            }
        }
        else
        {
            ok_0 = false;
        }
        if(ok_0)
        {
            float2  _S541 = (_S500 - _S501) / _S503;
            for(;;)
            {
                if(_S497)
                {
                    r_16[int(3)] = make_float3 (0.0f, 0.0f, 1.0f);
                    ok_0 = true;
                    break;
                }
                if(camera_model_4 == int(3))
                {
                    float _S542 = _S541.x;
                    if((F32_abs((_S542))) > 3.14159274101257324f)
                    {
                        ok_0 = true;
                    }
                    else
                    {
                        ok_0 = (F32_abs((_S541.y))) > 1.57079637050628662f;
                    }
                    if(ok_0)
                    {
                        int3  _S543 = make_int3 (int(0));
                        float3  _S544 = make_float3 ((float)_S543.x, (float)_S543.y, (float)_S543.z);
                        r_16[int(3)] = _S544;
                        ok_0 = false;
                        break;
                    }
                    float lat_6 = _S541.y;
                    float cl_6 = (F32_cos((lat_6)));
                    r_16[int(3)] = make_float3 (cl_6 * (F32_sin((_S542))), (F32_sin((lat_6))), cl_6 * (F32_cos((_S542))));
                    ok_0 = true;
                    break;
                }
                float2  uv_u_6;
                bool _S545 = undistort_point_0(_S541, dist_coeffs_15, int(8), &uv_u_6);
                if(!_S545)
                {
                    int3  _S546 = make_int3 (int(0));
                    float3  _S547 = make_float3 ((float)_S546.x, (float)_S546.y, (float)_S546.z);
                    r_16[int(3)] = _S547;
                    ok_0 = false;
                    break;
                }
                float2  _S548 = uv_u_6;
                if(camera_model_4 == int(1))
                {
                    float r_23 = length_0(_S548);
                    if(r_23 >= 3.14159274101257324f)
                    {
                        int3  _S549 = make_int3 (int(0));
                        float3  _S550 = make_float3 ((float)_S549.x, (float)_S549.y, (float)_S549.z);
                        r_16[int(3)] = _S550;
                        ok_0 = false;
                        break;
                    }
                    if(r_23 < 0.00100000004749745f)
                    {
                        s_3 = 1.0f - r_23 * r_23 / 6.0f;
                    }
                    else
                    {
                        s_3 = (F32_sin((r_23))) / r_23;
                    }
                    r_16[int(3)] = make_float3 ((_S548 * make_float2 (s_3)).x, (_S548 * make_float2 (s_3)).y, (F32_cos((r_23))));
                }
                else
                {
                    if(camera_model_4 == int(2))
                    {
                        float r_24 = length_0(_S548);
                        if(r_24 >= 2.0f)
                        {
                            int3  _S551 = make_int3 (int(0));
                            float3  _S552 = make_float3 ((float)_S551.x, (float)_S551.y, (float)_S551.z);
                            r_16[int(3)] = _S552;
                            ok_0 = false;
                            break;
                        }
                        r_16[int(3)] = make_float3 ((_S548 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_24 * r_24)))))))).x, (_S548 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_24 * r_24)))))))).y, 1.0f - 0.5f * r_24 * r_24);
                    }
                    else
                    {
                        r_16[int(3)] = make_float3 (_S548.x, _S548.y, 1.0f);
                    }
                }
                r_16[int(3)] = normalize_0(r_16[int(3)]);
                ok_0 = true;
                break;
            }
        }
        else
        {
            ok_0 = false;
        }
        break;
    }
    if(ok_0)
    {
        ok_0 = (dot_1(*_S496, r_16[int(2)])) > 0.5f;
    }
    else
    {
        ok_0 = false;
    }
    if(ok_0)
    {
        ok_0 = (dot_1(r_16[int(1)], r_16[int(3)])) > 0.5f;
    }
    else
    {
        ok_0 = false;
    }
    float3  mid_0;
    if(ok_0)
    {
        float2  _S553 = (make_float2 (0.5f) * (lo_0 + _S499) - _S494) / _S495;
        for(;;)
        {
            if(_S497)
            {
                float3  _S554 = make_float3 (0.0f, 0.0f, 1.0f);
                ok_0 = true;
                mid_0 = _S554;
                break;
            }
            if(camera_model_4 == int(3))
            {
                float _S555 = _S553.x;
                if((F32_abs((_S555))) > 3.14159274101257324f)
                {
                    ok_0 = true;
                }
                else
                {
                    ok_0 = (F32_abs((_S553.y))) > 1.57079637050628662f;
                }
                if(ok_0)
                {
                    int3  _S556 = make_int3 (int(0));
                    float3  _S557 = make_float3 ((float)_S556.x, (float)_S556.y, (float)_S556.z);
                    ok_0 = false;
                    mid_0 = _S557;
                    break;
                }
                float lat_7 = _S553.y;
                float cl_7 = (F32_cos((lat_7)));
                float3  _S558 = make_float3 (cl_7 * (F32_sin((_S555))), (F32_sin((lat_7))), cl_7 * (F32_cos((_S555))));
                ok_0 = true;
                mid_0 = _S558;
                break;
            }
            float2  uv_u_7;
            bool _S559 = undistort_point_0(_S553, dist_coeffs_15, int(8), &uv_u_7);
            if(!_S559)
            {
                int3  _S560 = make_int3 (int(0));
                float3  _S561 = make_float3 ((float)_S560.x, (float)_S560.y, (float)_S560.z);
                ok_0 = false;
                mid_0 = _S561;
                break;
            }
            float2  _S562 = uv_u_7;
            if(camera_model_4 == int(1))
            {
                float r_25 = length_0(_S562);
                if(r_25 >= 3.14159274101257324f)
                {
                    int3  _S563 = make_int3 (int(0));
                    float3  _S564 = make_float3 ((float)_S563.x, (float)_S563.y, (float)_S563.z);
                    ok_0 = false;
                    mid_0 = _S564;
                    break;
                }
                if(r_25 < 0.00100000004749745f)
                {
                    s_3 = 1.0f - r_25 * r_25 / 6.0f;
                }
                else
                {
                    s_3 = (F32_sin((r_25))) / r_25;
                }
                mid_0 = make_float3 ((_S562 * make_float2 (s_3)).x, (_S562 * make_float2 (s_3)).y, (F32_cos((r_25))));
            }
            else
            {
                if(camera_model_4 == int(2))
                {
                    float r_26 = length_0(_S562);
                    if(r_26 >= 2.0f)
                    {
                        int3  _S565 = make_int3 (int(0));
                        float3  _S566 = make_float3 ((float)_S565.x, (float)_S565.y, (float)_S565.z);
                        ok_0 = false;
                        mid_0 = _S566;
                        break;
                    }
                    mid_0 = make_float3 ((_S562 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_26 * r_26)))))))).x, (_S562 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_26 * r_26)))))))).y, 1.0f - 0.5f * r_26 * r_26);
                }
                else
                {
                    mid_0 = make_float3 (_S562.x, _S562.y, 1.0f);
                }
            }
            float3  _S567 = normalize_0(mid_0);
            ok_0 = true;
            mid_0 = _S567;
            break;
        }
    }
    else
    {
        ok_0 = false;
    }
    float3  along_0 = r_16[int(1)] - *_S496;
    float3  _S568 = cross_0(*_S496, along_0);
    n_0[int(0)] = _S568;
    float3  chord_0 = normalize_0(*_S496 + r_16[int(1)]);
    if((dot_1(_S568, mid_0)) < 0.0f)
    {
        n_0[int(0)] = cross_0(mid_0 + (mid_0 - chord_0), along_0);
    }
    if(ok_0)
    {
        float2  _S569 = (make_float2 (0.5f) * (_S499 + hi_0) - _S494) / _S495;
        for(;;)
        {
            if(_S497)
            {
                float3  _S570 = make_float3 (0.0f, 0.0f, 1.0f);
                ok_0 = true;
                mid_0 = _S570;
                break;
            }
            if(camera_model_4 == int(3))
            {
                float _S571 = _S569.x;
                if((F32_abs((_S571))) > 3.14159274101257324f)
                {
                    ok_0 = true;
                }
                else
                {
                    ok_0 = (F32_abs((_S569.y))) > 1.57079637050628662f;
                }
                if(ok_0)
                {
                    int3  _S572 = make_int3 (int(0));
                    float3  _S573 = make_float3 ((float)_S572.x, (float)_S572.y, (float)_S572.z);
                    ok_0 = false;
                    mid_0 = _S573;
                    break;
                }
                float lat_8 = _S569.y;
                float cl_8 = (F32_cos((lat_8)));
                float3  _S574 = make_float3 (cl_8 * (F32_sin((_S571))), (F32_sin((lat_8))), cl_8 * (F32_cos((_S571))));
                ok_0 = true;
                mid_0 = _S574;
                break;
            }
            float2  uv_u_8;
            bool _S575 = undistort_point_0(_S569, dist_coeffs_15, int(8), &uv_u_8);
            if(!_S575)
            {
                int3  _S576 = make_int3 (int(0));
                float3  _S577 = make_float3 ((float)_S576.x, (float)_S576.y, (float)_S576.z);
                ok_0 = false;
                mid_0 = _S577;
                break;
            }
            float2  _S578 = uv_u_8;
            if(camera_model_4 == int(1))
            {
                float r_27 = length_0(_S578);
                if(r_27 >= 3.14159274101257324f)
                {
                    int3  _S579 = make_int3 (int(0));
                    float3  _S580 = make_float3 ((float)_S579.x, (float)_S579.y, (float)_S579.z);
                    ok_0 = false;
                    mid_0 = _S580;
                    break;
                }
                if(r_27 < 0.00100000004749745f)
                {
                    s_3 = 1.0f - r_27 * r_27 / 6.0f;
                }
                else
                {
                    s_3 = (F32_sin((r_27))) / r_27;
                }
                mid_0 = make_float3 ((_S578 * make_float2 (s_3)).x, (_S578 * make_float2 (s_3)).y, (F32_cos((r_27))));
            }
            else
            {
                if(camera_model_4 == int(2))
                {
                    float r_28 = length_0(_S578);
                    if(r_28 >= 2.0f)
                    {
                        int3  _S581 = make_int3 (int(0));
                        float3  _S582 = make_float3 ((float)_S581.x, (float)_S581.y, (float)_S581.z);
                        ok_0 = false;
                        mid_0 = _S582;
                        break;
                    }
                    mid_0 = make_float3 ((_S578 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_28 * r_28)))))))).x, (_S578 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_28 * r_28)))))))).y, 1.0f - 0.5f * r_28 * r_28);
                }
                else
                {
                    mid_0 = make_float3 (_S578.x, _S578.y, 1.0f);
                }
            }
            float3  _S583 = normalize_0(mid_0);
            ok_0 = true;
            mid_0 = _S583;
            break;
        }
    }
    else
    {
        ok_0 = false;
    }
    float3  along_1 = r_16[int(2)] - r_16[int(1)];
    float3  _S584 = cross_0(r_16[int(1)], along_1);
    n_0[int(1)] = _S584;
    float3  chord_1 = normalize_0(r_16[int(1)] + r_16[int(2)]);
    if((dot_1(_S584, mid_0)) < 0.0f)
    {
        n_0[int(1)] = cross_0(mid_0 + (mid_0 - chord_1), along_1);
    }
    if(ok_0)
    {
        float2  _S585 = (make_float2 (0.5f) * (hi_0 + _S500) - _S494) / _S495;
        for(;;)
        {
            if(_S497)
            {
                float3  _S586 = make_float3 (0.0f, 0.0f, 1.0f);
                ok_0 = true;
                mid_0 = _S586;
                break;
            }
            if(camera_model_4 == int(3))
            {
                float _S587 = _S585.x;
                if((F32_abs((_S587))) > 3.14159274101257324f)
                {
                    ok_0 = true;
                }
                else
                {
                    ok_0 = (F32_abs((_S585.y))) > 1.57079637050628662f;
                }
                if(ok_0)
                {
                    int3  _S588 = make_int3 (int(0));
                    float3  _S589 = make_float3 ((float)_S588.x, (float)_S588.y, (float)_S588.z);
                    ok_0 = false;
                    mid_0 = _S589;
                    break;
                }
                float lat_9 = _S585.y;
                float cl_9 = (F32_cos((lat_9)));
                float3  _S590 = make_float3 (cl_9 * (F32_sin((_S587))), (F32_sin((lat_9))), cl_9 * (F32_cos((_S587))));
                ok_0 = true;
                mid_0 = _S590;
                break;
            }
            float2  uv_u_9;
            bool _S591 = undistort_point_0(_S585, dist_coeffs_15, int(8), &uv_u_9);
            if(!_S591)
            {
                int3  _S592 = make_int3 (int(0));
                float3  _S593 = make_float3 ((float)_S592.x, (float)_S592.y, (float)_S592.z);
                ok_0 = false;
                mid_0 = _S593;
                break;
            }
            float2  _S594 = uv_u_9;
            if(camera_model_4 == int(1))
            {
                float r_29 = length_0(_S594);
                if(r_29 >= 3.14159274101257324f)
                {
                    int3  _S595 = make_int3 (int(0));
                    float3  _S596 = make_float3 ((float)_S595.x, (float)_S595.y, (float)_S595.z);
                    ok_0 = false;
                    mid_0 = _S596;
                    break;
                }
                if(r_29 < 0.00100000004749745f)
                {
                    s_3 = 1.0f - r_29 * r_29 / 6.0f;
                }
                else
                {
                    s_3 = (F32_sin((r_29))) / r_29;
                }
                mid_0 = make_float3 ((_S594 * make_float2 (s_3)).x, (_S594 * make_float2 (s_3)).y, (F32_cos((r_29))));
            }
            else
            {
                if(camera_model_4 == int(2))
                {
                    float r_30 = length_0(_S594);
                    if(r_30 >= 2.0f)
                    {
                        int3  _S597 = make_int3 (int(0));
                        float3  _S598 = make_float3 ((float)_S597.x, (float)_S597.y, (float)_S597.z);
                        ok_0 = false;
                        mid_0 = _S598;
                        break;
                    }
                    mid_0 = make_float3 ((_S594 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_30 * r_30)))))))).x, (_S594 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_30 * r_30)))))))).y, 1.0f - 0.5f * r_30 * r_30);
                }
                else
                {
                    mid_0 = make_float3 (_S594.x, _S594.y, 1.0f);
                }
            }
            float3  _S599 = normalize_0(mid_0);
            ok_0 = true;
            mid_0 = _S599;
            break;
        }
    }
    else
    {
        ok_0 = false;
    }
    float3  along_2 = r_16[int(3)] - r_16[int(2)];
    float3  _S600 = cross_0(r_16[int(2)], along_2);
    n_0[int(2)] = _S600;
    float3  chord_2 = normalize_0(r_16[int(2)] + r_16[int(3)]);
    if((dot_1(_S600, mid_0)) < 0.0f)
    {
        n_0[int(2)] = cross_0(mid_0 + (mid_0 - chord_2), along_2);
    }
    if(ok_0)
    {
        float2  _S601 = (make_float2 (0.5f) * (_S500 + lo_0) - _S494) / _S495;
        for(;;)
        {
            if(_S497)
            {
                float3  _S602 = make_float3 (0.0f, 0.0f, 1.0f);
                ok_0 = true;
                mid_0 = _S602;
                break;
            }
            if(camera_model_4 == int(3))
            {
                float _S603 = _S601.x;
                if((F32_abs((_S603))) > 3.14159274101257324f)
                {
                    ok_0 = true;
                }
                else
                {
                    ok_0 = (F32_abs((_S601.y))) > 1.57079637050628662f;
                }
                if(ok_0)
                {
                    int3  _S604 = make_int3 (int(0));
                    float3  _S605 = make_float3 ((float)_S604.x, (float)_S604.y, (float)_S604.z);
                    ok_0 = false;
                    mid_0 = _S605;
                    break;
                }
                float lat_10 = _S601.y;
                float cl_10 = (F32_cos((lat_10)));
                float3  _S606 = make_float3 (cl_10 * (F32_sin((_S603))), (F32_sin((lat_10))), cl_10 * (F32_cos((_S603))));
                ok_0 = true;
                mid_0 = _S606;
                break;
            }
            float2  uv_u_10;
            bool _S607 = undistort_point_0(_S601, dist_coeffs_15, int(8), &uv_u_10);
            if(!_S607)
            {
                int3  _S608 = make_int3 (int(0));
                float3  _S609 = make_float3 ((float)_S608.x, (float)_S608.y, (float)_S608.z);
                ok_0 = false;
                mid_0 = _S609;
                break;
            }
            float2  _S610 = uv_u_10;
            if(camera_model_4 == int(1))
            {
                float r_31 = length_0(_S610);
                if(r_31 >= 3.14159274101257324f)
                {
                    int3  _S611 = make_int3 (int(0));
                    float3  _S612 = make_float3 ((float)_S611.x, (float)_S611.y, (float)_S611.z);
                    ok_0 = false;
                    mid_0 = _S612;
                    break;
                }
                if(r_31 < 0.00100000004749745f)
                {
                    s_3 = 1.0f - r_31 * r_31 / 6.0f;
                }
                else
                {
                    s_3 = (F32_sin((r_31))) / r_31;
                }
                mid_0 = make_float3 ((_S610 * make_float2 (s_3)).x, (_S610 * make_float2 (s_3)).y, (F32_cos((r_31))));
            }
            else
            {
                if(camera_model_4 == int(2))
                {
                    float r_32 = length_0(_S610);
                    if(r_32 >= 2.0f)
                    {
                        int3  _S613 = make_int3 (int(0));
                        float3  _S614 = make_float3 ((float)_S613.x, (float)_S613.y, (float)_S613.z);
                        ok_0 = false;
                        mid_0 = _S614;
                        break;
                    }
                    mid_0 = make_float3 ((_S610 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_32 * r_32)))))))).x, (_S610 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_32 * r_32)))))))).y, 1.0f - 0.5f * r_32 * r_32);
                }
                else
                {
                    mid_0 = make_float3 (_S610.x, _S610.y, 1.0f);
                }
            }
            float3  _S615 = normalize_0(mid_0);
            ok_0 = true;
            mid_0 = _S615;
            break;
        }
    }
    else
    {
        ok_0 = false;
    }
    float3  along_3 = *_S496 - r_16[int(3)];
    float3  _S616 = cross_0(r_16[int(3)], along_3);
    n_0[int(3)] = _S616;
    float3  chord_3 = normalize_0(r_16[int(3)] + *_S496);
    if((dot_1(_S616, mid_0)) < 0.0f)
    {
        n_0[int(3)] = cross_0(mid_0 + (mid_0 - chord_3), along_3);
    }
    if(!ok_0)
    {
        return false;
    }
    FixedArray<float3 , 4>  q_6;
    float3  x_16 = cross_0(n_0[int(3)], n_0[int(0)]);
    float xx_0 = dot_1(x_16, x_16);
    if(xx_0 > 9.99999968265522539e-21f)
    {
        float _S617 = (F32_rsqrt((xx_0)));
        if((dot_1(x_16, *_S496)) < 0.0f)
        {
            s_3 = -1.0f;
        }
        else
        {
            s_3 = 1.0f;
        }
        mid_0 = x_16 * make_float3 (_S617 * s_3);
    }
    else
    {
        mid_0 = *_S496;
    }
    q_6[int(0)] = mid_0;
    float3  x_17 = cross_0(n_0[int(0)], n_0[int(1)]);
    float xx_1 = dot_1(x_17, x_17);
    if(xx_1 > 9.99999968265522539e-21f)
    {
        float _S618 = (F32_rsqrt((xx_1)));
        if((dot_1(x_17, r_16[int(1)])) < 0.0f)
        {
            s_3 = -1.0f;
        }
        else
        {
            s_3 = 1.0f;
        }
        mid_0 = x_17 * make_float3 (_S618 * s_3);
    }
    else
    {
        mid_0 = r_16[int(1)];
    }
    q_6[int(1)] = mid_0;
    float3  x_18 = cross_0(n_0[int(1)], n_0[int(2)]);
    float xx_2 = dot_1(x_18, x_18);
    if(xx_2 > 9.99999968265522539e-21f)
    {
        float _S619 = (F32_rsqrt((xx_2)));
        if((dot_1(x_18, r_16[int(2)])) < 0.0f)
        {
            s_3 = -1.0f;
        }
        else
        {
            s_3 = 1.0f;
        }
        mid_0 = x_18 * make_float3 (_S619 * s_3);
    }
    else
    {
        mid_0 = r_16[int(2)];
    }
    q_6[int(2)] = mid_0;
    float3  x_19 = cross_0(n_0[int(2)], n_0[int(3)]);
    float xx_3 = dot_1(x_19, x_19);
    if(xx_3 > 9.99999968265522539e-21f)
    {
        float _S620 = (F32_rsqrt((xx_3)));
        if((dot_1(x_19, r_16[int(3)])) < 0.0f)
        {
            s_3 = -1.0f;
        }
        else
        {
            s_3 = 1.0f;
        }
        mid_0 = x_19 * make_float3 (_S620 * s_3);
    }
    else
    {
        mid_0 = r_16[int(3)];
    }
    q_6[int(3)] = mid_0;
    *q0_0 = q_6[int(0)];
    *q1_0 = q_6[int(1)];
    *q2_0 = q_6[int(2)];
    *q3_0 = q_6[int(3)];
    return true;
}

inline __device__ bool pixel_rect_quad_1(int camera_model_5, float4  intrins_9, FixedArray<float, 4>  * dist_coeffs_16, float2  lo_1, float2  hi_1, float3  * q0_1, float3  * q1_1, float3  * q2_1, float3  * q3_1)
{
    bool ok_1;
    float s_4;
    float2  _S621;
    float2  _S622;
    float3  * _S623;
    bool _S624;
    float3  _S625 = make_float3 (0.0f);
    *q0_1 = _S625;
    *q1_1 = _S625;
    *q2_1 = *q0_1;
    *q3_1 = *q0_1;
    float2  _S626 = make_float2 (hi_1.x, lo_1.y);
    float2  _S627 = make_float2 (lo_1.x, hi_1.y);
    FixedArray<float3 , 4>  r_33;
    FixedArray<float3 , 4>  n_1;
    for(;;)
    {
        float2  _S628 = float2 {intrins_9.z, intrins_9.w};
        _S621 = _S628;
        float2  _S629 = lo_1 - _S628;
        float2  _S630 = float2 {intrins_9.x, intrins_9.y};
        _S622 = _S630;
        float2  _S631 = _S629 / _S630;
        _S623 = &r_33[int(0)];
        for(;;)
        {
            bool _S632 = camera_model_5 == int(4);
            _S624 = _S632;
            if(_S632)
            {
                r_33[int(0)] = make_float3 (0.0f, 0.0f, 1.0f);
                ok_1 = true;
                break;
            }
            if(camera_model_5 == int(3))
            {
                float _S633 = _S631.x;
                if((F32_abs((_S633))) > 3.14159274101257324f)
                {
                    ok_1 = true;
                }
                else
                {
                    ok_1 = (F32_abs((_S631.y))) > 1.57079637050628662f;
                }
                if(ok_1)
                {
                    int3  _S634 = make_int3 (int(0));
                    float3  _S635 = make_float3 ((float)_S634.x, (float)_S634.y, (float)_S634.z);
                    r_33[int(0)] = _S635;
                    ok_1 = false;
                    break;
                }
                float lat_11 = _S631.y;
                float cl_11 = (F32_cos((lat_11)));
                r_33[int(0)] = make_float3 (cl_11 * (F32_sin((_S633))), (F32_sin((lat_11))), cl_11 * (F32_cos((_S633))));
                ok_1 = true;
                break;
            }
            float2  uv_u_11;
            bool _S636 = undistort_point_1(_S631, dist_coeffs_16, int(8), &uv_u_11);
            if(!_S636)
            {
                int3  _S637 = make_int3 (int(0));
                float3  _S638 = make_float3 ((float)_S637.x, (float)_S637.y, (float)_S637.z);
                r_33[int(0)] = _S638;
                ok_1 = false;
                break;
            }
            float2  _S639 = uv_u_11;
            if(camera_model_5 == int(1))
            {
                float r_34 = length_0(_S639);
                if(r_34 >= 3.14159274101257324f)
                {
                    int3  _S640 = make_int3 (int(0));
                    float3  _S641 = make_float3 ((float)_S640.x, (float)_S640.y, (float)_S640.z);
                    r_33[int(0)] = _S641;
                    ok_1 = false;
                    break;
                }
                if(r_34 < 0.00100000004749745f)
                {
                    s_4 = 1.0f - r_34 * r_34 / 6.0f;
                }
                else
                {
                    s_4 = (F32_sin((r_34))) / r_34;
                }
                r_33[int(0)] = make_float3 ((_S639 * make_float2 (s_4)).x, (_S639 * make_float2 (s_4)).y, (F32_cos((r_34))));
            }
            else
            {
                if(camera_model_5 == int(2))
                {
                    float r_35 = length_0(_S639);
                    if(r_35 >= 2.0f)
                    {
                        int3  _S642 = make_int3 (int(0));
                        float3  _S643 = make_float3 ((float)_S642.x, (float)_S642.y, (float)_S642.z);
                        r_33[int(0)] = _S643;
                        ok_1 = false;
                        break;
                    }
                    r_33[int(0)] = make_float3 ((_S639 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_35 * r_35)))))))).x, (_S639 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_35 * r_35)))))))).y, 1.0f - 0.5f * r_35 * r_35);
                }
                else
                {
                    r_33[int(0)] = make_float3 (_S639.x, _S639.y, 1.0f);
                }
            }
            r_33[int(0)] = normalize_0(r_33[int(0)]);
            ok_1 = true;
            break;
        }
        if(ok_1)
        {
            float2  _S644 = (_S626 - _S628) / _S630;
            for(;;)
            {
                if(_S624)
                {
                    r_33[int(1)] = make_float3 (0.0f, 0.0f, 1.0f);
                    ok_1 = true;
                    break;
                }
                if(camera_model_5 == int(3))
                {
                    float _S645 = _S644.x;
                    if((F32_abs((_S645))) > 3.14159274101257324f)
                    {
                        ok_1 = true;
                    }
                    else
                    {
                        ok_1 = (F32_abs((_S644.y))) > 1.57079637050628662f;
                    }
                    if(ok_1)
                    {
                        int3  _S646 = make_int3 (int(0));
                        float3  _S647 = make_float3 ((float)_S646.x, (float)_S646.y, (float)_S646.z);
                        r_33[int(1)] = _S647;
                        ok_1 = false;
                        break;
                    }
                    float lat_12 = _S644.y;
                    float cl_12 = (F32_cos((lat_12)));
                    r_33[int(1)] = make_float3 (cl_12 * (F32_sin((_S645))), (F32_sin((lat_12))), cl_12 * (F32_cos((_S645))));
                    ok_1 = true;
                    break;
                }
                float2  uv_u_12;
                bool _S648 = undistort_point_1(_S644, dist_coeffs_16, int(8), &uv_u_12);
                if(!_S648)
                {
                    int3  _S649 = make_int3 (int(0));
                    float3  _S650 = make_float3 ((float)_S649.x, (float)_S649.y, (float)_S649.z);
                    r_33[int(1)] = _S650;
                    ok_1 = false;
                    break;
                }
                float2  _S651 = uv_u_12;
                if(camera_model_5 == int(1))
                {
                    float r_36 = length_0(_S651);
                    if(r_36 >= 3.14159274101257324f)
                    {
                        int3  _S652 = make_int3 (int(0));
                        float3  _S653 = make_float3 ((float)_S652.x, (float)_S652.y, (float)_S652.z);
                        r_33[int(1)] = _S653;
                        ok_1 = false;
                        break;
                    }
                    if(r_36 < 0.00100000004749745f)
                    {
                        s_4 = 1.0f - r_36 * r_36 / 6.0f;
                    }
                    else
                    {
                        s_4 = (F32_sin((r_36))) / r_36;
                    }
                    r_33[int(1)] = make_float3 ((_S651 * make_float2 (s_4)).x, (_S651 * make_float2 (s_4)).y, (F32_cos((r_36))));
                }
                else
                {
                    if(camera_model_5 == int(2))
                    {
                        float r_37 = length_0(_S651);
                        if(r_37 >= 2.0f)
                        {
                            int3  _S654 = make_int3 (int(0));
                            float3  _S655 = make_float3 ((float)_S654.x, (float)_S654.y, (float)_S654.z);
                            r_33[int(1)] = _S655;
                            ok_1 = false;
                            break;
                        }
                        r_33[int(1)] = make_float3 ((_S651 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_37 * r_37)))))))).x, (_S651 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_37 * r_37)))))))).y, 1.0f - 0.5f * r_37 * r_37);
                    }
                    else
                    {
                        r_33[int(1)] = make_float3 (_S651.x, _S651.y, 1.0f);
                    }
                }
                r_33[int(1)] = normalize_0(r_33[int(1)]);
                ok_1 = true;
                break;
            }
        }
        else
        {
            ok_1 = false;
        }
        if(ok_1)
        {
            float2  _S656 = (hi_1 - _S628) / _S630;
            for(;;)
            {
                if(_S624)
                {
                    r_33[int(2)] = make_float3 (0.0f, 0.0f, 1.0f);
                    ok_1 = true;
                    break;
                }
                if(camera_model_5 == int(3))
                {
                    float _S657 = _S656.x;
                    if((F32_abs((_S657))) > 3.14159274101257324f)
                    {
                        ok_1 = true;
                    }
                    else
                    {
                        ok_1 = (F32_abs((_S656.y))) > 1.57079637050628662f;
                    }
                    if(ok_1)
                    {
                        int3  _S658 = make_int3 (int(0));
                        float3  _S659 = make_float3 ((float)_S658.x, (float)_S658.y, (float)_S658.z);
                        r_33[int(2)] = _S659;
                        ok_1 = false;
                        break;
                    }
                    float lat_13 = _S656.y;
                    float cl_13 = (F32_cos((lat_13)));
                    r_33[int(2)] = make_float3 (cl_13 * (F32_sin((_S657))), (F32_sin((lat_13))), cl_13 * (F32_cos((_S657))));
                    ok_1 = true;
                    break;
                }
                float2  uv_u_13;
                bool _S660 = undistort_point_1(_S656, dist_coeffs_16, int(8), &uv_u_13);
                if(!_S660)
                {
                    int3  _S661 = make_int3 (int(0));
                    float3  _S662 = make_float3 ((float)_S661.x, (float)_S661.y, (float)_S661.z);
                    r_33[int(2)] = _S662;
                    ok_1 = false;
                    break;
                }
                float2  _S663 = uv_u_13;
                if(camera_model_5 == int(1))
                {
                    float r_38 = length_0(_S663);
                    if(r_38 >= 3.14159274101257324f)
                    {
                        int3  _S664 = make_int3 (int(0));
                        float3  _S665 = make_float3 ((float)_S664.x, (float)_S664.y, (float)_S664.z);
                        r_33[int(2)] = _S665;
                        ok_1 = false;
                        break;
                    }
                    if(r_38 < 0.00100000004749745f)
                    {
                        s_4 = 1.0f - r_38 * r_38 / 6.0f;
                    }
                    else
                    {
                        s_4 = (F32_sin((r_38))) / r_38;
                    }
                    r_33[int(2)] = make_float3 ((_S663 * make_float2 (s_4)).x, (_S663 * make_float2 (s_4)).y, (F32_cos((r_38))));
                }
                else
                {
                    if(camera_model_5 == int(2))
                    {
                        float r_39 = length_0(_S663);
                        if(r_39 >= 2.0f)
                        {
                            int3  _S666 = make_int3 (int(0));
                            float3  _S667 = make_float3 ((float)_S666.x, (float)_S666.y, (float)_S666.z);
                            r_33[int(2)] = _S667;
                            ok_1 = false;
                            break;
                        }
                        r_33[int(2)] = make_float3 ((_S663 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_39 * r_39)))))))).x, (_S663 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_39 * r_39)))))))).y, 1.0f - 0.5f * r_39 * r_39);
                    }
                    else
                    {
                        r_33[int(2)] = make_float3 (_S663.x, _S663.y, 1.0f);
                    }
                }
                r_33[int(2)] = normalize_0(r_33[int(2)]);
                ok_1 = true;
                break;
            }
        }
        else
        {
            ok_1 = false;
        }
        if(ok_1)
        {
            float2  _S668 = (_S627 - _S628) / _S630;
            for(;;)
            {
                if(_S624)
                {
                    r_33[int(3)] = make_float3 (0.0f, 0.0f, 1.0f);
                    ok_1 = true;
                    break;
                }
                if(camera_model_5 == int(3))
                {
                    float _S669 = _S668.x;
                    if((F32_abs((_S669))) > 3.14159274101257324f)
                    {
                        ok_1 = true;
                    }
                    else
                    {
                        ok_1 = (F32_abs((_S668.y))) > 1.57079637050628662f;
                    }
                    if(ok_1)
                    {
                        int3  _S670 = make_int3 (int(0));
                        float3  _S671 = make_float3 ((float)_S670.x, (float)_S670.y, (float)_S670.z);
                        r_33[int(3)] = _S671;
                        ok_1 = false;
                        break;
                    }
                    float lat_14 = _S668.y;
                    float cl_14 = (F32_cos((lat_14)));
                    r_33[int(3)] = make_float3 (cl_14 * (F32_sin((_S669))), (F32_sin((lat_14))), cl_14 * (F32_cos((_S669))));
                    ok_1 = true;
                    break;
                }
                float2  uv_u_14;
                bool _S672 = undistort_point_1(_S668, dist_coeffs_16, int(8), &uv_u_14);
                if(!_S672)
                {
                    int3  _S673 = make_int3 (int(0));
                    float3  _S674 = make_float3 ((float)_S673.x, (float)_S673.y, (float)_S673.z);
                    r_33[int(3)] = _S674;
                    ok_1 = false;
                    break;
                }
                float2  _S675 = uv_u_14;
                if(camera_model_5 == int(1))
                {
                    float r_40 = length_0(_S675);
                    if(r_40 >= 3.14159274101257324f)
                    {
                        int3  _S676 = make_int3 (int(0));
                        float3  _S677 = make_float3 ((float)_S676.x, (float)_S676.y, (float)_S676.z);
                        r_33[int(3)] = _S677;
                        ok_1 = false;
                        break;
                    }
                    if(r_40 < 0.00100000004749745f)
                    {
                        s_4 = 1.0f - r_40 * r_40 / 6.0f;
                    }
                    else
                    {
                        s_4 = (F32_sin((r_40))) / r_40;
                    }
                    r_33[int(3)] = make_float3 ((_S675 * make_float2 (s_4)).x, (_S675 * make_float2 (s_4)).y, (F32_cos((r_40))));
                }
                else
                {
                    if(camera_model_5 == int(2))
                    {
                        float r_41 = length_0(_S675);
                        if(r_41 >= 2.0f)
                        {
                            int3  _S678 = make_int3 (int(0));
                            float3  _S679 = make_float3 ((float)_S678.x, (float)_S678.y, (float)_S678.z);
                            r_33[int(3)] = _S679;
                            ok_1 = false;
                            break;
                        }
                        r_33[int(3)] = make_float3 ((_S675 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_41 * r_41)))))))).x, (_S675 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_41 * r_41)))))))).y, 1.0f - 0.5f * r_41 * r_41);
                    }
                    else
                    {
                        r_33[int(3)] = make_float3 (_S675.x, _S675.y, 1.0f);
                    }
                }
                r_33[int(3)] = normalize_0(r_33[int(3)]);
                ok_1 = true;
                break;
            }
        }
        else
        {
            ok_1 = false;
        }
        break;
    }
    if(ok_1)
    {
        ok_1 = (dot_1(*_S623, r_33[int(2)])) > 0.5f;
    }
    else
    {
        ok_1 = false;
    }
    if(ok_1)
    {
        ok_1 = (dot_1(r_33[int(1)], r_33[int(3)])) > 0.5f;
    }
    else
    {
        ok_1 = false;
    }
    float3  mid_1;
    if(ok_1)
    {
        float2  _S680 = (make_float2 (0.5f) * (lo_1 + _S626) - _S621) / _S622;
        for(;;)
        {
            if(_S624)
            {
                float3  _S681 = make_float3 (0.0f, 0.0f, 1.0f);
                ok_1 = true;
                mid_1 = _S681;
                break;
            }
            if(camera_model_5 == int(3))
            {
                float _S682 = _S680.x;
                if((F32_abs((_S682))) > 3.14159274101257324f)
                {
                    ok_1 = true;
                }
                else
                {
                    ok_1 = (F32_abs((_S680.y))) > 1.57079637050628662f;
                }
                if(ok_1)
                {
                    int3  _S683 = make_int3 (int(0));
                    float3  _S684 = make_float3 ((float)_S683.x, (float)_S683.y, (float)_S683.z);
                    ok_1 = false;
                    mid_1 = _S684;
                    break;
                }
                float lat_15 = _S680.y;
                float cl_15 = (F32_cos((lat_15)));
                float3  _S685 = make_float3 (cl_15 * (F32_sin((_S682))), (F32_sin((lat_15))), cl_15 * (F32_cos((_S682))));
                ok_1 = true;
                mid_1 = _S685;
                break;
            }
            float2  uv_u_15;
            bool _S686 = undistort_point_1(_S680, dist_coeffs_16, int(8), &uv_u_15);
            if(!_S686)
            {
                int3  _S687 = make_int3 (int(0));
                float3  _S688 = make_float3 ((float)_S687.x, (float)_S687.y, (float)_S687.z);
                ok_1 = false;
                mid_1 = _S688;
                break;
            }
            float2  _S689 = uv_u_15;
            if(camera_model_5 == int(1))
            {
                float r_42 = length_0(_S689);
                if(r_42 >= 3.14159274101257324f)
                {
                    int3  _S690 = make_int3 (int(0));
                    float3  _S691 = make_float3 ((float)_S690.x, (float)_S690.y, (float)_S690.z);
                    ok_1 = false;
                    mid_1 = _S691;
                    break;
                }
                if(r_42 < 0.00100000004749745f)
                {
                    s_4 = 1.0f - r_42 * r_42 / 6.0f;
                }
                else
                {
                    s_4 = (F32_sin((r_42))) / r_42;
                }
                mid_1 = make_float3 ((_S689 * make_float2 (s_4)).x, (_S689 * make_float2 (s_4)).y, (F32_cos((r_42))));
            }
            else
            {
                if(camera_model_5 == int(2))
                {
                    float r_43 = length_0(_S689);
                    if(r_43 >= 2.0f)
                    {
                        int3  _S692 = make_int3 (int(0));
                        float3  _S693 = make_float3 ((float)_S692.x, (float)_S692.y, (float)_S692.z);
                        ok_1 = false;
                        mid_1 = _S693;
                        break;
                    }
                    mid_1 = make_float3 ((_S689 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_43 * r_43)))))))).x, (_S689 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_43 * r_43)))))))).y, 1.0f - 0.5f * r_43 * r_43);
                }
                else
                {
                    mid_1 = make_float3 (_S689.x, _S689.y, 1.0f);
                }
            }
            float3  _S694 = normalize_0(mid_1);
            ok_1 = true;
            mid_1 = _S694;
            break;
        }
    }
    else
    {
        ok_1 = false;
    }
    float3  along_4 = r_33[int(1)] - *_S623;
    float3  _S695 = cross_0(*_S623, along_4);
    n_1[int(0)] = _S695;
    float3  chord_4 = normalize_0(*_S623 + r_33[int(1)]);
    if((dot_1(_S695, mid_1)) < 0.0f)
    {
        n_1[int(0)] = cross_0(mid_1 + (mid_1 - chord_4), along_4);
    }
    if(ok_1)
    {
        float2  _S696 = (make_float2 (0.5f) * (_S626 + hi_1) - _S621) / _S622;
        for(;;)
        {
            if(_S624)
            {
                float3  _S697 = make_float3 (0.0f, 0.0f, 1.0f);
                ok_1 = true;
                mid_1 = _S697;
                break;
            }
            if(camera_model_5 == int(3))
            {
                float _S698 = _S696.x;
                if((F32_abs((_S698))) > 3.14159274101257324f)
                {
                    ok_1 = true;
                }
                else
                {
                    ok_1 = (F32_abs((_S696.y))) > 1.57079637050628662f;
                }
                if(ok_1)
                {
                    int3  _S699 = make_int3 (int(0));
                    float3  _S700 = make_float3 ((float)_S699.x, (float)_S699.y, (float)_S699.z);
                    ok_1 = false;
                    mid_1 = _S700;
                    break;
                }
                float lat_16 = _S696.y;
                float cl_16 = (F32_cos((lat_16)));
                float3  _S701 = make_float3 (cl_16 * (F32_sin((_S698))), (F32_sin((lat_16))), cl_16 * (F32_cos((_S698))));
                ok_1 = true;
                mid_1 = _S701;
                break;
            }
            float2  uv_u_16;
            bool _S702 = undistort_point_1(_S696, dist_coeffs_16, int(8), &uv_u_16);
            if(!_S702)
            {
                int3  _S703 = make_int3 (int(0));
                float3  _S704 = make_float3 ((float)_S703.x, (float)_S703.y, (float)_S703.z);
                ok_1 = false;
                mid_1 = _S704;
                break;
            }
            float2  _S705 = uv_u_16;
            if(camera_model_5 == int(1))
            {
                float r_44 = length_0(_S705);
                if(r_44 >= 3.14159274101257324f)
                {
                    int3  _S706 = make_int3 (int(0));
                    float3  _S707 = make_float3 ((float)_S706.x, (float)_S706.y, (float)_S706.z);
                    ok_1 = false;
                    mid_1 = _S707;
                    break;
                }
                if(r_44 < 0.00100000004749745f)
                {
                    s_4 = 1.0f - r_44 * r_44 / 6.0f;
                }
                else
                {
                    s_4 = (F32_sin((r_44))) / r_44;
                }
                mid_1 = make_float3 ((_S705 * make_float2 (s_4)).x, (_S705 * make_float2 (s_4)).y, (F32_cos((r_44))));
            }
            else
            {
                if(camera_model_5 == int(2))
                {
                    float r_45 = length_0(_S705);
                    if(r_45 >= 2.0f)
                    {
                        int3  _S708 = make_int3 (int(0));
                        float3  _S709 = make_float3 ((float)_S708.x, (float)_S708.y, (float)_S708.z);
                        ok_1 = false;
                        mid_1 = _S709;
                        break;
                    }
                    mid_1 = make_float3 ((_S705 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_45 * r_45)))))))).x, (_S705 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_45 * r_45)))))))).y, 1.0f - 0.5f * r_45 * r_45);
                }
                else
                {
                    mid_1 = make_float3 (_S705.x, _S705.y, 1.0f);
                }
            }
            float3  _S710 = normalize_0(mid_1);
            ok_1 = true;
            mid_1 = _S710;
            break;
        }
    }
    else
    {
        ok_1 = false;
    }
    float3  along_5 = r_33[int(2)] - r_33[int(1)];
    float3  _S711 = cross_0(r_33[int(1)], along_5);
    n_1[int(1)] = _S711;
    float3  chord_5 = normalize_0(r_33[int(1)] + r_33[int(2)]);
    if((dot_1(_S711, mid_1)) < 0.0f)
    {
        n_1[int(1)] = cross_0(mid_1 + (mid_1 - chord_5), along_5);
    }
    if(ok_1)
    {
        float2  _S712 = (make_float2 (0.5f) * (hi_1 + _S627) - _S621) / _S622;
        for(;;)
        {
            if(_S624)
            {
                float3  _S713 = make_float3 (0.0f, 0.0f, 1.0f);
                ok_1 = true;
                mid_1 = _S713;
                break;
            }
            if(camera_model_5 == int(3))
            {
                float _S714 = _S712.x;
                if((F32_abs((_S714))) > 3.14159274101257324f)
                {
                    ok_1 = true;
                }
                else
                {
                    ok_1 = (F32_abs((_S712.y))) > 1.57079637050628662f;
                }
                if(ok_1)
                {
                    int3  _S715 = make_int3 (int(0));
                    float3  _S716 = make_float3 ((float)_S715.x, (float)_S715.y, (float)_S715.z);
                    ok_1 = false;
                    mid_1 = _S716;
                    break;
                }
                float lat_17 = _S712.y;
                float cl_17 = (F32_cos((lat_17)));
                float3  _S717 = make_float3 (cl_17 * (F32_sin((_S714))), (F32_sin((lat_17))), cl_17 * (F32_cos((_S714))));
                ok_1 = true;
                mid_1 = _S717;
                break;
            }
            float2  uv_u_17;
            bool _S718 = undistort_point_1(_S712, dist_coeffs_16, int(8), &uv_u_17);
            if(!_S718)
            {
                int3  _S719 = make_int3 (int(0));
                float3  _S720 = make_float3 ((float)_S719.x, (float)_S719.y, (float)_S719.z);
                ok_1 = false;
                mid_1 = _S720;
                break;
            }
            float2  _S721 = uv_u_17;
            if(camera_model_5 == int(1))
            {
                float r_46 = length_0(_S721);
                if(r_46 >= 3.14159274101257324f)
                {
                    int3  _S722 = make_int3 (int(0));
                    float3  _S723 = make_float3 ((float)_S722.x, (float)_S722.y, (float)_S722.z);
                    ok_1 = false;
                    mid_1 = _S723;
                    break;
                }
                if(r_46 < 0.00100000004749745f)
                {
                    s_4 = 1.0f - r_46 * r_46 / 6.0f;
                }
                else
                {
                    s_4 = (F32_sin((r_46))) / r_46;
                }
                mid_1 = make_float3 ((_S721 * make_float2 (s_4)).x, (_S721 * make_float2 (s_4)).y, (F32_cos((r_46))));
            }
            else
            {
                if(camera_model_5 == int(2))
                {
                    float r_47 = length_0(_S721);
                    if(r_47 >= 2.0f)
                    {
                        int3  _S724 = make_int3 (int(0));
                        float3  _S725 = make_float3 ((float)_S724.x, (float)_S724.y, (float)_S724.z);
                        ok_1 = false;
                        mid_1 = _S725;
                        break;
                    }
                    mid_1 = make_float3 ((_S721 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_47 * r_47)))))))).x, (_S721 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_47 * r_47)))))))).y, 1.0f - 0.5f * r_47 * r_47);
                }
                else
                {
                    mid_1 = make_float3 (_S721.x, _S721.y, 1.0f);
                }
            }
            float3  _S726 = normalize_0(mid_1);
            ok_1 = true;
            mid_1 = _S726;
            break;
        }
    }
    else
    {
        ok_1 = false;
    }
    float3  along_6 = r_33[int(3)] - r_33[int(2)];
    float3  _S727 = cross_0(r_33[int(2)], along_6);
    n_1[int(2)] = _S727;
    float3  chord_6 = normalize_0(r_33[int(2)] + r_33[int(3)]);
    if((dot_1(_S727, mid_1)) < 0.0f)
    {
        n_1[int(2)] = cross_0(mid_1 + (mid_1 - chord_6), along_6);
    }
    if(ok_1)
    {
        float2  _S728 = (make_float2 (0.5f) * (_S627 + lo_1) - _S621) / _S622;
        for(;;)
        {
            if(_S624)
            {
                float3  _S729 = make_float3 (0.0f, 0.0f, 1.0f);
                ok_1 = true;
                mid_1 = _S729;
                break;
            }
            if(camera_model_5 == int(3))
            {
                float _S730 = _S728.x;
                if((F32_abs((_S730))) > 3.14159274101257324f)
                {
                    ok_1 = true;
                }
                else
                {
                    ok_1 = (F32_abs((_S728.y))) > 1.57079637050628662f;
                }
                if(ok_1)
                {
                    int3  _S731 = make_int3 (int(0));
                    float3  _S732 = make_float3 ((float)_S731.x, (float)_S731.y, (float)_S731.z);
                    ok_1 = false;
                    mid_1 = _S732;
                    break;
                }
                float lat_18 = _S728.y;
                float cl_18 = (F32_cos((lat_18)));
                float3  _S733 = make_float3 (cl_18 * (F32_sin((_S730))), (F32_sin((lat_18))), cl_18 * (F32_cos((_S730))));
                ok_1 = true;
                mid_1 = _S733;
                break;
            }
            float2  uv_u_18;
            bool _S734 = undistort_point_1(_S728, dist_coeffs_16, int(8), &uv_u_18);
            if(!_S734)
            {
                int3  _S735 = make_int3 (int(0));
                float3  _S736 = make_float3 ((float)_S735.x, (float)_S735.y, (float)_S735.z);
                ok_1 = false;
                mid_1 = _S736;
                break;
            }
            float2  _S737 = uv_u_18;
            if(camera_model_5 == int(1))
            {
                float r_48 = length_0(_S737);
                if(r_48 >= 3.14159274101257324f)
                {
                    int3  _S738 = make_int3 (int(0));
                    float3  _S739 = make_float3 ((float)_S738.x, (float)_S738.y, (float)_S738.z);
                    ok_1 = false;
                    mid_1 = _S739;
                    break;
                }
                if(r_48 < 0.00100000004749745f)
                {
                    s_4 = 1.0f - r_48 * r_48 / 6.0f;
                }
                else
                {
                    s_4 = (F32_sin((r_48))) / r_48;
                }
                mid_1 = make_float3 ((_S737 * make_float2 (s_4)).x, (_S737 * make_float2 (s_4)).y, (F32_cos((r_48))));
            }
            else
            {
                if(camera_model_5 == int(2))
                {
                    float r_49 = length_0(_S737);
                    if(r_49 >= 2.0f)
                    {
                        int3  _S740 = make_int3 (int(0));
                        float3  _S741 = make_float3 ((float)_S740.x, (float)_S740.y, (float)_S740.z);
                        ok_1 = false;
                        mid_1 = _S741;
                        break;
                    }
                    mid_1 = make_float3 ((_S737 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_49 * r_49)))))))).x, (_S737 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_49 * r_49)))))))).y, 1.0f - 0.5f * r_49 * r_49);
                }
                else
                {
                    mid_1 = make_float3 (_S737.x, _S737.y, 1.0f);
                }
            }
            float3  _S742 = normalize_0(mid_1);
            ok_1 = true;
            mid_1 = _S742;
            break;
        }
    }
    else
    {
        ok_1 = false;
    }
    float3  along_7 = *_S623 - r_33[int(3)];
    float3  _S743 = cross_0(r_33[int(3)], along_7);
    n_1[int(3)] = _S743;
    float3  chord_7 = normalize_0(r_33[int(3)] + *_S623);
    if((dot_1(_S743, mid_1)) < 0.0f)
    {
        n_1[int(3)] = cross_0(mid_1 + (mid_1 - chord_7), along_7);
    }
    if(!ok_1)
    {
        return false;
    }
    FixedArray<float3 , 4>  q_7;
    float3  x_20 = cross_0(n_1[int(3)], n_1[int(0)]);
    float xx_4 = dot_1(x_20, x_20);
    if(xx_4 > 9.99999968265522539e-21f)
    {
        float _S744 = (F32_rsqrt((xx_4)));
        if((dot_1(x_20, *_S623)) < 0.0f)
        {
            s_4 = -1.0f;
        }
        else
        {
            s_4 = 1.0f;
        }
        mid_1 = x_20 * make_float3 (_S744 * s_4);
    }
    else
    {
        mid_1 = *_S623;
    }
    q_7[int(0)] = mid_1;
    float3  x_21 = cross_0(n_1[int(0)], n_1[int(1)]);
    float xx_5 = dot_1(x_21, x_21);
    if(xx_5 > 9.99999968265522539e-21f)
    {
        float _S745 = (F32_rsqrt((xx_5)));
        if((dot_1(x_21, r_33[int(1)])) < 0.0f)
        {
            s_4 = -1.0f;
        }
        else
        {
            s_4 = 1.0f;
        }
        mid_1 = x_21 * make_float3 (_S745 * s_4);
    }
    else
    {
        mid_1 = r_33[int(1)];
    }
    q_7[int(1)] = mid_1;
    float3  x_22 = cross_0(n_1[int(1)], n_1[int(2)]);
    float xx_6 = dot_1(x_22, x_22);
    if(xx_6 > 9.99999968265522539e-21f)
    {
        float _S746 = (F32_rsqrt((xx_6)));
        if((dot_1(x_22, r_33[int(2)])) < 0.0f)
        {
            s_4 = -1.0f;
        }
        else
        {
            s_4 = 1.0f;
        }
        mid_1 = x_22 * make_float3 (_S746 * s_4);
    }
    else
    {
        mid_1 = r_33[int(2)];
    }
    q_7[int(2)] = mid_1;
    float3  x_23 = cross_0(n_1[int(2)], n_1[int(3)]);
    float xx_7 = dot_1(x_23, x_23);
    if(xx_7 > 9.99999968265522539e-21f)
    {
        float _S747 = (F32_rsqrt((xx_7)));
        if((dot_1(x_23, r_33[int(3)])) < 0.0f)
        {
            s_4 = -1.0f;
        }
        else
        {
            s_4 = 1.0f;
        }
        mid_1 = x_23 * make_float3 (_S747 * s_4);
    }
    else
    {
        mid_1 = r_33[int(3)];
    }
    q_7[int(3)] = mid_1;
    *q0_1 = q_7[int(0)];
    *q1_1 = q_7[int(1)];
    *q2_1 = q_7[int(2)];
    *q3_1 = q_7[int(3)];
    return true;
}

inline __device__ bool pixel_rect_quad_2(int camera_model_6, float4  intrins_10, FixedArray<float, 8>  * dist_coeffs_17, float2  lo_2, float2  hi_2, float3  * q0_2, float3  * q1_2, float3  * q2_2, float3  * q3_2)
{
    bool ok_2;
    float s_5;
    float2  _S748;
    float2  _S749;
    float3  * _S750;
    bool _S751;
    float3  _S752 = make_float3 (0.0f);
    *q0_2 = _S752;
    *q1_2 = _S752;
    *q2_2 = *q0_2;
    *q3_2 = *q0_2;
    float2  _S753 = make_float2 (hi_2.x, lo_2.y);
    float2  _S754 = make_float2 (lo_2.x, hi_2.y);
    FixedArray<float3 , 4>  r_50;
    FixedArray<float3 , 4>  n_2;
    for(;;)
    {
        float2  _S755 = float2 {intrins_10.z, intrins_10.w};
        _S748 = _S755;
        float2  _S756 = lo_2 - _S755;
        float2  _S757 = float2 {intrins_10.x, intrins_10.y};
        _S749 = _S757;
        float2  _S758 = _S756 / _S757;
        _S750 = &r_50[int(0)];
        for(;;)
        {
            bool _S759 = camera_model_6 == int(4);
            _S751 = _S759;
            if(_S759)
            {
                r_50[int(0)] = make_float3 (0.0f, 0.0f, 1.0f);
                ok_2 = true;
                break;
            }
            if(camera_model_6 == int(3))
            {
                float _S760 = _S758.x;
                if((F32_abs((_S760))) > 3.14159274101257324f)
                {
                    ok_2 = true;
                }
                else
                {
                    ok_2 = (F32_abs((_S758.y))) > 1.57079637050628662f;
                }
                if(ok_2)
                {
                    int3  _S761 = make_int3 (int(0));
                    float3  _S762 = make_float3 ((float)_S761.x, (float)_S761.y, (float)_S761.z);
                    r_50[int(0)] = _S762;
                    ok_2 = false;
                    break;
                }
                float lat_19 = _S758.y;
                float cl_19 = (F32_cos((lat_19)));
                r_50[int(0)] = make_float3 (cl_19 * (F32_sin((_S760))), (F32_sin((lat_19))), cl_19 * (F32_cos((_S760))));
                ok_2 = true;
                break;
            }
            float2  uv_u_19;
            bool _S763 = undistort_point_2(_S758, dist_coeffs_17, int(8), &uv_u_19);
            if(!_S763)
            {
                int3  _S764 = make_int3 (int(0));
                float3  _S765 = make_float3 ((float)_S764.x, (float)_S764.y, (float)_S764.z);
                r_50[int(0)] = _S765;
                ok_2 = false;
                break;
            }
            float2  _S766 = uv_u_19;
            if(camera_model_6 == int(1))
            {
                float r_51 = length_0(_S766);
                if(r_51 >= 3.14159274101257324f)
                {
                    int3  _S767 = make_int3 (int(0));
                    float3  _S768 = make_float3 ((float)_S767.x, (float)_S767.y, (float)_S767.z);
                    r_50[int(0)] = _S768;
                    ok_2 = false;
                    break;
                }
                if(r_51 < 0.00100000004749745f)
                {
                    s_5 = 1.0f - r_51 * r_51 / 6.0f;
                }
                else
                {
                    s_5 = (F32_sin((r_51))) / r_51;
                }
                r_50[int(0)] = make_float3 ((_S766 * make_float2 (s_5)).x, (_S766 * make_float2 (s_5)).y, (F32_cos((r_51))));
            }
            else
            {
                if(camera_model_6 == int(2))
                {
                    float r_52 = length_0(_S766);
                    if(r_52 >= 2.0f)
                    {
                        int3  _S769 = make_int3 (int(0));
                        float3  _S770 = make_float3 ((float)_S769.x, (float)_S769.y, (float)_S769.z);
                        r_50[int(0)] = _S770;
                        ok_2 = false;
                        break;
                    }
                    r_50[int(0)] = make_float3 ((_S766 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_52 * r_52)))))))).x, (_S766 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_52 * r_52)))))))).y, 1.0f - 0.5f * r_52 * r_52);
                }
                else
                {
                    r_50[int(0)] = make_float3 (_S766.x, _S766.y, 1.0f);
                }
            }
            r_50[int(0)] = normalize_0(r_50[int(0)]);
            ok_2 = true;
            break;
        }
        if(ok_2)
        {
            float2  _S771 = (_S753 - _S755) / _S757;
            for(;;)
            {
                if(_S751)
                {
                    r_50[int(1)] = make_float3 (0.0f, 0.0f, 1.0f);
                    ok_2 = true;
                    break;
                }
                if(camera_model_6 == int(3))
                {
                    float _S772 = _S771.x;
                    if((F32_abs((_S772))) > 3.14159274101257324f)
                    {
                        ok_2 = true;
                    }
                    else
                    {
                        ok_2 = (F32_abs((_S771.y))) > 1.57079637050628662f;
                    }
                    if(ok_2)
                    {
                        int3  _S773 = make_int3 (int(0));
                        float3  _S774 = make_float3 ((float)_S773.x, (float)_S773.y, (float)_S773.z);
                        r_50[int(1)] = _S774;
                        ok_2 = false;
                        break;
                    }
                    float lat_20 = _S771.y;
                    float cl_20 = (F32_cos((lat_20)));
                    r_50[int(1)] = make_float3 (cl_20 * (F32_sin((_S772))), (F32_sin((lat_20))), cl_20 * (F32_cos((_S772))));
                    ok_2 = true;
                    break;
                }
                float2  uv_u_20;
                bool _S775 = undistort_point_2(_S771, dist_coeffs_17, int(8), &uv_u_20);
                if(!_S775)
                {
                    int3  _S776 = make_int3 (int(0));
                    float3  _S777 = make_float3 ((float)_S776.x, (float)_S776.y, (float)_S776.z);
                    r_50[int(1)] = _S777;
                    ok_2 = false;
                    break;
                }
                float2  _S778 = uv_u_20;
                if(camera_model_6 == int(1))
                {
                    float r_53 = length_0(_S778);
                    if(r_53 >= 3.14159274101257324f)
                    {
                        int3  _S779 = make_int3 (int(0));
                        float3  _S780 = make_float3 ((float)_S779.x, (float)_S779.y, (float)_S779.z);
                        r_50[int(1)] = _S780;
                        ok_2 = false;
                        break;
                    }
                    if(r_53 < 0.00100000004749745f)
                    {
                        s_5 = 1.0f - r_53 * r_53 / 6.0f;
                    }
                    else
                    {
                        s_5 = (F32_sin((r_53))) / r_53;
                    }
                    r_50[int(1)] = make_float3 ((_S778 * make_float2 (s_5)).x, (_S778 * make_float2 (s_5)).y, (F32_cos((r_53))));
                }
                else
                {
                    if(camera_model_6 == int(2))
                    {
                        float r_54 = length_0(_S778);
                        if(r_54 >= 2.0f)
                        {
                            int3  _S781 = make_int3 (int(0));
                            float3  _S782 = make_float3 ((float)_S781.x, (float)_S781.y, (float)_S781.z);
                            r_50[int(1)] = _S782;
                            ok_2 = false;
                            break;
                        }
                        r_50[int(1)] = make_float3 ((_S778 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_54 * r_54)))))))).x, (_S778 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_54 * r_54)))))))).y, 1.0f - 0.5f * r_54 * r_54);
                    }
                    else
                    {
                        r_50[int(1)] = make_float3 (_S778.x, _S778.y, 1.0f);
                    }
                }
                r_50[int(1)] = normalize_0(r_50[int(1)]);
                ok_2 = true;
                break;
            }
        }
        else
        {
            ok_2 = false;
        }
        if(ok_2)
        {
            float2  _S783 = (hi_2 - _S755) / _S757;
            for(;;)
            {
                if(_S751)
                {
                    r_50[int(2)] = make_float3 (0.0f, 0.0f, 1.0f);
                    ok_2 = true;
                    break;
                }
                if(camera_model_6 == int(3))
                {
                    float _S784 = _S783.x;
                    if((F32_abs((_S784))) > 3.14159274101257324f)
                    {
                        ok_2 = true;
                    }
                    else
                    {
                        ok_2 = (F32_abs((_S783.y))) > 1.57079637050628662f;
                    }
                    if(ok_2)
                    {
                        int3  _S785 = make_int3 (int(0));
                        float3  _S786 = make_float3 ((float)_S785.x, (float)_S785.y, (float)_S785.z);
                        r_50[int(2)] = _S786;
                        ok_2 = false;
                        break;
                    }
                    float lat_21 = _S783.y;
                    float cl_21 = (F32_cos((lat_21)));
                    r_50[int(2)] = make_float3 (cl_21 * (F32_sin((_S784))), (F32_sin((lat_21))), cl_21 * (F32_cos((_S784))));
                    ok_2 = true;
                    break;
                }
                float2  uv_u_21;
                bool _S787 = undistort_point_2(_S783, dist_coeffs_17, int(8), &uv_u_21);
                if(!_S787)
                {
                    int3  _S788 = make_int3 (int(0));
                    float3  _S789 = make_float3 ((float)_S788.x, (float)_S788.y, (float)_S788.z);
                    r_50[int(2)] = _S789;
                    ok_2 = false;
                    break;
                }
                float2  _S790 = uv_u_21;
                if(camera_model_6 == int(1))
                {
                    float r_55 = length_0(_S790);
                    if(r_55 >= 3.14159274101257324f)
                    {
                        int3  _S791 = make_int3 (int(0));
                        float3  _S792 = make_float3 ((float)_S791.x, (float)_S791.y, (float)_S791.z);
                        r_50[int(2)] = _S792;
                        ok_2 = false;
                        break;
                    }
                    if(r_55 < 0.00100000004749745f)
                    {
                        s_5 = 1.0f - r_55 * r_55 / 6.0f;
                    }
                    else
                    {
                        s_5 = (F32_sin((r_55))) / r_55;
                    }
                    r_50[int(2)] = make_float3 ((_S790 * make_float2 (s_5)).x, (_S790 * make_float2 (s_5)).y, (F32_cos((r_55))));
                }
                else
                {
                    if(camera_model_6 == int(2))
                    {
                        float r_56 = length_0(_S790);
                        if(r_56 >= 2.0f)
                        {
                            int3  _S793 = make_int3 (int(0));
                            float3  _S794 = make_float3 ((float)_S793.x, (float)_S793.y, (float)_S793.z);
                            r_50[int(2)] = _S794;
                            ok_2 = false;
                            break;
                        }
                        r_50[int(2)] = make_float3 ((_S790 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_56 * r_56)))))))).x, (_S790 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_56 * r_56)))))))).y, 1.0f - 0.5f * r_56 * r_56);
                    }
                    else
                    {
                        r_50[int(2)] = make_float3 (_S790.x, _S790.y, 1.0f);
                    }
                }
                r_50[int(2)] = normalize_0(r_50[int(2)]);
                ok_2 = true;
                break;
            }
        }
        else
        {
            ok_2 = false;
        }
        if(ok_2)
        {
            float2  _S795 = (_S754 - _S755) / _S757;
            for(;;)
            {
                if(_S751)
                {
                    r_50[int(3)] = make_float3 (0.0f, 0.0f, 1.0f);
                    ok_2 = true;
                    break;
                }
                if(camera_model_6 == int(3))
                {
                    float _S796 = _S795.x;
                    if((F32_abs((_S796))) > 3.14159274101257324f)
                    {
                        ok_2 = true;
                    }
                    else
                    {
                        ok_2 = (F32_abs((_S795.y))) > 1.57079637050628662f;
                    }
                    if(ok_2)
                    {
                        int3  _S797 = make_int3 (int(0));
                        float3  _S798 = make_float3 ((float)_S797.x, (float)_S797.y, (float)_S797.z);
                        r_50[int(3)] = _S798;
                        ok_2 = false;
                        break;
                    }
                    float lat_22 = _S795.y;
                    float cl_22 = (F32_cos((lat_22)));
                    r_50[int(3)] = make_float3 (cl_22 * (F32_sin((_S796))), (F32_sin((lat_22))), cl_22 * (F32_cos((_S796))));
                    ok_2 = true;
                    break;
                }
                float2  uv_u_22;
                bool _S799 = undistort_point_2(_S795, dist_coeffs_17, int(8), &uv_u_22);
                if(!_S799)
                {
                    int3  _S800 = make_int3 (int(0));
                    float3  _S801 = make_float3 ((float)_S800.x, (float)_S800.y, (float)_S800.z);
                    r_50[int(3)] = _S801;
                    ok_2 = false;
                    break;
                }
                float2  _S802 = uv_u_22;
                if(camera_model_6 == int(1))
                {
                    float r_57 = length_0(_S802);
                    if(r_57 >= 3.14159274101257324f)
                    {
                        int3  _S803 = make_int3 (int(0));
                        float3  _S804 = make_float3 ((float)_S803.x, (float)_S803.y, (float)_S803.z);
                        r_50[int(3)] = _S804;
                        ok_2 = false;
                        break;
                    }
                    if(r_57 < 0.00100000004749745f)
                    {
                        s_5 = 1.0f - r_57 * r_57 / 6.0f;
                    }
                    else
                    {
                        s_5 = (F32_sin((r_57))) / r_57;
                    }
                    r_50[int(3)] = make_float3 ((_S802 * make_float2 (s_5)).x, (_S802 * make_float2 (s_5)).y, (F32_cos((r_57))));
                }
                else
                {
                    if(camera_model_6 == int(2))
                    {
                        float r_58 = length_0(_S802);
                        if(r_58 >= 2.0f)
                        {
                            int3  _S805 = make_int3 (int(0));
                            float3  _S806 = make_float3 ((float)_S805.x, (float)_S805.y, (float)_S805.z);
                            r_50[int(3)] = _S806;
                            ok_2 = false;
                            break;
                        }
                        r_50[int(3)] = make_float3 ((_S802 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_58 * r_58)))))))).x, (_S802 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_58 * r_58)))))))).y, 1.0f - 0.5f * r_58 * r_58);
                    }
                    else
                    {
                        r_50[int(3)] = make_float3 (_S802.x, _S802.y, 1.0f);
                    }
                }
                r_50[int(3)] = normalize_0(r_50[int(3)]);
                ok_2 = true;
                break;
            }
        }
        else
        {
            ok_2 = false;
        }
        break;
    }
    if(ok_2)
    {
        ok_2 = (dot_1(*_S750, r_50[int(2)])) > 0.5f;
    }
    else
    {
        ok_2 = false;
    }
    if(ok_2)
    {
        ok_2 = (dot_1(r_50[int(1)], r_50[int(3)])) > 0.5f;
    }
    else
    {
        ok_2 = false;
    }
    float3  mid_2;
    if(ok_2)
    {
        float2  _S807 = (make_float2 (0.5f) * (lo_2 + _S753) - _S748) / _S749;
        for(;;)
        {
            if(_S751)
            {
                float3  _S808 = make_float3 (0.0f, 0.0f, 1.0f);
                ok_2 = true;
                mid_2 = _S808;
                break;
            }
            if(camera_model_6 == int(3))
            {
                float _S809 = _S807.x;
                if((F32_abs((_S809))) > 3.14159274101257324f)
                {
                    ok_2 = true;
                }
                else
                {
                    ok_2 = (F32_abs((_S807.y))) > 1.57079637050628662f;
                }
                if(ok_2)
                {
                    int3  _S810 = make_int3 (int(0));
                    float3  _S811 = make_float3 ((float)_S810.x, (float)_S810.y, (float)_S810.z);
                    ok_2 = false;
                    mid_2 = _S811;
                    break;
                }
                float lat_23 = _S807.y;
                float cl_23 = (F32_cos((lat_23)));
                float3  _S812 = make_float3 (cl_23 * (F32_sin((_S809))), (F32_sin((lat_23))), cl_23 * (F32_cos((_S809))));
                ok_2 = true;
                mid_2 = _S812;
                break;
            }
            float2  uv_u_23;
            bool _S813 = undistort_point_2(_S807, dist_coeffs_17, int(8), &uv_u_23);
            if(!_S813)
            {
                int3  _S814 = make_int3 (int(0));
                float3  _S815 = make_float3 ((float)_S814.x, (float)_S814.y, (float)_S814.z);
                ok_2 = false;
                mid_2 = _S815;
                break;
            }
            float2  _S816 = uv_u_23;
            if(camera_model_6 == int(1))
            {
                float r_59 = length_0(_S816);
                if(r_59 >= 3.14159274101257324f)
                {
                    int3  _S817 = make_int3 (int(0));
                    float3  _S818 = make_float3 ((float)_S817.x, (float)_S817.y, (float)_S817.z);
                    ok_2 = false;
                    mid_2 = _S818;
                    break;
                }
                if(r_59 < 0.00100000004749745f)
                {
                    s_5 = 1.0f - r_59 * r_59 / 6.0f;
                }
                else
                {
                    s_5 = (F32_sin((r_59))) / r_59;
                }
                mid_2 = make_float3 ((_S816 * make_float2 (s_5)).x, (_S816 * make_float2 (s_5)).y, (F32_cos((r_59))));
            }
            else
            {
                if(camera_model_6 == int(2))
                {
                    float r_60 = length_0(_S816);
                    if(r_60 >= 2.0f)
                    {
                        int3  _S819 = make_int3 (int(0));
                        float3  _S820 = make_float3 ((float)_S819.x, (float)_S819.y, (float)_S819.z);
                        ok_2 = false;
                        mid_2 = _S820;
                        break;
                    }
                    mid_2 = make_float3 ((_S816 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_60 * r_60)))))))).x, (_S816 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_60 * r_60)))))))).y, 1.0f - 0.5f * r_60 * r_60);
                }
                else
                {
                    mid_2 = make_float3 (_S816.x, _S816.y, 1.0f);
                }
            }
            float3  _S821 = normalize_0(mid_2);
            ok_2 = true;
            mid_2 = _S821;
            break;
        }
    }
    else
    {
        ok_2 = false;
    }
    float3  along_8 = r_50[int(1)] - *_S750;
    float3  _S822 = cross_0(*_S750, along_8);
    n_2[int(0)] = _S822;
    float3  chord_8 = normalize_0(*_S750 + r_50[int(1)]);
    if((dot_1(_S822, mid_2)) < 0.0f)
    {
        n_2[int(0)] = cross_0(mid_2 + (mid_2 - chord_8), along_8);
    }
    if(ok_2)
    {
        float2  _S823 = (make_float2 (0.5f) * (_S753 + hi_2) - _S748) / _S749;
        for(;;)
        {
            if(_S751)
            {
                float3  _S824 = make_float3 (0.0f, 0.0f, 1.0f);
                ok_2 = true;
                mid_2 = _S824;
                break;
            }
            if(camera_model_6 == int(3))
            {
                float _S825 = _S823.x;
                if((F32_abs((_S825))) > 3.14159274101257324f)
                {
                    ok_2 = true;
                }
                else
                {
                    ok_2 = (F32_abs((_S823.y))) > 1.57079637050628662f;
                }
                if(ok_2)
                {
                    int3  _S826 = make_int3 (int(0));
                    float3  _S827 = make_float3 ((float)_S826.x, (float)_S826.y, (float)_S826.z);
                    ok_2 = false;
                    mid_2 = _S827;
                    break;
                }
                float lat_24 = _S823.y;
                float cl_24 = (F32_cos((lat_24)));
                float3  _S828 = make_float3 (cl_24 * (F32_sin((_S825))), (F32_sin((lat_24))), cl_24 * (F32_cos((_S825))));
                ok_2 = true;
                mid_2 = _S828;
                break;
            }
            float2  uv_u_24;
            bool _S829 = undistort_point_2(_S823, dist_coeffs_17, int(8), &uv_u_24);
            if(!_S829)
            {
                int3  _S830 = make_int3 (int(0));
                float3  _S831 = make_float3 ((float)_S830.x, (float)_S830.y, (float)_S830.z);
                ok_2 = false;
                mid_2 = _S831;
                break;
            }
            float2  _S832 = uv_u_24;
            if(camera_model_6 == int(1))
            {
                float r_61 = length_0(_S832);
                if(r_61 >= 3.14159274101257324f)
                {
                    int3  _S833 = make_int3 (int(0));
                    float3  _S834 = make_float3 ((float)_S833.x, (float)_S833.y, (float)_S833.z);
                    ok_2 = false;
                    mid_2 = _S834;
                    break;
                }
                if(r_61 < 0.00100000004749745f)
                {
                    s_5 = 1.0f - r_61 * r_61 / 6.0f;
                }
                else
                {
                    s_5 = (F32_sin((r_61))) / r_61;
                }
                mid_2 = make_float3 ((_S832 * make_float2 (s_5)).x, (_S832 * make_float2 (s_5)).y, (F32_cos((r_61))));
            }
            else
            {
                if(camera_model_6 == int(2))
                {
                    float r_62 = length_0(_S832);
                    if(r_62 >= 2.0f)
                    {
                        int3  _S835 = make_int3 (int(0));
                        float3  _S836 = make_float3 ((float)_S835.x, (float)_S835.y, (float)_S835.z);
                        ok_2 = false;
                        mid_2 = _S836;
                        break;
                    }
                    mid_2 = make_float3 ((_S832 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_62 * r_62)))))))).x, (_S832 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_62 * r_62)))))))).y, 1.0f - 0.5f * r_62 * r_62);
                }
                else
                {
                    mid_2 = make_float3 (_S832.x, _S832.y, 1.0f);
                }
            }
            float3  _S837 = normalize_0(mid_2);
            ok_2 = true;
            mid_2 = _S837;
            break;
        }
    }
    else
    {
        ok_2 = false;
    }
    float3  along_9 = r_50[int(2)] - r_50[int(1)];
    float3  _S838 = cross_0(r_50[int(1)], along_9);
    n_2[int(1)] = _S838;
    float3  chord_9 = normalize_0(r_50[int(1)] + r_50[int(2)]);
    if((dot_1(_S838, mid_2)) < 0.0f)
    {
        n_2[int(1)] = cross_0(mid_2 + (mid_2 - chord_9), along_9);
    }
    if(ok_2)
    {
        float2  _S839 = (make_float2 (0.5f) * (hi_2 + _S754) - _S748) / _S749;
        for(;;)
        {
            if(_S751)
            {
                float3  _S840 = make_float3 (0.0f, 0.0f, 1.0f);
                ok_2 = true;
                mid_2 = _S840;
                break;
            }
            if(camera_model_6 == int(3))
            {
                float _S841 = _S839.x;
                if((F32_abs((_S841))) > 3.14159274101257324f)
                {
                    ok_2 = true;
                }
                else
                {
                    ok_2 = (F32_abs((_S839.y))) > 1.57079637050628662f;
                }
                if(ok_2)
                {
                    int3  _S842 = make_int3 (int(0));
                    float3  _S843 = make_float3 ((float)_S842.x, (float)_S842.y, (float)_S842.z);
                    ok_2 = false;
                    mid_2 = _S843;
                    break;
                }
                float lat_25 = _S839.y;
                float cl_25 = (F32_cos((lat_25)));
                float3  _S844 = make_float3 (cl_25 * (F32_sin((_S841))), (F32_sin((lat_25))), cl_25 * (F32_cos((_S841))));
                ok_2 = true;
                mid_2 = _S844;
                break;
            }
            float2  uv_u_25;
            bool _S845 = undistort_point_2(_S839, dist_coeffs_17, int(8), &uv_u_25);
            if(!_S845)
            {
                int3  _S846 = make_int3 (int(0));
                float3  _S847 = make_float3 ((float)_S846.x, (float)_S846.y, (float)_S846.z);
                ok_2 = false;
                mid_2 = _S847;
                break;
            }
            float2  _S848 = uv_u_25;
            if(camera_model_6 == int(1))
            {
                float r_63 = length_0(_S848);
                if(r_63 >= 3.14159274101257324f)
                {
                    int3  _S849 = make_int3 (int(0));
                    float3  _S850 = make_float3 ((float)_S849.x, (float)_S849.y, (float)_S849.z);
                    ok_2 = false;
                    mid_2 = _S850;
                    break;
                }
                if(r_63 < 0.00100000004749745f)
                {
                    s_5 = 1.0f - r_63 * r_63 / 6.0f;
                }
                else
                {
                    s_5 = (F32_sin((r_63))) / r_63;
                }
                mid_2 = make_float3 ((_S848 * make_float2 (s_5)).x, (_S848 * make_float2 (s_5)).y, (F32_cos((r_63))));
            }
            else
            {
                if(camera_model_6 == int(2))
                {
                    float r_64 = length_0(_S848);
                    if(r_64 >= 2.0f)
                    {
                        int3  _S851 = make_int3 (int(0));
                        float3  _S852 = make_float3 ((float)_S851.x, (float)_S851.y, (float)_S851.z);
                        ok_2 = false;
                        mid_2 = _S852;
                        break;
                    }
                    mid_2 = make_float3 ((_S848 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_64 * r_64)))))))).x, (_S848 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_64 * r_64)))))))).y, 1.0f - 0.5f * r_64 * r_64);
                }
                else
                {
                    mid_2 = make_float3 (_S848.x, _S848.y, 1.0f);
                }
            }
            float3  _S853 = normalize_0(mid_2);
            ok_2 = true;
            mid_2 = _S853;
            break;
        }
    }
    else
    {
        ok_2 = false;
    }
    float3  along_10 = r_50[int(3)] - r_50[int(2)];
    float3  _S854 = cross_0(r_50[int(2)], along_10);
    n_2[int(2)] = _S854;
    float3  chord_10 = normalize_0(r_50[int(2)] + r_50[int(3)]);
    if((dot_1(_S854, mid_2)) < 0.0f)
    {
        n_2[int(2)] = cross_0(mid_2 + (mid_2 - chord_10), along_10);
    }
    if(ok_2)
    {
        float2  _S855 = (make_float2 (0.5f) * (_S754 + lo_2) - _S748) / _S749;
        for(;;)
        {
            if(_S751)
            {
                float3  _S856 = make_float3 (0.0f, 0.0f, 1.0f);
                ok_2 = true;
                mid_2 = _S856;
                break;
            }
            if(camera_model_6 == int(3))
            {
                float _S857 = _S855.x;
                if((F32_abs((_S857))) > 3.14159274101257324f)
                {
                    ok_2 = true;
                }
                else
                {
                    ok_2 = (F32_abs((_S855.y))) > 1.57079637050628662f;
                }
                if(ok_2)
                {
                    int3  _S858 = make_int3 (int(0));
                    float3  _S859 = make_float3 ((float)_S858.x, (float)_S858.y, (float)_S858.z);
                    ok_2 = false;
                    mid_2 = _S859;
                    break;
                }
                float lat_26 = _S855.y;
                float cl_26 = (F32_cos((lat_26)));
                float3  _S860 = make_float3 (cl_26 * (F32_sin((_S857))), (F32_sin((lat_26))), cl_26 * (F32_cos((_S857))));
                ok_2 = true;
                mid_2 = _S860;
                break;
            }
            float2  uv_u_26;
            bool _S861 = undistort_point_2(_S855, dist_coeffs_17, int(8), &uv_u_26);
            if(!_S861)
            {
                int3  _S862 = make_int3 (int(0));
                float3  _S863 = make_float3 ((float)_S862.x, (float)_S862.y, (float)_S862.z);
                ok_2 = false;
                mid_2 = _S863;
                break;
            }
            float2  _S864 = uv_u_26;
            if(camera_model_6 == int(1))
            {
                float r_65 = length_0(_S864);
                if(r_65 >= 3.14159274101257324f)
                {
                    int3  _S865 = make_int3 (int(0));
                    float3  _S866 = make_float3 ((float)_S865.x, (float)_S865.y, (float)_S865.z);
                    ok_2 = false;
                    mid_2 = _S866;
                    break;
                }
                if(r_65 < 0.00100000004749745f)
                {
                    s_5 = 1.0f - r_65 * r_65 / 6.0f;
                }
                else
                {
                    s_5 = (F32_sin((r_65))) / r_65;
                }
                mid_2 = make_float3 ((_S864 * make_float2 (s_5)).x, (_S864 * make_float2 (s_5)).y, (F32_cos((r_65))));
            }
            else
            {
                if(camera_model_6 == int(2))
                {
                    float r_66 = length_0(_S864);
                    if(r_66 >= 2.0f)
                    {
                        int3  _S867 = make_int3 (int(0));
                        float3  _S868 = make_float3 ((float)_S867.x, (float)_S867.y, (float)_S867.z);
                        ok_2 = false;
                        mid_2 = _S868;
                        break;
                    }
                    mid_2 = make_float3 ((_S864 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_66 * r_66)))))))).x, (_S864 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_66 * r_66)))))))).y, 1.0f - 0.5f * r_66 * r_66);
                }
                else
                {
                    mid_2 = make_float3 (_S864.x, _S864.y, 1.0f);
                }
            }
            float3  _S869 = normalize_0(mid_2);
            ok_2 = true;
            mid_2 = _S869;
            break;
        }
    }
    else
    {
        ok_2 = false;
    }
    float3  along_11 = *_S750 - r_50[int(3)];
    float3  _S870 = cross_0(r_50[int(3)], along_11);
    n_2[int(3)] = _S870;
    float3  chord_11 = normalize_0(r_50[int(3)] + *_S750);
    if((dot_1(_S870, mid_2)) < 0.0f)
    {
        n_2[int(3)] = cross_0(mid_2 + (mid_2 - chord_11), along_11);
    }
    if(!ok_2)
    {
        return false;
    }
    FixedArray<float3 , 4>  q_8;
    float3  x_24 = cross_0(n_2[int(3)], n_2[int(0)]);
    float xx_8 = dot_1(x_24, x_24);
    if(xx_8 > 9.99999968265522539e-21f)
    {
        float _S871 = (F32_rsqrt((xx_8)));
        if((dot_1(x_24, *_S750)) < 0.0f)
        {
            s_5 = -1.0f;
        }
        else
        {
            s_5 = 1.0f;
        }
        mid_2 = x_24 * make_float3 (_S871 * s_5);
    }
    else
    {
        mid_2 = *_S750;
    }
    q_8[int(0)] = mid_2;
    float3  x_25 = cross_0(n_2[int(0)], n_2[int(1)]);
    float xx_9 = dot_1(x_25, x_25);
    if(xx_9 > 9.99999968265522539e-21f)
    {
        float _S872 = (F32_rsqrt((xx_9)));
        if((dot_1(x_25, r_50[int(1)])) < 0.0f)
        {
            s_5 = -1.0f;
        }
        else
        {
            s_5 = 1.0f;
        }
        mid_2 = x_25 * make_float3 (_S872 * s_5);
    }
    else
    {
        mid_2 = r_50[int(1)];
    }
    q_8[int(1)] = mid_2;
    float3  x_26 = cross_0(n_2[int(1)], n_2[int(2)]);
    float xx_10 = dot_1(x_26, x_26);
    if(xx_10 > 9.99999968265522539e-21f)
    {
        float _S873 = (F32_rsqrt((xx_10)));
        if((dot_1(x_26, r_50[int(2)])) < 0.0f)
        {
            s_5 = -1.0f;
        }
        else
        {
            s_5 = 1.0f;
        }
        mid_2 = x_26 * make_float3 (_S873 * s_5);
    }
    else
    {
        mid_2 = r_50[int(2)];
    }
    q_8[int(2)] = mid_2;
    float3  x_27 = cross_0(n_2[int(2)], n_2[int(3)]);
    float xx_11 = dot_1(x_27, x_27);
    if(xx_11 > 9.99999968265522539e-21f)
    {
        float _S874 = (F32_rsqrt((xx_11)));
        if((dot_1(x_27, r_50[int(3)])) < 0.0f)
        {
            s_5 = -1.0f;
        }
        else
        {
            s_5 = 1.0f;
        }
        mid_2 = x_27 * make_float3 (_S874 * s_5);
    }
    else
    {
        mid_2 = r_50[int(3)];
    }
    q_8[int(3)] = mid_2;
    *q0_2 = q_8[int(0)];
    *q1_2 = q_8[int(1)];
    *q2_2 = q_8[int(2)];
    *q3_2 = q_8[int(3)];
    return true;
}

inline __device__ bool pixel_rect_quad_3(int camera_model_7, float4  intrins_11, FixedArray<float, 58>  * dist_coeffs_18, float2  lo_3, float2  hi_3, float3  * q0_3, float3  * q1_3, float3  * q2_3, float3  * q3_3)
{
    bool ok_3;
    float s_6;
    float2  _S875;
    float2  _S876;
    float3  * _S877;
    bool _S878;
    float3  _S879 = make_float3 (0.0f);
    *q0_3 = _S879;
    *q1_3 = _S879;
    *q2_3 = *q0_3;
    *q3_3 = *q0_3;
    float2  _S880 = make_float2 (hi_3.x, lo_3.y);
    float2  _S881 = make_float2 (lo_3.x, hi_3.y);
    FixedArray<float3 , 4>  r_67;
    FixedArray<float3 , 4>  n_3;
    for(;;)
    {
        float2  _S882 = float2 {intrins_11.z, intrins_11.w};
        _S875 = _S882;
        float2  _S883 = lo_3 - _S882;
        float2  _S884 = float2 {intrins_11.x, intrins_11.y};
        _S876 = _S884;
        float2  _S885 = _S883 / _S884;
        _S877 = &r_67[int(0)];
        for(;;)
        {
            bool _S886 = camera_model_7 == int(4);
            _S878 = _S886;
            if(_S886)
            {
                r_67[int(0)] = make_float3 (0.0f, 0.0f, 1.0f);
                ok_3 = true;
                break;
            }
            if(camera_model_7 == int(3))
            {
                float _S887 = _S885.x;
                if((F32_abs((_S887))) > 3.14159274101257324f)
                {
                    ok_3 = true;
                }
                else
                {
                    ok_3 = (F32_abs((_S885.y))) > 1.57079637050628662f;
                }
                if(ok_3)
                {
                    int3  _S888 = make_int3 (int(0));
                    float3  _S889 = make_float3 ((float)_S888.x, (float)_S888.y, (float)_S888.z);
                    r_67[int(0)] = _S889;
                    ok_3 = false;
                    break;
                }
                float lat_27 = _S885.y;
                float cl_27 = (F32_cos((lat_27)));
                r_67[int(0)] = make_float3 (cl_27 * (F32_sin((_S887))), (F32_sin((lat_27))), cl_27 * (F32_cos((_S887))));
                ok_3 = true;
                break;
            }
            float2  uv_u_27;
            bool _S890 = undistort_point_3(_S885, dist_coeffs_18, int(8), &uv_u_27);
            if(!_S890)
            {
                int3  _S891 = make_int3 (int(0));
                float3  _S892 = make_float3 ((float)_S891.x, (float)_S891.y, (float)_S891.z);
                r_67[int(0)] = _S892;
                ok_3 = false;
                break;
            }
            float2  _S893 = uv_u_27;
            if(camera_model_7 == int(1))
            {
                float r_68 = length_0(_S893);
                if(r_68 >= 3.14159274101257324f)
                {
                    int3  _S894 = make_int3 (int(0));
                    float3  _S895 = make_float3 ((float)_S894.x, (float)_S894.y, (float)_S894.z);
                    r_67[int(0)] = _S895;
                    ok_3 = false;
                    break;
                }
                if(r_68 < 0.00100000004749745f)
                {
                    s_6 = 1.0f - r_68 * r_68 / 6.0f;
                }
                else
                {
                    s_6 = (F32_sin((r_68))) / r_68;
                }
                r_67[int(0)] = make_float3 ((_S893 * make_float2 (s_6)).x, (_S893 * make_float2 (s_6)).y, (F32_cos((r_68))));
            }
            else
            {
                if(camera_model_7 == int(2))
                {
                    float r_69 = length_0(_S893);
                    if(r_69 >= 2.0f)
                    {
                        int3  _S896 = make_int3 (int(0));
                        float3  _S897 = make_float3 ((float)_S896.x, (float)_S896.y, (float)_S896.z);
                        r_67[int(0)] = _S897;
                        ok_3 = false;
                        break;
                    }
                    r_67[int(0)] = make_float3 ((_S893 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_69 * r_69)))))))).x, (_S893 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_69 * r_69)))))))).y, 1.0f - 0.5f * r_69 * r_69);
                }
                else
                {
                    r_67[int(0)] = make_float3 (_S893.x, _S893.y, 1.0f);
                }
            }
            r_67[int(0)] = normalize_0(r_67[int(0)]);
            ok_3 = true;
            break;
        }
        if(ok_3)
        {
            float2  _S898 = (_S880 - _S882) / _S884;
            for(;;)
            {
                if(_S878)
                {
                    r_67[int(1)] = make_float3 (0.0f, 0.0f, 1.0f);
                    ok_3 = true;
                    break;
                }
                if(camera_model_7 == int(3))
                {
                    float _S899 = _S898.x;
                    if((F32_abs((_S899))) > 3.14159274101257324f)
                    {
                        ok_3 = true;
                    }
                    else
                    {
                        ok_3 = (F32_abs((_S898.y))) > 1.57079637050628662f;
                    }
                    if(ok_3)
                    {
                        int3  _S900 = make_int3 (int(0));
                        float3  _S901 = make_float3 ((float)_S900.x, (float)_S900.y, (float)_S900.z);
                        r_67[int(1)] = _S901;
                        ok_3 = false;
                        break;
                    }
                    float lat_28 = _S898.y;
                    float cl_28 = (F32_cos((lat_28)));
                    r_67[int(1)] = make_float3 (cl_28 * (F32_sin((_S899))), (F32_sin((lat_28))), cl_28 * (F32_cos((_S899))));
                    ok_3 = true;
                    break;
                }
                float2  uv_u_28;
                bool _S902 = undistort_point_3(_S898, dist_coeffs_18, int(8), &uv_u_28);
                if(!_S902)
                {
                    int3  _S903 = make_int3 (int(0));
                    float3  _S904 = make_float3 ((float)_S903.x, (float)_S903.y, (float)_S903.z);
                    r_67[int(1)] = _S904;
                    ok_3 = false;
                    break;
                }
                float2  _S905 = uv_u_28;
                if(camera_model_7 == int(1))
                {
                    float r_70 = length_0(_S905);
                    if(r_70 >= 3.14159274101257324f)
                    {
                        int3  _S906 = make_int3 (int(0));
                        float3  _S907 = make_float3 ((float)_S906.x, (float)_S906.y, (float)_S906.z);
                        r_67[int(1)] = _S907;
                        ok_3 = false;
                        break;
                    }
                    if(r_70 < 0.00100000004749745f)
                    {
                        s_6 = 1.0f - r_70 * r_70 / 6.0f;
                    }
                    else
                    {
                        s_6 = (F32_sin((r_70))) / r_70;
                    }
                    r_67[int(1)] = make_float3 ((_S905 * make_float2 (s_6)).x, (_S905 * make_float2 (s_6)).y, (F32_cos((r_70))));
                }
                else
                {
                    if(camera_model_7 == int(2))
                    {
                        float r_71 = length_0(_S905);
                        if(r_71 >= 2.0f)
                        {
                            int3  _S908 = make_int3 (int(0));
                            float3  _S909 = make_float3 ((float)_S908.x, (float)_S908.y, (float)_S908.z);
                            r_67[int(1)] = _S909;
                            ok_3 = false;
                            break;
                        }
                        r_67[int(1)] = make_float3 ((_S905 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_71 * r_71)))))))).x, (_S905 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_71 * r_71)))))))).y, 1.0f - 0.5f * r_71 * r_71);
                    }
                    else
                    {
                        r_67[int(1)] = make_float3 (_S905.x, _S905.y, 1.0f);
                    }
                }
                r_67[int(1)] = normalize_0(r_67[int(1)]);
                ok_3 = true;
                break;
            }
        }
        else
        {
            ok_3 = false;
        }
        if(ok_3)
        {
            float2  _S910 = (hi_3 - _S882) / _S884;
            for(;;)
            {
                if(_S878)
                {
                    r_67[int(2)] = make_float3 (0.0f, 0.0f, 1.0f);
                    ok_3 = true;
                    break;
                }
                if(camera_model_7 == int(3))
                {
                    float _S911 = _S910.x;
                    if((F32_abs((_S911))) > 3.14159274101257324f)
                    {
                        ok_3 = true;
                    }
                    else
                    {
                        ok_3 = (F32_abs((_S910.y))) > 1.57079637050628662f;
                    }
                    if(ok_3)
                    {
                        int3  _S912 = make_int3 (int(0));
                        float3  _S913 = make_float3 ((float)_S912.x, (float)_S912.y, (float)_S912.z);
                        r_67[int(2)] = _S913;
                        ok_3 = false;
                        break;
                    }
                    float lat_29 = _S910.y;
                    float cl_29 = (F32_cos((lat_29)));
                    r_67[int(2)] = make_float3 (cl_29 * (F32_sin((_S911))), (F32_sin((lat_29))), cl_29 * (F32_cos((_S911))));
                    ok_3 = true;
                    break;
                }
                float2  uv_u_29;
                bool _S914 = undistort_point_3(_S910, dist_coeffs_18, int(8), &uv_u_29);
                if(!_S914)
                {
                    int3  _S915 = make_int3 (int(0));
                    float3  _S916 = make_float3 ((float)_S915.x, (float)_S915.y, (float)_S915.z);
                    r_67[int(2)] = _S916;
                    ok_3 = false;
                    break;
                }
                float2  _S917 = uv_u_29;
                if(camera_model_7 == int(1))
                {
                    float r_72 = length_0(_S917);
                    if(r_72 >= 3.14159274101257324f)
                    {
                        int3  _S918 = make_int3 (int(0));
                        float3  _S919 = make_float3 ((float)_S918.x, (float)_S918.y, (float)_S918.z);
                        r_67[int(2)] = _S919;
                        ok_3 = false;
                        break;
                    }
                    if(r_72 < 0.00100000004749745f)
                    {
                        s_6 = 1.0f - r_72 * r_72 / 6.0f;
                    }
                    else
                    {
                        s_6 = (F32_sin((r_72))) / r_72;
                    }
                    r_67[int(2)] = make_float3 ((_S917 * make_float2 (s_6)).x, (_S917 * make_float2 (s_6)).y, (F32_cos((r_72))));
                }
                else
                {
                    if(camera_model_7 == int(2))
                    {
                        float r_73 = length_0(_S917);
                        if(r_73 >= 2.0f)
                        {
                            int3  _S920 = make_int3 (int(0));
                            float3  _S921 = make_float3 ((float)_S920.x, (float)_S920.y, (float)_S920.z);
                            r_67[int(2)] = _S921;
                            ok_3 = false;
                            break;
                        }
                        r_67[int(2)] = make_float3 ((_S917 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_73 * r_73)))))))).x, (_S917 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_73 * r_73)))))))).y, 1.0f - 0.5f * r_73 * r_73);
                    }
                    else
                    {
                        r_67[int(2)] = make_float3 (_S917.x, _S917.y, 1.0f);
                    }
                }
                r_67[int(2)] = normalize_0(r_67[int(2)]);
                ok_3 = true;
                break;
            }
        }
        else
        {
            ok_3 = false;
        }
        if(ok_3)
        {
            float2  _S922 = (_S881 - _S882) / _S884;
            for(;;)
            {
                if(_S878)
                {
                    r_67[int(3)] = make_float3 (0.0f, 0.0f, 1.0f);
                    ok_3 = true;
                    break;
                }
                if(camera_model_7 == int(3))
                {
                    float _S923 = _S922.x;
                    if((F32_abs((_S923))) > 3.14159274101257324f)
                    {
                        ok_3 = true;
                    }
                    else
                    {
                        ok_3 = (F32_abs((_S922.y))) > 1.57079637050628662f;
                    }
                    if(ok_3)
                    {
                        int3  _S924 = make_int3 (int(0));
                        float3  _S925 = make_float3 ((float)_S924.x, (float)_S924.y, (float)_S924.z);
                        r_67[int(3)] = _S925;
                        ok_3 = false;
                        break;
                    }
                    float lat_30 = _S922.y;
                    float cl_30 = (F32_cos((lat_30)));
                    r_67[int(3)] = make_float3 (cl_30 * (F32_sin((_S923))), (F32_sin((lat_30))), cl_30 * (F32_cos((_S923))));
                    ok_3 = true;
                    break;
                }
                float2  uv_u_30;
                bool _S926 = undistort_point_3(_S922, dist_coeffs_18, int(8), &uv_u_30);
                if(!_S926)
                {
                    int3  _S927 = make_int3 (int(0));
                    float3  _S928 = make_float3 ((float)_S927.x, (float)_S927.y, (float)_S927.z);
                    r_67[int(3)] = _S928;
                    ok_3 = false;
                    break;
                }
                float2  _S929 = uv_u_30;
                if(camera_model_7 == int(1))
                {
                    float r_74 = length_0(_S929);
                    if(r_74 >= 3.14159274101257324f)
                    {
                        int3  _S930 = make_int3 (int(0));
                        float3  _S931 = make_float3 ((float)_S930.x, (float)_S930.y, (float)_S930.z);
                        r_67[int(3)] = _S931;
                        ok_3 = false;
                        break;
                    }
                    if(r_74 < 0.00100000004749745f)
                    {
                        s_6 = 1.0f - r_74 * r_74 / 6.0f;
                    }
                    else
                    {
                        s_6 = (F32_sin((r_74))) / r_74;
                    }
                    r_67[int(3)] = make_float3 ((_S929 * make_float2 (s_6)).x, (_S929 * make_float2 (s_6)).y, (F32_cos((r_74))));
                }
                else
                {
                    if(camera_model_7 == int(2))
                    {
                        float r_75 = length_0(_S929);
                        if(r_75 >= 2.0f)
                        {
                            int3  _S932 = make_int3 (int(0));
                            float3  _S933 = make_float3 ((float)_S932.x, (float)_S932.y, (float)_S932.z);
                            r_67[int(3)] = _S933;
                            ok_3 = false;
                            break;
                        }
                        r_67[int(3)] = make_float3 ((_S929 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_75 * r_75)))))))).x, (_S929 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_75 * r_75)))))))).y, 1.0f - 0.5f * r_75 * r_75);
                    }
                    else
                    {
                        r_67[int(3)] = make_float3 (_S929.x, _S929.y, 1.0f);
                    }
                }
                r_67[int(3)] = normalize_0(r_67[int(3)]);
                ok_3 = true;
                break;
            }
        }
        else
        {
            ok_3 = false;
        }
        break;
    }
    if(ok_3)
    {
        ok_3 = (dot_1(*_S877, r_67[int(2)])) > 0.5f;
    }
    else
    {
        ok_3 = false;
    }
    if(ok_3)
    {
        ok_3 = (dot_1(r_67[int(1)], r_67[int(3)])) > 0.5f;
    }
    else
    {
        ok_3 = false;
    }
    float3  mid_3;
    if(ok_3)
    {
        float2  _S934 = (make_float2 (0.5f) * (lo_3 + _S880) - _S875) / _S876;
        for(;;)
        {
            if(_S878)
            {
                float3  _S935 = make_float3 (0.0f, 0.0f, 1.0f);
                ok_3 = true;
                mid_3 = _S935;
                break;
            }
            if(camera_model_7 == int(3))
            {
                float _S936 = _S934.x;
                if((F32_abs((_S936))) > 3.14159274101257324f)
                {
                    ok_3 = true;
                }
                else
                {
                    ok_3 = (F32_abs((_S934.y))) > 1.57079637050628662f;
                }
                if(ok_3)
                {
                    int3  _S937 = make_int3 (int(0));
                    float3  _S938 = make_float3 ((float)_S937.x, (float)_S937.y, (float)_S937.z);
                    ok_3 = false;
                    mid_3 = _S938;
                    break;
                }
                float lat_31 = _S934.y;
                float cl_31 = (F32_cos((lat_31)));
                float3  _S939 = make_float3 (cl_31 * (F32_sin((_S936))), (F32_sin((lat_31))), cl_31 * (F32_cos((_S936))));
                ok_3 = true;
                mid_3 = _S939;
                break;
            }
            float2  uv_u_31;
            bool _S940 = undistort_point_3(_S934, dist_coeffs_18, int(8), &uv_u_31);
            if(!_S940)
            {
                int3  _S941 = make_int3 (int(0));
                float3  _S942 = make_float3 ((float)_S941.x, (float)_S941.y, (float)_S941.z);
                ok_3 = false;
                mid_3 = _S942;
                break;
            }
            float2  _S943 = uv_u_31;
            if(camera_model_7 == int(1))
            {
                float r_76 = length_0(_S943);
                if(r_76 >= 3.14159274101257324f)
                {
                    int3  _S944 = make_int3 (int(0));
                    float3  _S945 = make_float3 ((float)_S944.x, (float)_S944.y, (float)_S944.z);
                    ok_3 = false;
                    mid_3 = _S945;
                    break;
                }
                if(r_76 < 0.00100000004749745f)
                {
                    s_6 = 1.0f - r_76 * r_76 / 6.0f;
                }
                else
                {
                    s_6 = (F32_sin((r_76))) / r_76;
                }
                mid_3 = make_float3 ((_S943 * make_float2 (s_6)).x, (_S943 * make_float2 (s_6)).y, (F32_cos((r_76))));
            }
            else
            {
                if(camera_model_7 == int(2))
                {
                    float r_77 = length_0(_S943);
                    if(r_77 >= 2.0f)
                    {
                        int3  _S946 = make_int3 (int(0));
                        float3  _S947 = make_float3 ((float)_S946.x, (float)_S946.y, (float)_S946.z);
                        ok_3 = false;
                        mid_3 = _S947;
                        break;
                    }
                    mid_3 = make_float3 ((_S943 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_77 * r_77)))))))).x, (_S943 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_77 * r_77)))))))).y, 1.0f - 0.5f * r_77 * r_77);
                }
                else
                {
                    mid_3 = make_float3 (_S943.x, _S943.y, 1.0f);
                }
            }
            float3  _S948 = normalize_0(mid_3);
            ok_3 = true;
            mid_3 = _S948;
            break;
        }
    }
    else
    {
        ok_3 = false;
    }
    float3  along_12 = r_67[int(1)] - *_S877;
    float3  _S949 = cross_0(*_S877, along_12);
    n_3[int(0)] = _S949;
    float3  chord_12 = normalize_0(*_S877 + r_67[int(1)]);
    if((dot_1(_S949, mid_3)) < 0.0f)
    {
        n_3[int(0)] = cross_0(mid_3 + (mid_3 - chord_12), along_12);
    }
    if(ok_3)
    {
        float2  _S950 = (make_float2 (0.5f) * (_S880 + hi_3) - _S875) / _S876;
        for(;;)
        {
            if(_S878)
            {
                float3  _S951 = make_float3 (0.0f, 0.0f, 1.0f);
                ok_3 = true;
                mid_3 = _S951;
                break;
            }
            if(camera_model_7 == int(3))
            {
                float _S952 = _S950.x;
                if((F32_abs((_S952))) > 3.14159274101257324f)
                {
                    ok_3 = true;
                }
                else
                {
                    ok_3 = (F32_abs((_S950.y))) > 1.57079637050628662f;
                }
                if(ok_3)
                {
                    int3  _S953 = make_int3 (int(0));
                    float3  _S954 = make_float3 ((float)_S953.x, (float)_S953.y, (float)_S953.z);
                    ok_3 = false;
                    mid_3 = _S954;
                    break;
                }
                float lat_32 = _S950.y;
                float cl_32 = (F32_cos((lat_32)));
                float3  _S955 = make_float3 (cl_32 * (F32_sin((_S952))), (F32_sin((lat_32))), cl_32 * (F32_cos((_S952))));
                ok_3 = true;
                mid_3 = _S955;
                break;
            }
            float2  uv_u_32;
            bool _S956 = undistort_point_3(_S950, dist_coeffs_18, int(8), &uv_u_32);
            if(!_S956)
            {
                int3  _S957 = make_int3 (int(0));
                float3  _S958 = make_float3 ((float)_S957.x, (float)_S957.y, (float)_S957.z);
                ok_3 = false;
                mid_3 = _S958;
                break;
            }
            float2  _S959 = uv_u_32;
            if(camera_model_7 == int(1))
            {
                float r_78 = length_0(_S959);
                if(r_78 >= 3.14159274101257324f)
                {
                    int3  _S960 = make_int3 (int(0));
                    float3  _S961 = make_float3 ((float)_S960.x, (float)_S960.y, (float)_S960.z);
                    ok_3 = false;
                    mid_3 = _S961;
                    break;
                }
                if(r_78 < 0.00100000004749745f)
                {
                    s_6 = 1.0f - r_78 * r_78 / 6.0f;
                }
                else
                {
                    s_6 = (F32_sin((r_78))) / r_78;
                }
                mid_3 = make_float3 ((_S959 * make_float2 (s_6)).x, (_S959 * make_float2 (s_6)).y, (F32_cos((r_78))));
            }
            else
            {
                if(camera_model_7 == int(2))
                {
                    float r_79 = length_0(_S959);
                    if(r_79 >= 2.0f)
                    {
                        int3  _S962 = make_int3 (int(0));
                        float3  _S963 = make_float3 ((float)_S962.x, (float)_S962.y, (float)_S962.z);
                        ok_3 = false;
                        mid_3 = _S963;
                        break;
                    }
                    mid_3 = make_float3 ((_S959 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_79 * r_79)))))))).x, (_S959 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_79 * r_79)))))))).y, 1.0f - 0.5f * r_79 * r_79);
                }
                else
                {
                    mid_3 = make_float3 (_S959.x, _S959.y, 1.0f);
                }
            }
            float3  _S964 = normalize_0(mid_3);
            ok_3 = true;
            mid_3 = _S964;
            break;
        }
    }
    else
    {
        ok_3 = false;
    }
    float3  along_13 = r_67[int(2)] - r_67[int(1)];
    float3  _S965 = cross_0(r_67[int(1)], along_13);
    n_3[int(1)] = _S965;
    float3  chord_13 = normalize_0(r_67[int(1)] + r_67[int(2)]);
    if((dot_1(_S965, mid_3)) < 0.0f)
    {
        n_3[int(1)] = cross_0(mid_3 + (mid_3 - chord_13), along_13);
    }
    if(ok_3)
    {
        float2  _S966 = (make_float2 (0.5f) * (hi_3 + _S881) - _S875) / _S876;
        for(;;)
        {
            if(_S878)
            {
                float3  _S967 = make_float3 (0.0f, 0.0f, 1.0f);
                ok_3 = true;
                mid_3 = _S967;
                break;
            }
            if(camera_model_7 == int(3))
            {
                float _S968 = _S966.x;
                if((F32_abs((_S968))) > 3.14159274101257324f)
                {
                    ok_3 = true;
                }
                else
                {
                    ok_3 = (F32_abs((_S966.y))) > 1.57079637050628662f;
                }
                if(ok_3)
                {
                    int3  _S969 = make_int3 (int(0));
                    float3  _S970 = make_float3 ((float)_S969.x, (float)_S969.y, (float)_S969.z);
                    ok_3 = false;
                    mid_3 = _S970;
                    break;
                }
                float lat_33 = _S966.y;
                float cl_33 = (F32_cos((lat_33)));
                float3  _S971 = make_float3 (cl_33 * (F32_sin((_S968))), (F32_sin((lat_33))), cl_33 * (F32_cos((_S968))));
                ok_3 = true;
                mid_3 = _S971;
                break;
            }
            float2  uv_u_33;
            bool _S972 = undistort_point_3(_S966, dist_coeffs_18, int(8), &uv_u_33);
            if(!_S972)
            {
                int3  _S973 = make_int3 (int(0));
                float3  _S974 = make_float3 ((float)_S973.x, (float)_S973.y, (float)_S973.z);
                ok_3 = false;
                mid_3 = _S974;
                break;
            }
            float2  _S975 = uv_u_33;
            if(camera_model_7 == int(1))
            {
                float r_80 = length_0(_S975);
                if(r_80 >= 3.14159274101257324f)
                {
                    int3  _S976 = make_int3 (int(0));
                    float3  _S977 = make_float3 ((float)_S976.x, (float)_S976.y, (float)_S976.z);
                    ok_3 = false;
                    mid_3 = _S977;
                    break;
                }
                if(r_80 < 0.00100000004749745f)
                {
                    s_6 = 1.0f - r_80 * r_80 / 6.0f;
                }
                else
                {
                    s_6 = (F32_sin((r_80))) / r_80;
                }
                mid_3 = make_float3 ((_S975 * make_float2 (s_6)).x, (_S975 * make_float2 (s_6)).y, (F32_cos((r_80))));
            }
            else
            {
                if(camera_model_7 == int(2))
                {
                    float r_81 = length_0(_S975);
                    if(r_81 >= 2.0f)
                    {
                        int3  _S978 = make_int3 (int(0));
                        float3  _S979 = make_float3 ((float)_S978.x, (float)_S978.y, (float)_S978.z);
                        ok_3 = false;
                        mid_3 = _S979;
                        break;
                    }
                    mid_3 = make_float3 ((_S975 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_81 * r_81)))))))).x, (_S975 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_81 * r_81)))))))).y, 1.0f - 0.5f * r_81 * r_81);
                }
                else
                {
                    mid_3 = make_float3 (_S975.x, _S975.y, 1.0f);
                }
            }
            float3  _S980 = normalize_0(mid_3);
            ok_3 = true;
            mid_3 = _S980;
            break;
        }
    }
    else
    {
        ok_3 = false;
    }
    float3  along_14 = r_67[int(3)] - r_67[int(2)];
    float3  _S981 = cross_0(r_67[int(2)], along_14);
    n_3[int(2)] = _S981;
    float3  chord_14 = normalize_0(r_67[int(2)] + r_67[int(3)]);
    if((dot_1(_S981, mid_3)) < 0.0f)
    {
        n_3[int(2)] = cross_0(mid_3 + (mid_3 - chord_14), along_14);
    }
    if(ok_3)
    {
        float2  _S982 = (make_float2 (0.5f) * (_S881 + lo_3) - _S875) / _S876;
        for(;;)
        {
            if(_S878)
            {
                float3  _S983 = make_float3 (0.0f, 0.0f, 1.0f);
                ok_3 = true;
                mid_3 = _S983;
                break;
            }
            if(camera_model_7 == int(3))
            {
                float _S984 = _S982.x;
                if((F32_abs((_S984))) > 3.14159274101257324f)
                {
                    ok_3 = true;
                }
                else
                {
                    ok_3 = (F32_abs((_S982.y))) > 1.57079637050628662f;
                }
                if(ok_3)
                {
                    int3  _S985 = make_int3 (int(0));
                    float3  _S986 = make_float3 ((float)_S985.x, (float)_S985.y, (float)_S985.z);
                    ok_3 = false;
                    mid_3 = _S986;
                    break;
                }
                float lat_34 = _S982.y;
                float cl_34 = (F32_cos((lat_34)));
                float3  _S987 = make_float3 (cl_34 * (F32_sin((_S984))), (F32_sin((lat_34))), cl_34 * (F32_cos((_S984))));
                ok_3 = true;
                mid_3 = _S987;
                break;
            }
            float2  uv_u_34;
            bool _S988 = undistort_point_3(_S982, dist_coeffs_18, int(8), &uv_u_34);
            if(!_S988)
            {
                int3  _S989 = make_int3 (int(0));
                float3  _S990 = make_float3 ((float)_S989.x, (float)_S989.y, (float)_S989.z);
                ok_3 = false;
                mid_3 = _S990;
                break;
            }
            float2  _S991 = uv_u_34;
            if(camera_model_7 == int(1))
            {
                float r_82 = length_0(_S991);
                if(r_82 >= 3.14159274101257324f)
                {
                    int3  _S992 = make_int3 (int(0));
                    float3  _S993 = make_float3 ((float)_S992.x, (float)_S992.y, (float)_S992.z);
                    ok_3 = false;
                    mid_3 = _S993;
                    break;
                }
                if(r_82 < 0.00100000004749745f)
                {
                    s_6 = 1.0f - r_82 * r_82 / 6.0f;
                }
                else
                {
                    s_6 = (F32_sin((r_82))) / r_82;
                }
                mid_3 = make_float3 ((_S991 * make_float2 (s_6)).x, (_S991 * make_float2 (s_6)).y, (F32_cos((r_82))));
            }
            else
            {
                if(camera_model_7 == int(2))
                {
                    float r_83 = length_0(_S991);
                    if(r_83 >= 2.0f)
                    {
                        int3  _S994 = make_int3 (int(0));
                        float3  _S995 = make_float3 ((float)_S994.x, (float)_S994.y, (float)_S994.z);
                        ok_3 = false;
                        mid_3 = _S995;
                        break;
                    }
                    mid_3 = make_float3 ((_S991 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_83 * r_83)))))))).x, (_S991 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_83 * r_83)))))))).y, 1.0f - 0.5f * r_83 * r_83);
                }
                else
                {
                    mid_3 = make_float3 (_S991.x, _S991.y, 1.0f);
                }
            }
            float3  _S996 = normalize_0(mid_3);
            ok_3 = true;
            mid_3 = _S996;
            break;
        }
    }
    else
    {
        ok_3 = false;
    }
    float3  along_15 = *_S877 - r_67[int(3)];
    float3  _S997 = cross_0(r_67[int(3)], along_15);
    n_3[int(3)] = _S997;
    float3  chord_15 = normalize_0(r_67[int(3)] + *_S877);
    if((dot_1(_S997, mid_3)) < 0.0f)
    {
        n_3[int(3)] = cross_0(mid_3 + (mid_3 - chord_15), along_15);
    }
    if(!ok_3)
    {
        return false;
    }
    FixedArray<float3 , 4>  q_9;
    float3  x_28 = cross_0(n_3[int(3)], n_3[int(0)]);
    float xx_12 = dot_1(x_28, x_28);
    if(xx_12 > 9.99999968265522539e-21f)
    {
        float _S998 = (F32_rsqrt((xx_12)));
        if((dot_1(x_28, *_S877)) < 0.0f)
        {
            s_6 = -1.0f;
        }
        else
        {
            s_6 = 1.0f;
        }
        mid_3 = x_28 * make_float3 (_S998 * s_6);
    }
    else
    {
        mid_3 = *_S877;
    }
    q_9[int(0)] = mid_3;
    float3  x_29 = cross_0(n_3[int(0)], n_3[int(1)]);
    float xx_13 = dot_1(x_29, x_29);
    if(xx_13 > 9.99999968265522539e-21f)
    {
        float _S999 = (F32_rsqrt((xx_13)));
        if((dot_1(x_29, r_67[int(1)])) < 0.0f)
        {
            s_6 = -1.0f;
        }
        else
        {
            s_6 = 1.0f;
        }
        mid_3 = x_29 * make_float3 (_S999 * s_6);
    }
    else
    {
        mid_3 = r_67[int(1)];
    }
    q_9[int(1)] = mid_3;
    float3  x_30 = cross_0(n_3[int(1)], n_3[int(2)]);
    float xx_14 = dot_1(x_30, x_30);
    if(xx_14 > 9.99999968265522539e-21f)
    {
        float _S1000 = (F32_rsqrt((xx_14)));
        if((dot_1(x_30, r_67[int(2)])) < 0.0f)
        {
            s_6 = -1.0f;
        }
        else
        {
            s_6 = 1.0f;
        }
        mid_3 = x_30 * make_float3 (_S1000 * s_6);
    }
    else
    {
        mid_3 = r_67[int(2)];
    }
    q_9[int(2)] = mid_3;
    float3  x_31 = cross_0(n_3[int(2)], n_3[int(3)]);
    float xx_15 = dot_1(x_31, x_31);
    if(xx_15 > 9.99999968265522539e-21f)
    {
        float _S1001 = (F32_rsqrt((xx_15)));
        if((dot_1(x_31, r_67[int(3)])) < 0.0f)
        {
            s_6 = -1.0f;
        }
        else
        {
            s_6 = 1.0f;
        }
        mid_3 = x_31 * make_float3 (_S1001 * s_6);
    }
    else
    {
        mid_3 = r_67[int(3)];
    }
    q_9[int(3)] = mid_3;
    *q0_3 = q_9[int(0)];
    *q1_3 = q_9[int(1)];
    *q2_3 = q_9[int(2)];
    *q3_3 = q_9[int(3)];
    return true;
}

inline __device__ bool pixel_rect_quad_none(int camera_model_8, float4  intrins_12, FixedArray<float, 1>  dist_coeffs_19, float2  lo_4, float2  hi_4, float3  * q0_4, float3  * q1_4, float3  * q2_4, float3  * q3_4)
{
    FixedArray<float, 1>  _S1002 = dist_coeffs_19;
    bool _S1003 = pixel_rect_quad_0(camera_model_8, intrins_12, &_S1002, lo_4, hi_4, q0_4, q1_4, q2_4, q3_4);
    return _S1003;
}

inline __device__ bool is_valid_distortion_opencv(float2  uv_18, FixedArray<float, 4>  dist_coeffs_20)
{
    float2  _S1004 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1005;
    (&_S1005)->primal_0 = uv_18;
    (&_S1005)->differential_0 = _S1004;
    FixedArray<float, 4>  _S1006 = dist_coeffs_20;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1007 = s_fwd_DistOpenCV_distort_0(&_S1005, &_S1006);
    float2  _S1008 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1009;
    (&_S1009)->primal_0 = uv_18;
    (&_S1009)->differential_0 = _S1008;
    FixedArray<float, 4>  _S1010 = dist_coeffs_20;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1011 = s_fwd_DistOpenCV_distort_0(&_S1009, &_S1010);
    Matrix<float, 2, 2>  _S1012 = transpose_1(makeMatrix<float, 2, 2> (_S1007.differential_0, _S1011.differential_0));
    float _S1013 = (F32_min((determinant_0(_S1012)), ((F32_min((_S1012.rows[int(0)].x), (_S1012.rows[int(1)].y))))));
    bool _S1014;
    if(_S1013 > 0.25f)
    {
        _S1014 = _S1013 < 4.0f;
    }
    else
    {
        _S1014 = false;
    }
    if(_S1014)
    {
        FixedArray<float, 4>  _S1015 = dist_coeffs_20;
        float2  _S1016 = DistOpenCV_distort_0(uv_18, &_S1015);
        _S1014 = (dot_0(uv_18, _S1016)) >= 0.0f;
    }
    else
    {
        _S1014 = false;
    }
    return _S1014;
}

inline __device__ bool persp_proj_nav_opencv(float3  p_view_8, float4  intrins_13, FixedArray<float, 4>  dist_coeffs_21, float2  * uv_19)
{
    bool _S1017;
    for(;;)
    {
        float2  _S1018 = float2 {p_view_8.x, p_view_8.y};
        float _S1019 = p_view_8.z;
        float2  uv0_1 = _S1018 / make_float2 (_S1019);
        if(_S1019 < 0.0f)
        {
            _S1017 = true;
        }
        else
        {
            float2  _S1020 = make_float2 (1.0f, 0.0f);
            DiffPair_vectorx3Cfloatx2C2x3E_0 _S1021;
            (&_S1021)->primal_0 = uv0_1;
            (&_S1021)->differential_0 = _S1020;
            FixedArray<float, 4>  _S1022 = dist_coeffs_21;
            DiffPair_vectorx3Cfloatx2C2x3E_0 _S1023 = s_fwd_DistOpenCV_distort_0(&_S1021, &_S1022);
            float2  _S1024 = make_float2 (0.0f, 1.0f);
            DiffPair_vectorx3Cfloatx2C2x3E_0 _S1025;
            (&_S1025)->primal_0 = uv0_1;
            (&_S1025)->differential_0 = _S1024;
            FixedArray<float, 4>  _S1026 = dist_coeffs_21;
            DiffPair_vectorx3Cfloatx2C2x3E_0 _S1027 = s_fwd_DistOpenCV_distort_0(&_S1025, &_S1026);
            Matrix<float, 2, 2>  _S1028 = transpose_1(makeMatrix<float, 2, 2> (_S1023.differential_0, _S1027.differential_0));
            float _S1029 = (F32_min((determinant_0(_S1028)), ((F32_min((_S1028.rows[int(0)].x), (_S1028.rows[int(1)].y))))));
            if(_S1029 > 0.25f)
            {
                _S1017 = _S1029 < 4.0f;
            }
            else
            {
                _S1017 = false;
            }
            if(_S1017)
            {
                FixedArray<float, 4>  _S1030 = dist_coeffs_21;
                float2  _S1031 = DistOpenCV_distort_0(uv0_1, &_S1030);
                _S1017 = (dot_0(uv0_1, _S1031)) >= 0.0f;
            }
            else
            {
                _S1017 = false;
            }
            _S1017 = !_S1017;
        }
        if(_S1017)
        {
            *uv_19 = uv0_1;
            _S1017 = false;
            break;
        }
        float2  uv_20 = _S1018 / make_float2 (_S1019);
        FixedArray<float, 4>  _S1032 = dist_coeffs_21;
        float2  _S1033 = DistOpenCV_distort_0(uv_20, &_S1032);
        *uv_19 = make_float2 (intrins_13.x * _S1033.x + intrins_13.z, intrins_13.y * _S1033.y + intrins_13.w);
        _S1017 = true;
        break;
    }
    return _S1017;
}

inline __device__ bool fisheye_proj_nav_opencv(float3  p_view_9, float4  intrins_14, FixedArray<float, 4>  dist_coeffs_22, float2  * uv_21)
{
    bool _S1034;
    for(;;)
    {
        float2  _S1035 = float2 {p_view_9.x, p_view_9.y};
        float r_84 = length_0(_S1035);
        float _S1036 = p_view_9.z;
        float theta_8 = (F32_atan2((r_84), (_S1036)));
        bool _S1037 = theta_8 < 0.00100000004749745f;
        float k_5;
        if(_S1037)
        {
            k_5 = (1.0f - theta_8 * theta_8 / 3.0f) / _S1036;
        }
        else
        {
            k_5 = theta_8 / r_84;
        }
        float2  _S1038 = _S1035 * make_float2 (k_5);
        float2  _S1039 = make_float2 (1.0f, 0.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1040;
        (&_S1040)->primal_0 = _S1038;
        (&_S1040)->differential_0 = _S1039;
        FixedArray<float, 4>  _S1041 = dist_coeffs_22;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1042 = s_fwd_DistOpenCV_distort_0(&_S1040, &_S1041);
        float2  _S1043 = make_float2 (0.0f, 1.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1044;
        (&_S1044)->primal_0 = _S1038;
        (&_S1044)->differential_0 = _S1043;
        FixedArray<float, 4>  _S1045 = dist_coeffs_22;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1046 = s_fwd_DistOpenCV_distort_0(&_S1044, &_S1045);
        Matrix<float, 2, 2>  _S1047 = transpose_1(makeMatrix<float, 2, 2> (_S1042.differential_0, _S1046.differential_0));
        float _S1048 = (F32_min((determinant_0(_S1047)), ((F32_min((_S1047.rows[int(0)].x), (_S1047.rows[int(1)].y))))));
        if(_S1048 > 0.25f)
        {
            _S1034 = _S1048 < 4.0f;
        }
        else
        {
            _S1034 = false;
        }
        if(_S1034)
        {
            FixedArray<float, 4>  _S1049 = dist_coeffs_22;
            float2  _S1050 = DistOpenCV_distort_0(_S1038, &_S1049);
            _S1034 = (dot_0(_S1038, _S1050)) >= 0.0f;
        }
        else
        {
            _S1034 = false;
        }
        if(!_S1034)
        {
            *uv_21 = _S1038;
            _S1034 = false;
            break;
        }
        if(_S1037)
        {
            k_5 = (1.0f - theta_8 * theta_8 / 3.0f) / _S1036;
        }
        else
        {
            k_5 = theta_8 / r_84;
        }
        float2  _S1051 = _S1035 * make_float2 (k_5);
        FixedArray<float, 4>  _S1052 = dist_coeffs_22;
        float2  _S1053 = DistOpenCV_distort_0(_S1051, &_S1052);
        *uv_21 = make_float2 (intrins_14.x * _S1053.x + intrins_14.z, intrins_14.y * _S1053.y + intrins_14.w);
        _S1034 = true;
        break;
    }
    return _S1034;
}

inline __device__ bool equisolid_proj_nav_opencv(float3  p_view_10, float4  intrins_15, FixedArray<float, 4>  dist_coeffs_23, float2  * uv_22)
{
    bool _S1054;
    for(;;)
    {
        float2  _S1055 = float2 {p_view_10.x, p_view_10.y};
        float r_85 = length_0(_S1055);
        float _S1056 = p_view_10.z;
        float theta_9 = (F32_atan2((r_85), (_S1056)));
        bool _S1057 = r_85 < 9.99999997475242708e-07f;
        float k_6;
        if(_S1057)
        {
            k_6 = (1.0f - theta_9 * theta_9 / 24.0f) / _S1056;
        }
        else
        {
            k_6 = 2.0f * (F32_sin((0.5f * theta_9))) / r_85;
        }
        float2  _S1058 = _S1055 * make_float2 (k_6);
        float2  _S1059 = make_float2 (1.0f, 0.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1060;
        (&_S1060)->primal_0 = _S1058;
        (&_S1060)->differential_0 = _S1059;
        FixedArray<float, 4>  _S1061 = dist_coeffs_23;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1062 = s_fwd_DistOpenCV_distort_0(&_S1060, &_S1061);
        float2  _S1063 = make_float2 (0.0f, 1.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1064;
        (&_S1064)->primal_0 = _S1058;
        (&_S1064)->differential_0 = _S1063;
        FixedArray<float, 4>  _S1065 = dist_coeffs_23;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1066 = s_fwd_DistOpenCV_distort_0(&_S1064, &_S1065);
        Matrix<float, 2, 2>  _S1067 = transpose_1(makeMatrix<float, 2, 2> (_S1062.differential_0, _S1066.differential_0));
        float _S1068 = (F32_min((determinant_0(_S1067)), ((F32_min((_S1067.rows[int(0)].x), (_S1067.rows[int(1)].y))))));
        if(_S1068 > 0.25f)
        {
            _S1054 = _S1068 < 4.0f;
        }
        else
        {
            _S1054 = false;
        }
        if(_S1054)
        {
            FixedArray<float, 4>  _S1069 = dist_coeffs_23;
            float2  _S1070 = DistOpenCV_distort_0(_S1058, &_S1069);
            _S1054 = (dot_0(_S1058, _S1070)) >= 0.0f;
        }
        else
        {
            _S1054 = false;
        }
        if(!_S1054)
        {
            *uv_22 = _S1058;
            _S1054 = false;
            break;
        }
        if(_S1057)
        {
            k_6 = (1.0f - theta_9 * theta_9 / 24.0f) / _S1056;
        }
        else
        {
            k_6 = 2.0f * (F32_sin((0.5f * theta_9))) / r_85;
        }
        float2  _S1071 = _S1055 * make_float2 (k_6);
        FixedArray<float, 4>  _S1072 = dist_coeffs_23;
        float2  _S1073 = DistOpenCV_distort_0(_S1071, &_S1072);
        *uv_22 = make_float2 (intrins_15.x * _S1073.x + intrins_15.z, intrins_15.y * _S1073.y + intrins_15.w);
        _S1054 = true;
        break;
    }
    return _S1054;
}

inline __device__ Matrix<float, 2, 3>  persp_proj_jac_opencv(float3  p_view_11, float4  intrins_16, FixedArray<float, 4>  dist_coeffs_24)
{
    float2  _S1074 = float2 {p_view_11.x, p_view_11.y};
    float _S1075 = p_view_11.z;
    float2  _S1076 = _S1074 * make_float2 (0.0f);
    float _S1077 = _S1075 * _S1075;
    float2  s_diff_uv_3 = (make_float2 (1.0f, 0.0f) * make_float2 (_S1075) - _S1076) / make_float2 (_S1077);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1078;
    (&_S1078)->primal_0 = _S1074 / make_float2 (_S1075);
    (&_S1078)->differential_0 = s_diff_uv_3;
    FixedArray<float, 4>  _S1079 = dist_coeffs_24;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1080 = s_fwd_DistOpenCV_distort_0(&_S1078, &_S1079);
    float fx_4 = intrins_16.x;
    float fy_4 = intrins_16.y;
    float _S1081 = _S1080.differential_0.y * fy_4;
    Matrix<float, 2, 3>  J_4;
    *&(((&J_4)->rows + (int(0)))->x) = _S1080.differential_0.x * fx_4;
    *&(((&J_4)->rows + (int(1)))->x) = _S1081;
    float2  s_diff_uv_4 = (make_float2 (0.0f, 1.0f) * make_float2 (_S1075) - _S1076) / make_float2 (_S1077);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1082;
    (&_S1082)->primal_0 = _S1074 / make_float2 (_S1075);
    (&_S1082)->differential_0 = s_diff_uv_4;
    FixedArray<float, 4>  _S1083 = dist_coeffs_24;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1084 = s_fwd_DistOpenCV_distort_0(&_S1082, &_S1083);
    float _S1085 = _S1084.differential_0.y * fy_4;
    *&(((&J_4)->rows + (int(0)))->y) = _S1084.differential_0.x * fx_4;
    *&(((&J_4)->rows + (int(1)))->y) = _S1085;
    float2  s_diff_uv_5 = (make_float2 (0.0f, 0.0f) * make_float2 (_S1075) - _S1074) / make_float2 (_S1077);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1086;
    (&_S1086)->primal_0 = _S1074 / make_float2 (_S1075);
    (&_S1086)->differential_0 = s_diff_uv_5;
    FixedArray<float, 4>  _S1087 = dist_coeffs_24;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1088 = s_fwd_DistOpenCV_distort_0(&_S1086, &_S1087);
    float _S1089 = _S1088.differential_0.y * fy_4;
    *&(((&J_4)->rows + (int(0)))->z) = _S1088.differential_0.x * fx_4;
    *&(((&J_4)->rows + (int(1)))->z) = _S1089;
    return J_4;
}

inline __device__ Matrix<float, 2, 3>  fisheye_proj_jac_opencv(float3  p_view_12, float4  intrins_17, FixedArray<float, 4>  dist_coeffs_25)
{
    Matrix<float, 2, 3>  J_5;
    float2  _S1090 = float2 {p_view_12.x, p_view_12.y};
    float2  _S1091 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1092;
    (&_S1092)->primal_0 = _S1090;
    (&_S1092)->differential_0 = _S1091;
    DiffPair_float_0 _S1093 = s_fwd_length_impl_0(&_S1092);
    float _S1094 = p_view_12.z;
    DiffPair_float_0 _S1095;
    (&_S1095)->primal_0 = _S1093.primal_0;
    (&_S1095)->differential_0 = _S1093.differential_0;
    DiffPair_float_0 _S1096;
    (&_S1096)->primal_0 = _S1094;
    (&_S1096)->differential_0 = 0.0f;
    DiffPair_float_0 _S1097 = _d_atan2_0(&_S1095, &_S1096);
    float k_7;
    float s_diff_k_2;
    if((_S1097.primal_0) < 0.00100000004749745f)
    {
        float _S1098 = _S1097.differential_0 * _S1097.primal_0;
        float _S1099 = 1.0f - _S1097.primal_0 * _S1097.primal_0 / 3.0f;
        float _S1100 = ((0.0f - (_S1098 + _S1098) * 0.3333333432674408f) * _S1094 - _S1099 * 0.0f) / (_S1094 * _S1094);
        k_7 = _S1099 / _S1094;
        s_diff_k_2 = _S1100;
    }
    else
    {
        float _S1101 = (_S1097.differential_0 * _S1093.primal_0 - _S1097.primal_0 * _S1093.differential_0) / (_S1093.primal_0 * _S1093.primal_0);
        k_7 = _S1097.primal_0 / _S1093.primal_0;
        s_diff_k_2 = _S1101;
    }
    float2  _S1102 = _S1090 * make_float2 (k_7);
    float2  _S1103 = _S1091 * make_float2 (k_7) + make_float2 (s_diff_k_2) * _S1090;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1104;
    (&_S1104)->primal_0 = _S1102;
    (&_S1104)->differential_0 = _S1103;
    FixedArray<float, 4>  _S1105 = dist_coeffs_25;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1106 = s_fwd_DistOpenCV_distort_0(&_S1104, &_S1105);
    float fx_5 = intrins_17.x;
    float fy_5 = intrins_17.y;
    float _S1107 = _S1106.differential_0.y * fy_5;
    *&(((&J_5)->rows + (int(0)))->x) = _S1106.differential_0.x * fx_5;
    *&(((&J_5)->rows + (int(1)))->x) = _S1107;
    float2  _S1108 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1109;
    (&_S1109)->primal_0 = _S1090;
    (&_S1109)->differential_0 = _S1108;
    DiffPair_float_0 _S1110 = s_fwd_length_impl_0(&_S1109);
    DiffPair_float_0 _S1111;
    (&_S1111)->primal_0 = _S1110.primal_0;
    (&_S1111)->differential_0 = _S1110.differential_0;
    DiffPair_float_0 _S1112;
    (&_S1112)->primal_0 = _S1094;
    (&_S1112)->differential_0 = 0.0f;
    DiffPair_float_0 _S1113 = _d_atan2_0(&_S1111, &_S1112);
    if((_S1113.primal_0) < 0.00100000004749745f)
    {
        float _S1114 = _S1113.differential_0 * _S1113.primal_0;
        float _S1115 = 1.0f - _S1113.primal_0 * _S1113.primal_0 / 3.0f;
        float _S1116 = ((0.0f - (_S1114 + _S1114) * 0.3333333432674408f) * _S1094 - _S1115 * 0.0f) / (_S1094 * _S1094);
        k_7 = _S1115 / _S1094;
        s_diff_k_2 = _S1116;
    }
    else
    {
        float _S1117 = (_S1113.differential_0 * _S1110.primal_0 - _S1113.primal_0 * _S1110.differential_0) / (_S1110.primal_0 * _S1110.primal_0);
        k_7 = _S1113.primal_0 / _S1110.primal_0;
        s_diff_k_2 = _S1117;
    }
    float2  _S1118 = _S1090 * make_float2 (k_7);
    float2  _S1119 = _S1108 * make_float2 (k_7) + make_float2 (s_diff_k_2) * _S1090;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1120;
    (&_S1120)->primal_0 = _S1118;
    (&_S1120)->differential_0 = _S1119;
    FixedArray<float, 4>  _S1121 = dist_coeffs_25;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1122 = s_fwd_DistOpenCV_distort_0(&_S1120, &_S1121);
    float _S1123 = _S1122.differential_0.y * fy_5;
    *&(((&J_5)->rows + (int(0)))->y) = _S1122.differential_0.x * fx_5;
    *&(((&J_5)->rows + (int(1)))->y) = _S1123;
    float2  _S1124 = make_float2 (0.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1125;
    (&_S1125)->primal_0 = _S1090;
    (&_S1125)->differential_0 = _S1124;
    DiffPair_float_0 _S1126 = s_fwd_length_impl_0(&_S1125);
    DiffPair_float_0 _S1127;
    (&_S1127)->primal_0 = _S1126.primal_0;
    (&_S1127)->differential_0 = _S1126.differential_0;
    DiffPair_float_0 _S1128;
    (&_S1128)->primal_0 = _S1094;
    (&_S1128)->differential_0 = 1.0f;
    DiffPair_float_0 _S1129 = _d_atan2_0(&_S1127, &_S1128);
    if((_S1129.primal_0) < 0.00100000004749745f)
    {
        float _S1130 = _S1129.differential_0 * _S1129.primal_0;
        float _S1131 = 1.0f - _S1129.primal_0 * _S1129.primal_0 / 3.0f;
        float _S1132 = ((0.0f - (_S1130 + _S1130) * 0.3333333432674408f) * _S1094 - _S1131) / (_S1094 * _S1094);
        k_7 = _S1131 / _S1094;
        s_diff_k_2 = _S1132;
    }
    else
    {
        float _S1133 = (_S1129.differential_0 * _S1126.primal_0 - _S1129.primal_0 * _S1126.differential_0) / (_S1126.primal_0 * _S1126.primal_0);
        k_7 = _S1129.primal_0 / _S1126.primal_0;
        s_diff_k_2 = _S1133;
    }
    float2  _S1134 = _S1090 * make_float2 (k_7);
    float2  _S1135 = _S1124 * make_float2 (k_7) + make_float2 (s_diff_k_2) * _S1090;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1136;
    (&_S1136)->primal_0 = _S1134;
    (&_S1136)->differential_0 = _S1135;
    FixedArray<float, 4>  _S1137 = dist_coeffs_25;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1138 = s_fwd_DistOpenCV_distort_0(&_S1136, &_S1137);
    float _S1139 = _S1138.differential_0.y * fy_5;
    *&(((&J_5)->rows + (int(0)))->z) = _S1138.differential_0.x * fx_5;
    *&(((&J_5)->rows + (int(1)))->z) = _S1139;
    return J_5;
}

inline __device__ Matrix<float, 2, 3>  equisolid_proj_jac_opencv(float3  p_view_13, float4  intrins_18, FixedArray<float, 4>  dist_coeffs_26)
{
    Matrix<float, 2, 3>  J_6;
    float2  _S1140 = float2 {p_view_13.x, p_view_13.y};
    float2  _S1141 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1142;
    (&_S1142)->primal_0 = _S1140;
    (&_S1142)->differential_0 = _S1141;
    DiffPair_float_0 _S1143 = s_fwd_length_impl_0(&_S1142);
    float _S1144 = p_view_13.z;
    DiffPair_float_0 _S1145;
    (&_S1145)->primal_0 = _S1143.primal_0;
    (&_S1145)->differential_0 = _S1143.differential_0;
    DiffPair_float_0 _S1146;
    (&_S1146)->primal_0 = _S1144;
    (&_S1146)->differential_0 = 0.0f;
    DiffPair_float_0 _S1147 = _d_atan2_0(&_S1145, &_S1146);
    float k_8;
    float s_diff_k_3;
    if((_S1143.primal_0) < 9.99999997475242708e-07f)
    {
        float _S1148 = _S1147.differential_0 * _S1147.primal_0;
        float _S1149 = 1.0f - _S1147.primal_0 * _S1147.primal_0 / 24.0f;
        float _S1150 = ((0.0f - (_S1148 + _S1148) * 0.0416666679084301f) * _S1144 - _S1149 * 0.0f) / (_S1144 * _S1144);
        k_8 = _S1149 / _S1144;
        s_diff_k_3 = _S1150;
    }
    else
    {
        float _S1151 = _S1147.differential_0 * 0.5f;
        DiffPair_float_0 _S1152;
        (&_S1152)->primal_0 = 0.5f * _S1147.primal_0;
        (&_S1152)->differential_0 = _S1151;
        DiffPair_float_0 _S1153 = _d_sin_0(&_S1152);
        float _S1154 = 2.0f * _S1153.primal_0;
        float _S1155 = (_S1153.differential_0 * 2.0f * _S1143.primal_0 - _S1154 * _S1143.differential_0) / (_S1143.primal_0 * _S1143.primal_0);
        k_8 = _S1154 / _S1143.primal_0;
        s_diff_k_3 = _S1155;
    }
    float2  _S1156 = _S1140 * make_float2 (k_8);
    float2  _S1157 = _S1141 * make_float2 (k_8) + make_float2 (s_diff_k_3) * _S1140;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1158;
    (&_S1158)->primal_0 = _S1156;
    (&_S1158)->differential_0 = _S1157;
    FixedArray<float, 4>  _S1159 = dist_coeffs_26;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1160 = s_fwd_DistOpenCV_distort_0(&_S1158, &_S1159);
    float fx_6 = intrins_18.x;
    float fy_6 = intrins_18.y;
    float _S1161 = _S1160.differential_0.y * fy_6;
    *&(((&J_6)->rows + (int(0)))->x) = _S1160.differential_0.x * fx_6;
    *&(((&J_6)->rows + (int(1)))->x) = _S1161;
    float2  _S1162 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1163;
    (&_S1163)->primal_0 = _S1140;
    (&_S1163)->differential_0 = _S1162;
    DiffPair_float_0 _S1164 = s_fwd_length_impl_0(&_S1163);
    DiffPair_float_0 _S1165;
    (&_S1165)->primal_0 = _S1164.primal_0;
    (&_S1165)->differential_0 = _S1164.differential_0;
    DiffPair_float_0 _S1166;
    (&_S1166)->primal_0 = _S1144;
    (&_S1166)->differential_0 = 0.0f;
    DiffPair_float_0 _S1167 = _d_atan2_0(&_S1165, &_S1166);
    if((_S1164.primal_0) < 9.99999997475242708e-07f)
    {
        float _S1168 = _S1167.differential_0 * _S1167.primal_0;
        float _S1169 = 1.0f - _S1167.primal_0 * _S1167.primal_0 / 24.0f;
        float _S1170 = ((0.0f - (_S1168 + _S1168) * 0.0416666679084301f) * _S1144 - _S1169 * 0.0f) / (_S1144 * _S1144);
        k_8 = _S1169 / _S1144;
        s_diff_k_3 = _S1170;
    }
    else
    {
        float _S1171 = _S1167.differential_0 * 0.5f;
        DiffPair_float_0 _S1172;
        (&_S1172)->primal_0 = 0.5f * _S1167.primal_0;
        (&_S1172)->differential_0 = _S1171;
        DiffPair_float_0 _S1173 = _d_sin_0(&_S1172);
        float _S1174 = 2.0f * _S1173.primal_0;
        float _S1175 = (_S1173.differential_0 * 2.0f * _S1164.primal_0 - _S1174 * _S1164.differential_0) / (_S1164.primal_0 * _S1164.primal_0);
        k_8 = _S1174 / _S1164.primal_0;
        s_diff_k_3 = _S1175;
    }
    float2  _S1176 = _S1140 * make_float2 (k_8);
    float2  _S1177 = _S1162 * make_float2 (k_8) + make_float2 (s_diff_k_3) * _S1140;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1178;
    (&_S1178)->primal_0 = _S1176;
    (&_S1178)->differential_0 = _S1177;
    FixedArray<float, 4>  _S1179 = dist_coeffs_26;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1180 = s_fwd_DistOpenCV_distort_0(&_S1178, &_S1179);
    float _S1181 = _S1180.differential_0.y * fy_6;
    *&(((&J_6)->rows + (int(0)))->y) = _S1180.differential_0.x * fx_6;
    *&(((&J_6)->rows + (int(1)))->y) = _S1181;
    float2  _S1182 = make_float2 (0.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1183;
    (&_S1183)->primal_0 = _S1140;
    (&_S1183)->differential_0 = _S1182;
    DiffPair_float_0 _S1184 = s_fwd_length_impl_0(&_S1183);
    DiffPair_float_0 _S1185;
    (&_S1185)->primal_0 = _S1184.primal_0;
    (&_S1185)->differential_0 = _S1184.differential_0;
    DiffPair_float_0 _S1186;
    (&_S1186)->primal_0 = _S1144;
    (&_S1186)->differential_0 = 1.0f;
    DiffPair_float_0 _S1187 = _d_atan2_0(&_S1185, &_S1186);
    if((_S1184.primal_0) < 9.99999997475242708e-07f)
    {
        float _S1188 = _S1187.differential_0 * _S1187.primal_0;
        float _S1189 = 1.0f - _S1187.primal_0 * _S1187.primal_0 / 24.0f;
        float _S1190 = ((0.0f - (_S1188 + _S1188) * 0.0416666679084301f) * _S1144 - _S1189) / (_S1144 * _S1144);
        k_8 = _S1189 / _S1144;
        s_diff_k_3 = _S1190;
    }
    else
    {
        float _S1191 = _S1187.differential_0 * 0.5f;
        DiffPair_float_0 _S1192;
        (&_S1192)->primal_0 = 0.5f * _S1187.primal_0;
        (&_S1192)->differential_0 = _S1191;
        DiffPair_float_0 _S1193 = _d_sin_0(&_S1192);
        float _S1194 = 2.0f * _S1193.primal_0;
        float _S1195 = (_S1193.differential_0 * 2.0f * _S1184.primal_0 - _S1194 * _S1184.differential_0) / (_S1184.primal_0 * _S1184.primal_0);
        k_8 = _S1194 / _S1184.primal_0;
        s_diff_k_3 = _S1195;
    }
    float2  _S1196 = _S1140 * make_float2 (k_8);
    float2  _S1197 = _S1182 * make_float2 (k_8) + make_float2 (s_diff_k_3) * _S1140;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1198;
    (&_S1198)->primal_0 = _S1196;
    (&_S1198)->differential_0 = _S1197;
    FixedArray<float, 4>  _S1199 = dist_coeffs_26;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1200 = s_fwd_DistOpenCV_distort_0(&_S1198, &_S1199);
    float _S1201 = _S1200.differential_0.y * fy_6;
    *&(((&J_6)->rows + (int(0)))->z) = _S1200.differential_0.x * fx_6;
    *&(((&J_6)->rows + (int(1)))->z) = _S1201;
    return J_6;
}

inline __device__ float2  distort_point_opencv(float2  uv_23, int camera_model_9, FixedArray<float, 4>  dist_coeffs_27)
{
    float2  _S1202;
    for(;;)
    {
        if(camera_model_9 == int(3))
        {
            _S1202 = uv_23;
            break;
        }
        float k_9;
        if(camera_model_9 == int(1))
        {
            float r_86 = length_0(uv_23);
            float theta_10 = (F32_atan((r_86)));
            if(r_86 < 0.00100000004749745f)
            {
                k_9 = 1.0f - theta_10 * theta_10 / 6.0f;
            }
            else
            {
                k_9 = theta_10 / r_86;
            }
            _S1202 = uv_23 * make_float2 (k_9);
        }
        else
        {
            if(camera_model_9 == int(2))
            {
                float r_87 = length_0(uv_23);
                float theta_11 = (F32_atan((r_87)));
                if(r_87 < 0.00100000004749745f)
                {
                    k_9 = 1.0f - theta_11 * theta_11 / 24.0f;
                }
                else
                {
                    k_9 = 2.0f * (F32_sin((0.5f * theta_11))) / r_87;
                }
                _S1202 = uv_23 * make_float2 (k_9);
            }
            else
            {
                _S1202 = uv_23;
            }
        }
        FixedArray<float, 4>  _S1203 = dist_coeffs_27;
        float2  _S1204 = DistOpenCV_distort_0(_S1202, &_S1203);
        _S1202 = _S1204;
        break;
    }
    return _S1202;
}

inline __device__ bool undistort_point_opencv(float2  uv_24, int camera_model_10, FixedArray<float, 4>  dist_coeffs_28, float2  * uv_undist_5)
{
    bool _S1205;
    for(;;)
    {
        *uv_undist_5 = make_float2 (0.0f);
        if(camera_model_10 == int(3))
        {
            float lon_2 = uv_24.x;
            float lat_35 = uv_24.y;
            float cl_35 = (F32_cos((lat_35)));
            *uv_undist_5 = make_float2 (cl_35 * (F32_sin((lon_2))), (F32_sin((lat_35)))) / make_float2 ((F32_max((cl_35 * (F32_cos((lon_2)))), (9.999999960041972e-13f))));
            _S1205 = true;
            break;
        }
        FixedArray<float, 4>  _S1206 = dist_coeffs_28;
        float2  uv_u_35;
        bool _S1207 = undistort_point_1(uv_24, &_S1206, int(8), &uv_u_35);
        if(!_S1207)
        {
            _S1205 = false;
            break;
        }
        float2  _S1208 = uv_u_35;
        float3  raydir_3;
        if(camera_model_10 == int(1))
        {
            float r_88 = length_0(_S1208);
            float s_7;
            if(r_88 < 0.00100000004749745f)
            {
                s_7 = 1.0f - r_88 * r_88 / 6.0f;
            }
            else
            {
                s_7 = (F32_sin((r_88))) / r_88;
            }
            raydir_3 = make_float3 ((_S1208 * make_float2 (s_7)).x, (_S1208 * make_float2 (s_7)).y, (F32_cos((r_88))));
        }
        else
        {
            if(camera_model_10 == int(2))
            {
                float r_89 = length_0(_S1208);
                raydir_3 = make_float3 ((_S1208 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_89 * r_89)))))))).x, (_S1208 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_89 * r_89)))))))).y, 1.0f - 0.5f * r_89 * r_89);
            }
            else
            {
                raydir_3 = make_float3 (_S1208.x, _S1208.y, 1.0f);
            }
        }
        *uv_undist_5 = float2 {raydir_3.x, raydir_3.y} / make_float2 ((F32_max((raydir_3.z), (9.999999960041972e-13f))));
        _S1205 = true;
        break;
    }
    return _S1205;
}

inline __device__ bool unproject_point_opencv(float2  uv_25, int camera_model_11, FixedArray<float, 4>  dist_coeffs_29, float3  * raydir_4)
{
    bool _S1209;
    for(;;)
    {
        if(camera_model_11 == int(4))
        {
            *raydir_4 = make_float3 (0.0f, 0.0f, 1.0f);
            _S1209 = true;
            break;
        }
        int3  _S1210 = make_int3 (int(0));
        float3  _S1211 = make_float3 ((float)_S1210.x, (float)_S1210.y, (float)_S1210.z);
        *raydir_4 = _S1211;
        if(camera_model_11 == int(3))
        {
            float lon_3 = uv_25.x;
            float lat_36 = uv_25.y;
            float cl_36 = (F32_cos((lat_36)));
            *raydir_4 = make_float3 (cl_36 * (F32_sin((lon_3))), (F32_sin((lat_36))), cl_36 * (F32_cos((lon_3))));
            _S1209 = true;
            break;
        }
        FixedArray<float, 4>  _S1212 = dist_coeffs_29;
        float2  uv_u_36;
        bool _S1213 = undistort_point_1(uv_25, &_S1212, int(8), &uv_u_36);
        if(!_S1213)
        {
            _S1209 = false;
            break;
        }
        float2  _S1214 = uv_u_36;
        if(camera_model_11 == int(1))
        {
            float r_90 = length_0(_S1214);
            float s_8;
            if(r_90 < 0.00100000004749745f)
            {
                s_8 = 1.0f - r_90 * r_90 / 6.0f;
            }
            else
            {
                s_8 = (F32_sin((r_90))) / r_90;
            }
            *raydir_4 = make_float3 ((_S1214 * make_float2 (s_8)).x, (_S1214 * make_float2 (s_8)).y, (F32_cos((r_90))));
        }
        else
        {
            if(camera_model_11 == int(2))
            {
                float r_91 = length_0(_S1214);
                *raydir_4 = make_float3 ((_S1214 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_91 * r_91)))))))).x, (_S1214 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_91 * r_91)))))))).y, 1.0f - 0.5f * r_91 * r_91);
            }
            else
            {
                *raydir_4 = make_float3 (_S1214.x, _S1214.y, 1.0f);
            }
        }
        _S1209 = true;
        break;
    }
    return _S1209;
}

inline __device__ bool generate_ray_opencv(float2  uv_26, int camera_model_12, FixedArray<float, 4>  dist_coeffs_30, float3  * raydir_5)
{
    bool _S1215;
    for(;;)
    {
        if(camera_model_12 == int(4))
        {
            *raydir_5 = make_float3 (0.0f, 0.0f, 1.0f);
            _S1215 = true;
            break;
        }
        if(camera_model_12 == int(3))
        {
            float _S1216 = uv_26.x;
            if((F32_abs((_S1216))) > 3.14159274101257324f)
            {
                _S1215 = true;
            }
            else
            {
                _S1215 = (F32_abs((uv_26.y))) > 1.57079637050628662f;
            }
            if(_S1215)
            {
                int3  _S1217 = make_int3 (int(0));
                float3  _S1218 = make_float3 ((float)_S1217.x, (float)_S1217.y, (float)_S1217.z);
                *raydir_5 = _S1218;
                _S1215 = false;
                break;
            }
            float lat_37 = uv_26.y;
            float cl_37 = (F32_cos((lat_37)));
            *raydir_5 = make_float3 (cl_37 * (F32_sin((_S1216))), (F32_sin((lat_37))), cl_37 * (F32_cos((_S1216))));
            _S1215 = true;
            break;
        }
        FixedArray<float, 4>  _S1219 = dist_coeffs_30;
        float2  uv_u_37;
        bool _S1220 = undistort_point_1(uv_26, &_S1219, int(8), &uv_u_37);
        if(!_S1220)
        {
            int3  _S1221 = make_int3 (int(0));
            float3  _S1222 = make_float3 ((float)_S1221.x, (float)_S1221.y, (float)_S1221.z);
            *raydir_5 = _S1222;
            _S1215 = false;
            break;
        }
        float2  _S1223 = uv_u_37;
        if(camera_model_12 == int(1))
        {
            float r_92 = length_0(_S1223);
            if(r_92 >= 3.14159274101257324f)
            {
                int3  _S1224 = make_int3 (int(0));
                float3  _S1225 = make_float3 ((float)_S1224.x, (float)_S1224.y, (float)_S1224.z);
                *raydir_5 = _S1225;
                _S1215 = false;
                break;
            }
            float s_9;
            if(r_92 < 0.00100000004749745f)
            {
                s_9 = 1.0f - r_92 * r_92 / 6.0f;
            }
            else
            {
                s_9 = (F32_sin((r_92))) / r_92;
            }
            *raydir_5 = make_float3 ((_S1223 * make_float2 (s_9)).x, (_S1223 * make_float2 (s_9)).y, (F32_cos((r_92))));
        }
        else
        {
            if(camera_model_12 == int(2))
            {
                float r_93 = length_0(_S1223);
                if(r_93 >= 2.0f)
                {
                    int3  _S1226 = make_int3 (int(0));
                    float3  _S1227 = make_float3 ((float)_S1226.x, (float)_S1226.y, (float)_S1226.z);
                    *raydir_5 = _S1227;
                    _S1215 = false;
                    break;
                }
                *raydir_5 = make_float3 ((_S1223 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_93 * r_93)))))))).x, (_S1223 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_93 * r_93)))))))).y, 1.0f - 0.5f * r_93 * r_93);
            }
            else
            {
                *raydir_5 = make_float3 (_S1223.x, _S1223.y, 1.0f);
            }
        }
        *raydir_5 = normalize_0(*raydir_5);
        _S1215 = true;
        break;
    }
    return _S1215;
}

inline __device__ bool pixel_rect_quad_opencv(int camera_model_13, float4  intrins_19, FixedArray<float, 4>  dist_coeffs_31, float2  lo_5, float2  hi_5, float3  * q0_5, float3  * q1_5, float3  * q2_5, float3  * q3_5)
{
    FixedArray<float, 4>  _S1228 = dist_coeffs_31;
    bool _S1229 = pixel_rect_quad_1(camera_model_13, intrins_19, &_S1228, lo_5, hi_5, q0_5, q1_5, q2_5, q3_5);
    return _S1229;
}

inline __device__ bool is_valid_distortion_prism(float2  uv_27, FixedArray<float, 8>  dist_coeffs_32)
{
    float2  _S1230 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1231;
    (&_S1231)->primal_0 = uv_27;
    (&_S1231)->differential_0 = _S1230;
    FixedArray<float, 8>  _S1232 = dist_coeffs_32;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1233 = s_fwd_DistThinPrism_distort_0(&_S1231, &_S1232);
    float2  _S1234 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1235;
    (&_S1235)->primal_0 = uv_27;
    (&_S1235)->differential_0 = _S1234;
    FixedArray<float, 8>  _S1236 = dist_coeffs_32;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1237 = s_fwd_DistThinPrism_distort_0(&_S1235, &_S1236);
    Matrix<float, 2, 2>  _S1238 = transpose_1(makeMatrix<float, 2, 2> (_S1233.differential_0, _S1237.differential_0));
    float _S1239 = (F32_min((determinant_0(_S1238)), ((F32_min((_S1238.rows[int(0)].x), (_S1238.rows[int(1)].y))))));
    bool _S1240;
    if(_S1239 > 0.25f)
    {
        _S1240 = _S1239 < 4.0f;
    }
    else
    {
        _S1240 = false;
    }
    if(_S1240)
    {
        FixedArray<float, 8>  _S1241 = dist_coeffs_32;
        float2  _S1242 = DistThinPrism_distort_0(uv_27, &_S1241);
        _S1240 = (dot_0(uv_27, _S1242)) >= 0.0f;
    }
    else
    {
        _S1240 = false;
    }
    return _S1240;
}

inline __device__ bool persp_proj_nav_prism(float3  p_view_14, float4  intrins_20, FixedArray<float, 8>  dist_coeffs_33, float2  * uv_28)
{
    bool _S1243;
    for(;;)
    {
        float2  _S1244 = float2 {p_view_14.x, p_view_14.y};
        float _S1245 = p_view_14.z;
        float2  uv0_2 = _S1244 / make_float2 (_S1245);
        if(_S1245 < 0.0f)
        {
            _S1243 = true;
        }
        else
        {
            float2  _S1246 = make_float2 (1.0f, 0.0f);
            DiffPair_vectorx3Cfloatx2C2x3E_0 _S1247;
            (&_S1247)->primal_0 = uv0_2;
            (&_S1247)->differential_0 = _S1246;
            FixedArray<float, 8>  _S1248 = dist_coeffs_33;
            DiffPair_vectorx3Cfloatx2C2x3E_0 _S1249 = s_fwd_DistThinPrism_distort_0(&_S1247, &_S1248);
            float2  _S1250 = make_float2 (0.0f, 1.0f);
            DiffPair_vectorx3Cfloatx2C2x3E_0 _S1251;
            (&_S1251)->primal_0 = uv0_2;
            (&_S1251)->differential_0 = _S1250;
            FixedArray<float, 8>  _S1252 = dist_coeffs_33;
            DiffPair_vectorx3Cfloatx2C2x3E_0 _S1253 = s_fwd_DistThinPrism_distort_0(&_S1251, &_S1252);
            Matrix<float, 2, 2>  _S1254 = transpose_1(makeMatrix<float, 2, 2> (_S1249.differential_0, _S1253.differential_0));
            float _S1255 = (F32_min((determinant_0(_S1254)), ((F32_min((_S1254.rows[int(0)].x), (_S1254.rows[int(1)].y))))));
            if(_S1255 > 0.25f)
            {
                _S1243 = _S1255 < 4.0f;
            }
            else
            {
                _S1243 = false;
            }
            if(_S1243)
            {
                FixedArray<float, 8>  _S1256 = dist_coeffs_33;
                float2  _S1257 = DistThinPrism_distort_0(uv0_2, &_S1256);
                _S1243 = (dot_0(uv0_2, _S1257)) >= 0.0f;
            }
            else
            {
                _S1243 = false;
            }
            _S1243 = !_S1243;
        }
        if(_S1243)
        {
            *uv_28 = uv0_2;
            _S1243 = false;
            break;
        }
        float2  uv_29 = _S1244 / make_float2 (_S1245);
        FixedArray<float, 8>  _S1258 = dist_coeffs_33;
        float2  _S1259 = DistThinPrism_distort_0(uv_29, &_S1258);
        *uv_28 = make_float2 (intrins_20.x * _S1259.x + intrins_20.z, intrins_20.y * _S1259.y + intrins_20.w);
        _S1243 = true;
        break;
    }
    return _S1243;
}

inline __device__ bool fisheye_proj_nav_prism(float3  p_view_15, float4  intrins_21, FixedArray<float, 8>  dist_coeffs_34, float2  * uv_30)
{
    bool _S1260;
    for(;;)
    {
        float2  _S1261 = float2 {p_view_15.x, p_view_15.y};
        float r_94 = length_0(_S1261);
        float _S1262 = p_view_15.z;
        float theta_12 = (F32_atan2((r_94), (_S1262)));
        bool _S1263 = theta_12 < 0.00100000004749745f;
        float k_10;
        if(_S1263)
        {
            k_10 = (1.0f - theta_12 * theta_12 / 3.0f) / _S1262;
        }
        else
        {
            k_10 = theta_12 / r_94;
        }
        float2  _S1264 = _S1261 * make_float2 (k_10);
        float2  _S1265 = make_float2 (1.0f, 0.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1266;
        (&_S1266)->primal_0 = _S1264;
        (&_S1266)->differential_0 = _S1265;
        FixedArray<float, 8>  _S1267 = dist_coeffs_34;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1268 = s_fwd_DistThinPrism_distort_0(&_S1266, &_S1267);
        float2  _S1269 = make_float2 (0.0f, 1.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1270;
        (&_S1270)->primal_0 = _S1264;
        (&_S1270)->differential_0 = _S1269;
        FixedArray<float, 8>  _S1271 = dist_coeffs_34;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1272 = s_fwd_DistThinPrism_distort_0(&_S1270, &_S1271);
        Matrix<float, 2, 2>  _S1273 = transpose_1(makeMatrix<float, 2, 2> (_S1268.differential_0, _S1272.differential_0));
        float _S1274 = (F32_min((determinant_0(_S1273)), ((F32_min((_S1273.rows[int(0)].x), (_S1273.rows[int(1)].y))))));
        if(_S1274 > 0.25f)
        {
            _S1260 = _S1274 < 4.0f;
        }
        else
        {
            _S1260 = false;
        }
        if(_S1260)
        {
            FixedArray<float, 8>  _S1275 = dist_coeffs_34;
            float2  _S1276 = DistThinPrism_distort_0(_S1264, &_S1275);
            _S1260 = (dot_0(_S1264, _S1276)) >= 0.0f;
        }
        else
        {
            _S1260 = false;
        }
        if(!_S1260)
        {
            *uv_30 = _S1264;
            _S1260 = false;
            break;
        }
        if(_S1263)
        {
            k_10 = (1.0f - theta_12 * theta_12 / 3.0f) / _S1262;
        }
        else
        {
            k_10 = theta_12 / r_94;
        }
        float2  _S1277 = _S1261 * make_float2 (k_10);
        FixedArray<float, 8>  _S1278 = dist_coeffs_34;
        float2  _S1279 = DistThinPrism_distort_0(_S1277, &_S1278);
        *uv_30 = make_float2 (intrins_21.x * _S1279.x + intrins_21.z, intrins_21.y * _S1279.y + intrins_21.w);
        _S1260 = true;
        break;
    }
    return _S1260;
}

inline __device__ bool equisolid_proj_nav_prism(float3  p_view_16, float4  intrins_22, FixedArray<float, 8>  dist_coeffs_35, float2  * uv_31)
{
    bool _S1280;
    for(;;)
    {
        float2  _S1281 = float2 {p_view_16.x, p_view_16.y};
        float r_95 = length_0(_S1281);
        float _S1282 = p_view_16.z;
        float theta_13 = (F32_atan2((r_95), (_S1282)));
        bool _S1283 = r_95 < 9.99999997475242708e-07f;
        float k_11;
        if(_S1283)
        {
            k_11 = (1.0f - theta_13 * theta_13 / 24.0f) / _S1282;
        }
        else
        {
            k_11 = 2.0f * (F32_sin((0.5f * theta_13))) / r_95;
        }
        float2  _S1284 = _S1281 * make_float2 (k_11);
        float2  _S1285 = make_float2 (1.0f, 0.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1286;
        (&_S1286)->primal_0 = _S1284;
        (&_S1286)->differential_0 = _S1285;
        FixedArray<float, 8>  _S1287 = dist_coeffs_35;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1288 = s_fwd_DistThinPrism_distort_0(&_S1286, &_S1287);
        float2  _S1289 = make_float2 (0.0f, 1.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1290;
        (&_S1290)->primal_0 = _S1284;
        (&_S1290)->differential_0 = _S1289;
        FixedArray<float, 8>  _S1291 = dist_coeffs_35;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1292 = s_fwd_DistThinPrism_distort_0(&_S1290, &_S1291);
        Matrix<float, 2, 2>  _S1293 = transpose_1(makeMatrix<float, 2, 2> (_S1288.differential_0, _S1292.differential_0));
        float _S1294 = (F32_min((determinant_0(_S1293)), ((F32_min((_S1293.rows[int(0)].x), (_S1293.rows[int(1)].y))))));
        if(_S1294 > 0.25f)
        {
            _S1280 = _S1294 < 4.0f;
        }
        else
        {
            _S1280 = false;
        }
        if(_S1280)
        {
            FixedArray<float, 8>  _S1295 = dist_coeffs_35;
            float2  _S1296 = DistThinPrism_distort_0(_S1284, &_S1295);
            _S1280 = (dot_0(_S1284, _S1296)) >= 0.0f;
        }
        else
        {
            _S1280 = false;
        }
        if(!_S1280)
        {
            *uv_31 = _S1284;
            _S1280 = false;
            break;
        }
        if(_S1283)
        {
            k_11 = (1.0f - theta_13 * theta_13 / 24.0f) / _S1282;
        }
        else
        {
            k_11 = 2.0f * (F32_sin((0.5f * theta_13))) / r_95;
        }
        float2  _S1297 = _S1281 * make_float2 (k_11);
        FixedArray<float, 8>  _S1298 = dist_coeffs_35;
        float2  _S1299 = DistThinPrism_distort_0(_S1297, &_S1298);
        *uv_31 = make_float2 (intrins_22.x * _S1299.x + intrins_22.z, intrins_22.y * _S1299.y + intrins_22.w);
        _S1280 = true;
        break;
    }
    return _S1280;
}

inline __device__ Matrix<float, 2, 3>  persp_proj_jac_prism(float3  p_view_17, float4  intrins_23, FixedArray<float, 8>  dist_coeffs_36)
{
    float2  _S1300 = float2 {p_view_17.x, p_view_17.y};
    float _S1301 = p_view_17.z;
    float2  _S1302 = _S1300 * make_float2 (0.0f);
    float _S1303 = _S1301 * _S1301;
    float2  s_diff_uv_6 = (make_float2 (1.0f, 0.0f) * make_float2 (_S1301) - _S1302) / make_float2 (_S1303);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1304;
    (&_S1304)->primal_0 = _S1300 / make_float2 (_S1301);
    (&_S1304)->differential_0 = s_diff_uv_6;
    FixedArray<float, 8>  _S1305 = dist_coeffs_36;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1306 = s_fwd_DistThinPrism_distort_0(&_S1304, &_S1305);
    float fx_7 = intrins_23.x;
    float fy_7 = intrins_23.y;
    float _S1307 = _S1306.differential_0.y * fy_7;
    Matrix<float, 2, 3>  J_7;
    *&(((&J_7)->rows + (int(0)))->x) = _S1306.differential_0.x * fx_7;
    *&(((&J_7)->rows + (int(1)))->x) = _S1307;
    float2  s_diff_uv_7 = (make_float2 (0.0f, 1.0f) * make_float2 (_S1301) - _S1302) / make_float2 (_S1303);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1308;
    (&_S1308)->primal_0 = _S1300 / make_float2 (_S1301);
    (&_S1308)->differential_0 = s_diff_uv_7;
    FixedArray<float, 8>  _S1309 = dist_coeffs_36;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1310 = s_fwd_DistThinPrism_distort_0(&_S1308, &_S1309);
    float _S1311 = _S1310.differential_0.y * fy_7;
    *&(((&J_7)->rows + (int(0)))->y) = _S1310.differential_0.x * fx_7;
    *&(((&J_7)->rows + (int(1)))->y) = _S1311;
    float2  s_diff_uv_8 = (make_float2 (0.0f, 0.0f) * make_float2 (_S1301) - _S1300) / make_float2 (_S1303);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1312;
    (&_S1312)->primal_0 = _S1300 / make_float2 (_S1301);
    (&_S1312)->differential_0 = s_diff_uv_8;
    FixedArray<float, 8>  _S1313 = dist_coeffs_36;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1314 = s_fwd_DistThinPrism_distort_0(&_S1312, &_S1313);
    float _S1315 = _S1314.differential_0.y * fy_7;
    *&(((&J_7)->rows + (int(0)))->z) = _S1314.differential_0.x * fx_7;
    *&(((&J_7)->rows + (int(1)))->z) = _S1315;
    return J_7;
}

inline __device__ Matrix<float, 2, 3>  fisheye_proj_jac_prism(float3  p_view_18, float4  intrins_24, FixedArray<float, 8>  dist_coeffs_37)
{
    Matrix<float, 2, 3>  J_8;
    float2  _S1316 = float2 {p_view_18.x, p_view_18.y};
    float2  _S1317 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1318;
    (&_S1318)->primal_0 = _S1316;
    (&_S1318)->differential_0 = _S1317;
    DiffPair_float_0 _S1319 = s_fwd_length_impl_0(&_S1318);
    float _S1320 = p_view_18.z;
    DiffPair_float_0 _S1321;
    (&_S1321)->primal_0 = _S1319.primal_0;
    (&_S1321)->differential_0 = _S1319.differential_0;
    DiffPair_float_0 _S1322;
    (&_S1322)->primal_0 = _S1320;
    (&_S1322)->differential_0 = 0.0f;
    DiffPair_float_0 _S1323 = _d_atan2_0(&_S1321, &_S1322);
    float k_12;
    float s_diff_k_4;
    if((_S1323.primal_0) < 0.00100000004749745f)
    {
        float _S1324 = _S1323.differential_0 * _S1323.primal_0;
        float _S1325 = 1.0f - _S1323.primal_0 * _S1323.primal_0 / 3.0f;
        float _S1326 = ((0.0f - (_S1324 + _S1324) * 0.3333333432674408f) * _S1320 - _S1325 * 0.0f) / (_S1320 * _S1320);
        k_12 = _S1325 / _S1320;
        s_diff_k_4 = _S1326;
    }
    else
    {
        float _S1327 = (_S1323.differential_0 * _S1319.primal_0 - _S1323.primal_0 * _S1319.differential_0) / (_S1319.primal_0 * _S1319.primal_0);
        k_12 = _S1323.primal_0 / _S1319.primal_0;
        s_diff_k_4 = _S1327;
    }
    float2  _S1328 = _S1316 * make_float2 (k_12);
    float2  _S1329 = _S1317 * make_float2 (k_12) + make_float2 (s_diff_k_4) * _S1316;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1330;
    (&_S1330)->primal_0 = _S1328;
    (&_S1330)->differential_0 = _S1329;
    FixedArray<float, 8>  _S1331 = dist_coeffs_37;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1332 = s_fwd_DistThinPrism_distort_0(&_S1330, &_S1331);
    float fx_8 = intrins_24.x;
    float fy_8 = intrins_24.y;
    float _S1333 = _S1332.differential_0.y * fy_8;
    *&(((&J_8)->rows + (int(0)))->x) = _S1332.differential_0.x * fx_8;
    *&(((&J_8)->rows + (int(1)))->x) = _S1333;
    float2  _S1334 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1335;
    (&_S1335)->primal_0 = _S1316;
    (&_S1335)->differential_0 = _S1334;
    DiffPair_float_0 _S1336 = s_fwd_length_impl_0(&_S1335);
    DiffPair_float_0 _S1337;
    (&_S1337)->primal_0 = _S1336.primal_0;
    (&_S1337)->differential_0 = _S1336.differential_0;
    DiffPair_float_0 _S1338;
    (&_S1338)->primal_0 = _S1320;
    (&_S1338)->differential_0 = 0.0f;
    DiffPair_float_0 _S1339 = _d_atan2_0(&_S1337, &_S1338);
    if((_S1339.primal_0) < 0.00100000004749745f)
    {
        float _S1340 = _S1339.differential_0 * _S1339.primal_0;
        float _S1341 = 1.0f - _S1339.primal_0 * _S1339.primal_0 / 3.0f;
        float _S1342 = ((0.0f - (_S1340 + _S1340) * 0.3333333432674408f) * _S1320 - _S1341 * 0.0f) / (_S1320 * _S1320);
        k_12 = _S1341 / _S1320;
        s_diff_k_4 = _S1342;
    }
    else
    {
        float _S1343 = (_S1339.differential_0 * _S1336.primal_0 - _S1339.primal_0 * _S1336.differential_0) / (_S1336.primal_0 * _S1336.primal_0);
        k_12 = _S1339.primal_0 / _S1336.primal_0;
        s_diff_k_4 = _S1343;
    }
    float2  _S1344 = _S1316 * make_float2 (k_12);
    float2  _S1345 = _S1334 * make_float2 (k_12) + make_float2 (s_diff_k_4) * _S1316;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1346;
    (&_S1346)->primal_0 = _S1344;
    (&_S1346)->differential_0 = _S1345;
    FixedArray<float, 8>  _S1347 = dist_coeffs_37;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1348 = s_fwd_DistThinPrism_distort_0(&_S1346, &_S1347);
    float _S1349 = _S1348.differential_0.y * fy_8;
    *&(((&J_8)->rows + (int(0)))->y) = _S1348.differential_0.x * fx_8;
    *&(((&J_8)->rows + (int(1)))->y) = _S1349;
    float2  _S1350 = make_float2 (0.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1351;
    (&_S1351)->primal_0 = _S1316;
    (&_S1351)->differential_0 = _S1350;
    DiffPair_float_0 _S1352 = s_fwd_length_impl_0(&_S1351);
    DiffPair_float_0 _S1353;
    (&_S1353)->primal_0 = _S1352.primal_0;
    (&_S1353)->differential_0 = _S1352.differential_0;
    DiffPair_float_0 _S1354;
    (&_S1354)->primal_0 = _S1320;
    (&_S1354)->differential_0 = 1.0f;
    DiffPair_float_0 _S1355 = _d_atan2_0(&_S1353, &_S1354);
    if((_S1355.primal_0) < 0.00100000004749745f)
    {
        float _S1356 = _S1355.differential_0 * _S1355.primal_0;
        float _S1357 = 1.0f - _S1355.primal_0 * _S1355.primal_0 / 3.0f;
        float _S1358 = ((0.0f - (_S1356 + _S1356) * 0.3333333432674408f) * _S1320 - _S1357) / (_S1320 * _S1320);
        k_12 = _S1357 / _S1320;
        s_diff_k_4 = _S1358;
    }
    else
    {
        float _S1359 = (_S1355.differential_0 * _S1352.primal_0 - _S1355.primal_0 * _S1352.differential_0) / (_S1352.primal_0 * _S1352.primal_0);
        k_12 = _S1355.primal_0 / _S1352.primal_0;
        s_diff_k_4 = _S1359;
    }
    float2  _S1360 = _S1316 * make_float2 (k_12);
    float2  _S1361 = _S1350 * make_float2 (k_12) + make_float2 (s_diff_k_4) * _S1316;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1362;
    (&_S1362)->primal_0 = _S1360;
    (&_S1362)->differential_0 = _S1361;
    FixedArray<float, 8>  _S1363 = dist_coeffs_37;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1364 = s_fwd_DistThinPrism_distort_0(&_S1362, &_S1363);
    float _S1365 = _S1364.differential_0.y * fy_8;
    *&(((&J_8)->rows + (int(0)))->z) = _S1364.differential_0.x * fx_8;
    *&(((&J_8)->rows + (int(1)))->z) = _S1365;
    return J_8;
}

inline __device__ Matrix<float, 2, 3>  equisolid_proj_jac_prism(float3  p_view_19, float4  intrins_25, FixedArray<float, 8>  dist_coeffs_38)
{
    Matrix<float, 2, 3>  J_9;
    float2  _S1366 = float2 {p_view_19.x, p_view_19.y};
    float2  _S1367 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1368;
    (&_S1368)->primal_0 = _S1366;
    (&_S1368)->differential_0 = _S1367;
    DiffPair_float_0 _S1369 = s_fwd_length_impl_0(&_S1368);
    float _S1370 = p_view_19.z;
    DiffPair_float_0 _S1371;
    (&_S1371)->primal_0 = _S1369.primal_0;
    (&_S1371)->differential_0 = _S1369.differential_0;
    DiffPair_float_0 _S1372;
    (&_S1372)->primal_0 = _S1370;
    (&_S1372)->differential_0 = 0.0f;
    DiffPair_float_0 _S1373 = _d_atan2_0(&_S1371, &_S1372);
    float k_13;
    float s_diff_k_5;
    if((_S1369.primal_0) < 9.99999997475242708e-07f)
    {
        float _S1374 = _S1373.differential_0 * _S1373.primal_0;
        float _S1375 = 1.0f - _S1373.primal_0 * _S1373.primal_0 / 24.0f;
        float _S1376 = ((0.0f - (_S1374 + _S1374) * 0.0416666679084301f) * _S1370 - _S1375 * 0.0f) / (_S1370 * _S1370);
        k_13 = _S1375 / _S1370;
        s_diff_k_5 = _S1376;
    }
    else
    {
        float _S1377 = _S1373.differential_0 * 0.5f;
        DiffPair_float_0 _S1378;
        (&_S1378)->primal_0 = 0.5f * _S1373.primal_0;
        (&_S1378)->differential_0 = _S1377;
        DiffPair_float_0 _S1379 = _d_sin_0(&_S1378);
        float _S1380 = 2.0f * _S1379.primal_0;
        float _S1381 = (_S1379.differential_0 * 2.0f * _S1369.primal_0 - _S1380 * _S1369.differential_0) / (_S1369.primal_0 * _S1369.primal_0);
        k_13 = _S1380 / _S1369.primal_0;
        s_diff_k_5 = _S1381;
    }
    float2  _S1382 = _S1366 * make_float2 (k_13);
    float2  _S1383 = _S1367 * make_float2 (k_13) + make_float2 (s_diff_k_5) * _S1366;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1384;
    (&_S1384)->primal_0 = _S1382;
    (&_S1384)->differential_0 = _S1383;
    FixedArray<float, 8>  _S1385 = dist_coeffs_38;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1386 = s_fwd_DistThinPrism_distort_0(&_S1384, &_S1385);
    float fx_9 = intrins_25.x;
    float fy_9 = intrins_25.y;
    float _S1387 = _S1386.differential_0.y * fy_9;
    *&(((&J_9)->rows + (int(0)))->x) = _S1386.differential_0.x * fx_9;
    *&(((&J_9)->rows + (int(1)))->x) = _S1387;
    float2  _S1388 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1389;
    (&_S1389)->primal_0 = _S1366;
    (&_S1389)->differential_0 = _S1388;
    DiffPair_float_0 _S1390 = s_fwd_length_impl_0(&_S1389);
    DiffPair_float_0 _S1391;
    (&_S1391)->primal_0 = _S1390.primal_0;
    (&_S1391)->differential_0 = _S1390.differential_0;
    DiffPair_float_0 _S1392;
    (&_S1392)->primal_0 = _S1370;
    (&_S1392)->differential_0 = 0.0f;
    DiffPair_float_0 _S1393 = _d_atan2_0(&_S1391, &_S1392);
    if((_S1390.primal_0) < 9.99999997475242708e-07f)
    {
        float _S1394 = _S1393.differential_0 * _S1393.primal_0;
        float _S1395 = 1.0f - _S1393.primal_0 * _S1393.primal_0 / 24.0f;
        float _S1396 = ((0.0f - (_S1394 + _S1394) * 0.0416666679084301f) * _S1370 - _S1395 * 0.0f) / (_S1370 * _S1370);
        k_13 = _S1395 / _S1370;
        s_diff_k_5 = _S1396;
    }
    else
    {
        float _S1397 = _S1393.differential_0 * 0.5f;
        DiffPair_float_0 _S1398;
        (&_S1398)->primal_0 = 0.5f * _S1393.primal_0;
        (&_S1398)->differential_0 = _S1397;
        DiffPair_float_0 _S1399 = _d_sin_0(&_S1398);
        float _S1400 = 2.0f * _S1399.primal_0;
        float _S1401 = (_S1399.differential_0 * 2.0f * _S1390.primal_0 - _S1400 * _S1390.differential_0) / (_S1390.primal_0 * _S1390.primal_0);
        k_13 = _S1400 / _S1390.primal_0;
        s_diff_k_5 = _S1401;
    }
    float2  _S1402 = _S1366 * make_float2 (k_13);
    float2  _S1403 = _S1388 * make_float2 (k_13) + make_float2 (s_diff_k_5) * _S1366;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1404;
    (&_S1404)->primal_0 = _S1402;
    (&_S1404)->differential_0 = _S1403;
    FixedArray<float, 8>  _S1405 = dist_coeffs_38;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1406 = s_fwd_DistThinPrism_distort_0(&_S1404, &_S1405);
    float _S1407 = _S1406.differential_0.y * fy_9;
    *&(((&J_9)->rows + (int(0)))->y) = _S1406.differential_0.x * fx_9;
    *&(((&J_9)->rows + (int(1)))->y) = _S1407;
    float2  _S1408 = make_float2 (0.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1409;
    (&_S1409)->primal_0 = _S1366;
    (&_S1409)->differential_0 = _S1408;
    DiffPair_float_0 _S1410 = s_fwd_length_impl_0(&_S1409);
    DiffPair_float_0 _S1411;
    (&_S1411)->primal_0 = _S1410.primal_0;
    (&_S1411)->differential_0 = _S1410.differential_0;
    DiffPair_float_0 _S1412;
    (&_S1412)->primal_0 = _S1370;
    (&_S1412)->differential_0 = 1.0f;
    DiffPair_float_0 _S1413 = _d_atan2_0(&_S1411, &_S1412);
    if((_S1410.primal_0) < 9.99999997475242708e-07f)
    {
        float _S1414 = _S1413.differential_0 * _S1413.primal_0;
        float _S1415 = 1.0f - _S1413.primal_0 * _S1413.primal_0 / 24.0f;
        float _S1416 = ((0.0f - (_S1414 + _S1414) * 0.0416666679084301f) * _S1370 - _S1415) / (_S1370 * _S1370);
        k_13 = _S1415 / _S1370;
        s_diff_k_5 = _S1416;
    }
    else
    {
        float _S1417 = _S1413.differential_0 * 0.5f;
        DiffPair_float_0 _S1418;
        (&_S1418)->primal_0 = 0.5f * _S1413.primal_0;
        (&_S1418)->differential_0 = _S1417;
        DiffPair_float_0 _S1419 = _d_sin_0(&_S1418);
        float _S1420 = 2.0f * _S1419.primal_0;
        float _S1421 = (_S1419.differential_0 * 2.0f * _S1410.primal_0 - _S1420 * _S1410.differential_0) / (_S1410.primal_0 * _S1410.primal_0);
        k_13 = _S1420 / _S1410.primal_0;
        s_diff_k_5 = _S1421;
    }
    float2  _S1422 = _S1366 * make_float2 (k_13);
    float2  _S1423 = _S1408 * make_float2 (k_13) + make_float2 (s_diff_k_5) * _S1366;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1424;
    (&_S1424)->primal_0 = _S1422;
    (&_S1424)->differential_0 = _S1423;
    FixedArray<float, 8>  _S1425 = dist_coeffs_38;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1426 = s_fwd_DistThinPrism_distort_0(&_S1424, &_S1425);
    float _S1427 = _S1426.differential_0.y * fy_9;
    *&(((&J_9)->rows + (int(0)))->z) = _S1426.differential_0.x * fx_9;
    *&(((&J_9)->rows + (int(1)))->z) = _S1427;
    return J_9;
}

inline __device__ float2  distort_point_prism(float2  uv_32, int camera_model_14, FixedArray<float, 8>  dist_coeffs_39)
{
    float2  _S1428;
    for(;;)
    {
        if(camera_model_14 == int(3))
        {
            _S1428 = uv_32;
            break;
        }
        float k_14;
        if(camera_model_14 == int(1))
        {
            float r_96 = length_0(uv_32);
            float theta_14 = (F32_atan((r_96)));
            if(r_96 < 0.00100000004749745f)
            {
                k_14 = 1.0f - theta_14 * theta_14 / 6.0f;
            }
            else
            {
                k_14 = theta_14 / r_96;
            }
            _S1428 = uv_32 * make_float2 (k_14);
        }
        else
        {
            if(camera_model_14 == int(2))
            {
                float r_97 = length_0(uv_32);
                float theta_15 = (F32_atan((r_97)));
                if(r_97 < 0.00100000004749745f)
                {
                    k_14 = 1.0f - theta_15 * theta_15 / 24.0f;
                }
                else
                {
                    k_14 = 2.0f * (F32_sin((0.5f * theta_15))) / r_97;
                }
                _S1428 = uv_32 * make_float2 (k_14);
            }
            else
            {
                _S1428 = uv_32;
            }
        }
        FixedArray<float, 8>  _S1429 = dist_coeffs_39;
        float2  _S1430 = DistThinPrism_distort_0(_S1428, &_S1429);
        _S1428 = _S1430;
        break;
    }
    return _S1428;
}

inline __device__ bool undistort_point_prism(float2  uv_33, int camera_model_15, FixedArray<float, 8>  dist_coeffs_40, float2  * uv_undist_6)
{
    bool _S1431;
    for(;;)
    {
        *uv_undist_6 = make_float2 (0.0f);
        if(camera_model_15 == int(3))
        {
            float lon_4 = uv_33.x;
            float lat_38 = uv_33.y;
            float cl_38 = (F32_cos((lat_38)));
            *uv_undist_6 = make_float2 (cl_38 * (F32_sin((lon_4))), (F32_sin((lat_38)))) / make_float2 ((F32_max((cl_38 * (F32_cos((lon_4)))), (9.999999960041972e-13f))));
            _S1431 = true;
            break;
        }
        FixedArray<float, 8>  _S1432 = dist_coeffs_40;
        float2  uv_u_38;
        bool _S1433 = undistort_point_2(uv_33, &_S1432, int(8), &uv_u_38);
        if(!_S1433)
        {
            _S1431 = false;
            break;
        }
        float2  _S1434 = uv_u_38;
        float3  raydir_6;
        if(camera_model_15 == int(1))
        {
            float r_98 = length_0(_S1434);
            float s_10;
            if(r_98 < 0.00100000004749745f)
            {
                s_10 = 1.0f - r_98 * r_98 / 6.0f;
            }
            else
            {
                s_10 = (F32_sin((r_98))) / r_98;
            }
            raydir_6 = make_float3 ((_S1434 * make_float2 (s_10)).x, (_S1434 * make_float2 (s_10)).y, (F32_cos((r_98))));
        }
        else
        {
            if(camera_model_15 == int(2))
            {
                float r_99 = length_0(_S1434);
                raydir_6 = make_float3 ((_S1434 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_99 * r_99)))))))).x, (_S1434 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_99 * r_99)))))))).y, 1.0f - 0.5f * r_99 * r_99);
            }
            else
            {
                raydir_6 = make_float3 (_S1434.x, _S1434.y, 1.0f);
            }
        }
        *uv_undist_6 = float2 {raydir_6.x, raydir_6.y} / make_float2 ((F32_max((raydir_6.z), (9.999999960041972e-13f))));
        _S1431 = true;
        break;
    }
    return _S1431;
}

inline __device__ bool unproject_point_prism(float2  uv_34, int camera_model_16, FixedArray<float, 8>  dist_coeffs_41, float3  * raydir_7)
{
    bool _S1435;
    for(;;)
    {
        if(camera_model_16 == int(4))
        {
            *raydir_7 = make_float3 (0.0f, 0.0f, 1.0f);
            _S1435 = true;
            break;
        }
        int3  _S1436 = make_int3 (int(0));
        float3  _S1437 = make_float3 ((float)_S1436.x, (float)_S1436.y, (float)_S1436.z);
        *raydir_7 = _S1437;
        if(camera_model_16 == int(3))
        {
            float lon_5 = uv_34.x;
            float lat_39 = uv_34.y;
            float cl_39 = (F32_cos((lat_39)));
            *raydir_7 = make_float3 (cl_39 * (F32_sin((lon_5))), (F32_sin((lat_39))), cl_39 * (F32_cos((lon_5))));
            _S1435 = true;
            break;
        }
        FixedArray<float, 8>  _S1438 = dist_coeffs_41;
        float2  uv_u_39;
        bool _S1439 = undistort_point_2(uv_34, &_S1438, int(8), &uv_u_39);
        if(!_S1439)
        {
            _S1435 = false;
            break;
        }
        float2  _S1440 = uv_u_39;
        if(camera_model_16 == int(1))
        {
            float r_100 = length_0(_S1440);
            float s_11;
            if(r_100 < 0.00100000004749745f)
            {
                s_11 = 1.0f - r_100 * r_100 / 6.0f;
            }
            else
            {
                s_11 = (F32_sin((r_100))) / r_100;
            }
            *raydir_7 = make_float3 ((_S1440 * make_float2 (s_11)).x, (_S1440 * make_float2 (s_11)).y, (F32_cos((r_100))));
        }
        else
        {
            if(camera_model_16 == int(2))
            {
                float r_101 = length_0(_S1440);
                *raydir_7 = make_float3 ((_S1440 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_101 * r_101)))))))).x, (_S1440 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_101 * r_101)))))))).y, 1.0f - 0.5f * r_101 * r_101);
            }
            else
            {
                *raydir_7 = make_float3 (_S1440.x, _S1440.y, 1.0f);
            }
        }
        _S1435 = true;
        break;
    }
    return _S1435;
}

inline __device__ bool generate_ray_prism(float2  uv_35, int camera_model_17, FixedArray<float, 8>  dist_coeffs_42, float3  * raydir_8)
{
    bool _S1441;
    for(;;)
    {
        if(camera_model_17 == int(4))
        {
            *raydir_8 = make_float3 (0.0f, 0.0f, 1.0f);
            _S1441 = true;
            break;
        }
        if(camera_model_17 == int(3))
        {
            float _S1442 = uv_35.x;
            if((F32_abs((_S1442))) > 3.14159274101257324f)
            {
                _S1441 = true;
            }
            else
            {
                _S1441 = (F32_abs((uv_35.y))) > 1.57079637050628662f;
            }
            if(_S1441)
            {
                int3  _S1443 = make_int3 (int(0));
                float3  _S1444 = make_float3 ((float)_S1443.x, (float)_S1443.y, (float)_S1443.z);
                *raydir_8 = _S1444;
                _S1441 = false;
                break;
            }
            float lat_40 = uv_35.y;
            float cl_40 = (F32_cos((lat_40)));
            *raydir_8 = make_float3 (cl_40 * (F32_sin((_S1442))), (F32_sin((lat_40))), cl_40 * (F32_cos((_S1442))));
            _S1441 = true;
            break;
        }
        FixedArray<float, 8>  _S1445 = dist_coeffs_42;
        float2  uv_u_40;
        bool _S1446 = undistort_point_2(uv_35, &_S1445, int(8), &uv_u_40);
        if(!_S1446)
        {
            int3  _S1447 = make_int3 (int(0));
            float3  _S1448 = make_float3 ((float)_S1447.x, (float)_S1447.y, (float)_S1447.z);
            *raydir_8 = _S1448;
            _S1441 = false;
            break;
        }
        float2  _S1449 = uv_u_40;
        if(camera_model_17 == int(1))
        {
            float r_102 = length_0(_S1449);
            if(r_102 >= 3.14159274101257324f)
            {
                int3  _S1450 = make_int3 (int(0));
                float3  _S1451 = make_float3 ((float)_S1450.x, (float)_S1450.y, (float)_S1450.z);
                *raydir_8 = _S1451;
                _S1441 = false;
                break;
            }
            float s_12;
            if(r_102 < 0.00100000004749745f)
            {
                s_12 = 1.0f - r_102 * r_102 / 6.0f;
            }
            else
            {
                s_12 = (F32_sin((r_102))) / r_102;
            }
            *raydir_8 = make_float3 ((_S1449 * make_float2 (s_12)).x, (_S1449 * make_float2 (s_12)).y, (F32_cos((r_102))));
        }
        else
        {
            if(camera_model_17 == int(2))
            {
                float r_103 = length_0(_S1449);
                if(r_103 >= 2.0f)
                {
                    int3  _S1452 = make_int3 (int(0));
                    float3  _S1453 = make_float3 ((float)_S1452.x, (float)_S1452.y, (float)_S1452.z);
                    *raydir_8 = _S1453;
                    _S1441 = false;
                    break;
                }
                *raydir_8 = make_float3 ((_S1449 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_103 * r_103)))))))).x, (_S1449 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_103 * r_103)))))))).y, 1.0f - 0.5f * r_103 * r_103);
            }
            else
            {
                *raydir_8 = make_float3 (_S1449.x, _S1449.y, 1.0f);
            }
        }
        *raydir_8 = normalize_0(*raydir_8);
        _S1441 = true;
        break;
    }
    return _S1441;
}

inline __device__ bool pixel_rect_quad_prism(int camera_model_18, float4  intrins_26, FixedArray<float, 8>  dist_coeffs_43, float2  lo_6, float2  hi_6, float3  * q0_6, float3  * q1_6, float3  * q2_6, float3  * q3_6)
{
    FixedArray<float, 8>  _S1454 = dist_coeffs_43;
    bool _S1455 = pixel_rect_quad_2(camera_model_18, intrins_26, &_S1454, lo_6, hi_6, q0_6, q1_6, q2_6, q3_6);
    return _S1455;
}

inline __device__ bool is_valid_distortion_polar(float2  uv_36, FixedArray<float, 58>  dist_coeffs_44)
{
    float2  _S1456 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1457;
    (&_S1457)->primal_0 = uv_36;
    (&_S1457)->differential_0 = _S1456;
    FixedArray<float, 58>  _S1458 = dist_coeffs_44;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1459 = s_fwd_DistKBPolarSpline_distort_0(&_S1457, &_S1458);
    float2  _S1460 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1461;
    (&_S1461)->primal_0 = uv_36;
    (&_S1461)->differential_0 = _S1460;
    FixedArray<float, 58>  _S1462 = dist_coeffs_44;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1463 = s_fwd_DistKBPolarSpline_distort_0(&_S1461, &_S1462);
    Matrix<float, 2, 2>  _S1464 = transpose_1(makeMatrix<float, 2, 2> (_S1459.differential_0, _S1463.differential_0));
    float _S1465 = (F32_min((determinant_0(_S1464)), ((F32_min((_S1464.rows[int(0)].x), (_S1464.rows[int(1)].y))))));
    bool _S1466;
    if(_S1465 > 0.25f)
    {
        _S1466 = _S1465 < 4.0f;
    }
    else
    {
        _S1466 = false;
    }
    if(_S1466)
    {
        FixedArray<float, 58>  _S1467 = dist_coeffs_44;
        float2  _S1468 = DistKBPolarSpline_distort_0(uv_36, &_S1467);
        _S1466 = (dot_0(uv_36, _S1468)) >= 0.0f;
    }
    else
    {
        _S1466 = false;
    }
    return _S1466;
}

inline __device__ bool persp_proj_nav_polar(float3  p_view_20, float4  intrins_27, FixedArray<float, 58>  dist_coeffs_45, float2  * uv_37)
{
    bool _S1469;
    for(;;)
    {
        float2  _S1470 = float2 {p_view_20.x, p_view_20.y};
        float _S1471 = p_view_20.z;
        float2  uv0_3 = _S1470 / make_float2 (_S1471);
        if(_S1471 < 0.0f)
        {
            _S1469 = true;
        }
        else
        {
            float2  _S1472 = make_float2 (1.0f, 0.0f);
            DiffPair_vectorx3Cfloatx2C2x3E_0 _S1473;
            (&_S1473)->primal_0 = uv0_3;
            (&_S1473)->differential_0 = _S1472;
            FixedArray<float, 58>  _S1474 = dist_coeffs_45;
            DiffPair_vectorx3Cfloatx2C2x3E_0 _S1475 = s_fwd_DistKBPolarSpline_distort_0(&_S1473, &_S1474);
            float2  _S1476 = make_float2 (0.0f, 1.0f);
            DiffPair_vectorx3Cfloatx2C2x3E_0 _S1477;
            (&_S1477)->primal_0 = uv0_3;
            (&_S1477)->differential_0 = _S1476;
            FixedArray<float, 58>  _S1478 = dist_coeffs_45;
            DiffPair_vectorx3Cfloatx2C2x3E_0 _S1479 = s_fwd_DistKBPolarSpline_distort_0(&_S1477, &_S1478);
            Matrix<float, 2, 2>  _S1480 = transpose_1(makeMatrix<float, 2, 2> (_S1475.differential_0, _S1479.differential_0));
            float _S1481 = (F32_min((determinant_0(_S1480)), ((F32_min((_S1480.rows[int(0)].x), (_S1480.rows[int(1)].y))))));
            if(_S1481 > 0.25f)
            {
                _S1469 = _S1481 < 4.0f;
            }
            else
            {
                _S1469 = false;
            }
            if(_S1469)
            {
                FixedArray<float, 58>  _S1482 = dist_coeffs_45;
                float2  _S1483 = DistKBPolarSpline_distort_0(uv0_3, &_S1482);
                _S1469 = (dot_0(uv0_3, _S1483)) >= 0.0f;
            }
            else
            {
                _S1469 = false;
            }
            _S1469 = !_S1469;
        }
        if(_S1469)
        {
            *uv_37 = uv0_3;
            _S1469 = false;
            break;
        }
        float2  uv_38 = _S1470 / make_float2 (_S1471);
        FixedArray<float, 58>  _S1484 = dist_coeffs_45;
        float2  _S1485 = DistKBPolarSpline_distort_0(uv_38, &_S1484);
        *uv_37 = make_float2 (intrins_27.x * _S1485.x + intrins_27.z, intrins_27.y * _S1485.y + intrins_27.w);
        _S1469 = true;
        break;
    }
    return _S1469;
}

inline __device__ bool fisheye_proj_nav_polar(float3  p_view_21, float4  intrins_28, FixedArray<float, 58>  dist_coeffs_46, float2  * uv_39)
{
    bool _S1486;
    for(;;)
    {
        float2  _S1487 = float2 {p_view_21.x, p_view_21.y};
        float r_104 = length_0(_S1487);
        float _S1488 = p_view_21.z;
        float theta_16 = (F32_atan2((r_104), (_S1488)));
        bool _S1489 = theta_16 < 0.00100000004749745f;
        float k_15;
        if(_S1489)
        {
            k_15 = (1.0f - theta_16 * theta_16 / 3.0f) / _S1488;
        }
        else
        {
            k_15 = theta_16 / r_104;
        }
        float2  _S1490 = _S1487 * make_float2 (k_15);
        float2  _S1491 = make_float2 (1.0f, 0.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1492;
        (&_S1492)->primal_0 = _S1490;
        (&_S1492)->differential_0 = _S1491;
        FixedArray<float, 58>  _S1493 = dist_coeffs_46;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1494 = s_fwd_DistKBPolarSpline_distort_0(&_S1492, &_S1493);
        float2  _S1495 = make_float2 (0.0f, 1.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1496;
        (&_S1496)->primal_0 = _S1490;
        (&_S1496)->differential_0 = _S1495;
        FixedArray<float, 58>  _S1497 = dist_coeffs_46;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1498 = s_fwd_DistKBPolarSpline_distort_0(&_S1496, &_S1497);
        Matrix<float, 2, 2>  _S1499 = transpose_1(makeMatrix<float, 2, 2> (_S1494.differential_0, _S1498.differential_0));
        float _S1500 = (F32_min((determinant_0(_S1499)), ((F32_min((_S1499.rows[int(0)].x), (_S1499.rows[int(1)].y))))));
        if(_S1500 > 0.25f)
        {
            _S1486 = _S1500 < 4.0f;
        }
        else
        {
            _S1486 = false;
        }
        if(_S1486)
        {
            FixedArray<float, 58>  _S1501 = dist_coeffs_46;
            float2  _S1502 = DistKBPolarSpline_distort_0(_S1490, &_S1501);
            _S1486 = (dot_0(_S1490, _S1502)) >= 0.0f;
        }
        else
        {
            _S1486 = false;
        }
        if(!_S1486)
        {
            *uv_39 = _S1490;
            _S1486 = false;
            break;
        }
        if(_S1489)
        {
            k_15 = (1.0f - theta_16 * theta_16 / 3.0f) / _S1488;
        }
        else
        {
            k_15 = theta_16 / r_104;
        }
        float2  _S1503 = _S1487 * make_float2 (k_15);
        FixedArray<float, 58>  _S1504 = dist_coeffs_46;
        float2  _S1505 = DistKBPolarSpline_distort_0(_S1503, &_S1504);
        *uv_39 = make_float2 (intrins_28.x * _S1505.x + intrins_28.z, intrins_28.y * _S1505.y + intrins_28.w);
        _S1486 = true;
        break;
    }
    return _S1486;
}

inline __device__ bool equisolid_proj_nav_polar(float3  p_view_22, float4  intrins_29, FixedArray<float, 58>  dist_coeffs_47, float2  * uv_40)
{
    bool _S1506;
    for(;;)
    {
        float2  _S1507 = float2 {p_view_22.x, p_view_22.y};
        float r_105 = length_0(_S1507);
        float _S1508 = p_view_22.z;
        float theta_17 = (F32_atan2((r_105), (_S1508)));
        bool _S1509 = r_105 < 9.99999997475242708e-07f;
        float k_16;
        if(_S1509)
        {
            k_16 = (1.0f - theta_17 * theta_17 / 24.0f) / _S1508;
        }
        else
        {
            k_16 = 2.0f * (F32_sin((0.5f * theta_17))) / r_105;
        }
        float2  _S1510 = _S1507 * make_float2 (k_16);
        float2  _S1511 = make_float2 (1.0f, 0.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1512;
        (&_S1512)->primal_0 = _S1510;
        (&_S1512)->differential_0 = _S1511;
        FixedArray<float, 58>  _S1513 = dist_coeffs_47;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1514 = s_fwd_DistKBPolarSpline_distort_0(&_S1512, &_S1513);
        float2  _S1515 = make_float2 (0.0f, 1.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1516;
        (&_S1516)->primal_0 = _S1510;
        (&_S1516)->differential_0 = _S1515;
        FixedArray<float, 58>  _S1517 = dist_coeffs_47;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S1518 = s_fwd_DistKBPolarSpline_distort_0(&_S1516, &_S1517);
        Matrix<float, 2, 2>  _S1519 = transpose_1(makeMatrix<float, 2, 2> (_S1514.differential_0, _S1518.differential_0));
        float _S1520 = (F32_min((determinant_0(_S1519)), ((F32_min((_S1519.rows[int(0)].x), (_S1519.rows[int(1)].y))))));
        if(_S1520 > 0.25f)
        {
            _S1506 = _S1520 < 4.0f;
        }
        else
        {
            _S1506 = false;
        }
        if(_S1506)
        {
            FixedArray<float, 58>  _S1521 = dist_coeffs_47;
            float2  _S1522 = DistKBPolarSpline_distort_0(_S1510, &_S1521);
            _S1506 = (dot_0(_S1510, _S1522)) >= 0.0f;
        }
        else
        {
            _S1506 = false;
        }
        if(!_S1506)
        {
            *uv_40 = _S1510;
            _S1506 = false;
            break;
        }
        if(_S1509)
        {
            k_16 = (1.0f - theta_17 * theta_17 / 24.0f) / _S1508;
        }
        else
        {
            k_16 = 2.0f * (F32_sin((0.5f * theta_17))) / r_105;
        }
        float2  _S1523 = _S1507 * make_float2 (k_16);
        FixedArray<float, 58>  _S1524 = dist_coeffs_47;
        float2  _S1525 = DistKBPolarSpline_distort_0(_S1523, &_S1524);
        *uv_40 = make_float2 (intrins_29.x * _S1525.x + intrins_29.z, intrins_29.y * _S1525.y + intrins_29.w);
        _S1506 = true;
        break;
    }
    return _S1506;
}

inline __device__ Matrix<float, 2, 3>  persp_proj_jac_polar(float3  p_view_23, float4  intrins_30, FixedArray<float, 58>  dist_coeffs_48)
{
    float2  _S1526 = float2 {p_view_23.x, p_view_23.y};
    float _S1527 = p_view_23.z;
    float2  _S1528 = _S1526 * make_float2 (0.0f);
    float _S1529 = _S1527 * _S1527;
    float2  s_diff_uv_9 = (make_float2 (1.0f, 0.0f) * make_float2 (_S1527) - _S1528) / make_float2 (_S1529);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1530;
    (&_S1530)->primal_0 = _S1526 / make_float2 (_S1527);
    (&_S1530)->differential_0 = s_diff_uv_9;
    FixedArray<float, 58>  _S1531 = dist_coeffs_48;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1532 = s_fwd_DistKBPolarSpline_distort_0(&_S1530, &_S1531);
    float fx_10 = intrins_30.x;
    float fy_10 = intrins_30.y;
    float _S1533 = _S1532.differential_0.y * fy_10;
    Matrix<float, 2, 3>  J_10;
    *&(((&J_10)->rows + (int(0)))->x) = _S1532.differential_0.x * fx_10;
    *&(((&J_10)->rows + (int(1)))->x) = _S1533;
    float2  s_diff_uv_10 = (make_float2 (0.0f, 1.0f) * make_float2 (_S1527) - _S1528) / make_float2 (_S1529);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1534;
    (&_S1534)->primal_0 = _S1526 / make_float2 (_S1527);
    (&_S1534)->differential_0 = s_diff_uv_10;
    FixedArray<float, 58>  _S1535 = dist_coeffs_48;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1536 = s_fwd_DistKBPolarSpline_distort_0(&_S1534, &_S1535);
    float _S1537 = _S1536.differential_0.y * fy_10;
    *&(((&J_10)->rows + (int(0)))->y) = _S1536.differential_0.x * fx_10;
    *&(((&J_10)->rows + (int(1)))->y) = _S1537;
    float2  s_diff_uv_11 = (make_float2 (0.0f, 0.0f) * make_float2 (_S1527) - _S1526) / make_float2 (_S1529);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1538;
    (&_S1538)->primal_0 = _S1526 / make_float2 (_S1527);
    (&_S1538)->differential_0 = s_diff_uv_11;
    FixedArray<float, 58>  _S1539 = dist_coeffs_48;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1540 = s_fwd_DistKBPolarSpline_distort_0(&_S1538, &_S1539);
    float _S1541 = _S1540.differential_0.y * fy_10;
    *&(((&J_10)->rows + (int(0)))->z) = _S1540.differential_0.x * fx_10;
    *&(((&J_10)->rows + (int(1)))->z) = _S1541;
    return J_10;
}

inline __device__ Matrix<float, 2, 3>  fisheye_proj_jac_polar(float3  p_view_24, float4  intrins_31, FixedArray<float, 58>  dist_coeffs_49)
{
    Matrix<float, 2, 3>  J_11;
    float2  _S1542 = float2 {p_view_24.x, p_view_24.y};
    float2  _S1543 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1544;
    (&_S1544)->primal_0 = _S1542;
    (&_S1544)->differential_0 = _S1543;
    DiffPair_float_0 _S1545 = s_fwd_length_impl_0(&_S1544);
    float _S1546 = p_view_24.z;
    DiffPair_float_0 _S1547;
    (&_S1547)->primal_0 = _S1545.primal_0;
    (&_S1547)->differential_0 = _S1545.differential_0;
    DiffPair_float_0 _S1548;
    (&_S1548)->primal_0 = _S1546;
    (&_S1548)->differential_0 = 0.0f;
    DiffPair_float_0 _S1549 = _d_atan2_0(&_S1547, &_S1548);
    float k_17;
    float s_diff_k_6;
    if((_S1549.primal_0) < 0.00100000004749745f)
    {
        float _S1550 = _S1549.differential_0 * _S1549.primal_0;
        float _S1551 = 1.0f - _S1549.primal_0 * _S1549.primal_0 / 3.0f;
        float _S1552 = ((0.0f - (_S1550 + _S1550) * 0.3333333432674408f) * _S1546 - _S1551 * 0.0f) / (_S1546 * _S1546);
        k_17 = _S1551 / _S1546;
        s_diff_k_6 = _S1552;
    }
    else
    {
        float _S1553 = (_S1549.differential_0 * _S1545.primal_0 - _S1549.primal_0 * _S1545.differential_0) / (_S1545.primal_0 * _S1545.primal_0);
        k_17 = _S1549.primal_0 / _S1545.primal_0;
        s_diff_k_6 = _S1553;
    }
    float2  _S1554 = _S1542 * make_float2 (k_17);
    float2  _S1555 = _S1543 * make_float2 (k_17) + make_float2 (s_diff_k_6) * _S1542;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1556;
    (&_S1556)->primal_0 = _S1554;
    (&_S1556)->differential_0 = _S1555;
    FixedArray<float, 58>  _S1557 = dist_coeffs_49;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1558 = s_fwd_DistKBPolarSpline_distort_0(&_S1556, &_S1557);
    float fx_11 = intrins_31.x;
    float fy_11 = intrins_31.y;
    float _S1559 = _S1558.differential_0.y * fy_11;
    *&(((&J_11)->rows + (int(0)))->x) = _S1558.differential_0.x * fx_11;
    *&(((&J_11)->rows + (int(1)))->x) = _S1559;
    float2  _S1560 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1561;
    (&_S1561)->primal_0 = _S1542;
    (&_S1561)->differential_0 = _S1560;
    DiffPair_float_0 _S1562 = s_fwd_length_impl_0(&_S1561);
    DiffPair_float_0 _S1563;
    (&_S1563)->primal_0 = _S1562.primal_0;
    (&_S1563)->differential_0 = _S1562.differential_0;
    DiffPair_float_0 _S1564;
    (&_S1564)->primal_0 = _S1546;
    (&_S1564)->differential_0 = 0.0f;
    DiffPair_float_0 _S1565 = _d_atan2_0(&_S1563, &_S1564);
    if((_S1565.primal_0) < 0.00100000004749745f)
    {
        float _S1566 = _S1565.differential_0 * _S1565.primal_0;
        float _S1567 = 1.0f - _S1565.primal_0 * _S1565.primal_0 / 3.0f;
        float _S1568 = ((0.0f - (_S1566 + _S1566) * 0.3333333432674408f) * _S1546 - _S1567 * 0.0f) / (_S1546 * _S1546);
        k_17 = _S1567 / _S1546;
        s_diff_k_6 = _S1568;
    }
    else
    {
        float _S1569 = (_S1565.differential_0 * _S1562.primal_0 - _S1565.primal_0 * _S1562.differential_0) / (_S1562.primal_0 * _S1562.primal_0);
        k_17 = _S1565.primal_0 / _S1562.primal_0;
        s_diff_k_6 = _S1569;
    }
    float2  _S1570 = _S1542 * make_float2 (k_17);
    float2  _S1571 = _S1560 * make_float2 (k_17) + make_float2 (s_diff_k_6) * _S1542;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1572;
    (&_S1572)->primal_0 = _S1570;
    (&_S1572)->differential_0 = _S1571;
    FixedArray<float, 58>  _S1573 = dist_coeffs_49;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1574 = s_fwd_DistKBPolarSpline_distort_0(&_S1572, &_S1573);
    float _S1575 = _S1574.differential_0.y * fy_11;
    *&(((&J_11)->rows + (int(0)))->y) = _S1574.differential_0.x * fx_11;
    *&(((&J_11)->rows + (int(1)))->y) = _S1575;
    float2  _S1576 = make_float2 (0.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1577;
    (&_S1577)->primal_0 = _S1542;
    (&_S1577)->differential_0 = _S1576;
    DiffPair_float_0 _S1578 = s_fwd_length_impl_0(&_S1577);
    DiffPair_float_0 _S1579;
    (&_S1579)->primal_0 = _S1578.primal_0;
    (&_S1579)->differential_0 = _S1578.differential_0;
    DiffPair_float_0 _S1580;
    (&_S1580)->primal_0 = _S1546;
    (&_S1580)->differential_0 = 1.0f;
    DiffPair_float_0 _S1581 = _d_atan2_0(&_S1579, &_S1580);
    if((_S1581.primal_0) < 0.00100000004749745f)
    {
        float _S1582 = _S1581.differential_0 * _S1581.primal_0;
        float _S1583 = 1.0f - _S1581.primal_0 * _S1581.primal_0 / 3.0f;
        float _S1584 = ((0.0f - (_S1582 + _S1582) * 0.3333333432674408f) * _S1546 - _S1583) / (_S1546 * _S1546);
        k_17 = _S1583 / _S1546;
        s_diff_k_6 = _S1584;
    }
    else
    {
        float _S1585 = (_S1581.differential_0 * _S1578.primal_0 - _S1581.primal_0 * _S1578.differential_0) / (_S1578.primal_0 * _S1578.primal_0);
        k_17 = _S1581.primal_0 / _S1578.primal_0;
        s_diff_k_6 = _S1585;
    }
    float2  _S1586 = _S1542 * make_float2 (k_17);
    float2  _S1587 = _S1576 * make_float2 (k_17) + make_float2 (s_diff_k_6) * _S1542;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1588;
    (&_S1588)->primal_0 = _S1586;
    (&_S1588)->differential_0 = _S1587;
    FixedArray<float, 58>  _S1589 = dist_coeffs_49;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1590 = s_fwd_DistKBPolarSpline_distort_0(&_S1588, &_S1589);
    float _S1591 = _S1590.differential_0.y * fy_11;
    *&(((&J_11)->rows + (int(0)))->z) = _S1590.differential_0.x * fx_11;
    *&(((&J_11)->rows + (int(1)))->z) = _S1591;
    return J_11;
}

inline __device__ Matrix<float, 2, 3>  equisolid_proj_jac_polar(float3  p_view_25, float4  intrins_32, FixedArray<float, 58>  dist_coeffs_50)
{
    Matrix<float, 2, 3>  J_12;
    float2  _S1592 = float2 {p_view_25.x, p_view_25.y};
    float2  _S1593 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1594;
    (&_S1594)->primal_0 = _S1592;
    (&_S1594)->differential_0 = _S1593;
    DiffPair_float_0 _S1595 = s_fwd_length_impl_0(&_S1594);
    float _S1596 = p_view_25.z;
    DiffPair_float_0 _S1597;
    (&_S1597)->primal_0 = _S1595.primal_0;
    (&_S1597)->differential_0 = _S1595.differential_0;
    DiffPair_float_0 _S1598;
    (&_S1598)->primal_0 = _S1596;
    (&_S1598)->differential_0 = 0.0f;
    DiffPair_float_0 _S1599 = _d_atan2_0(&_S1597, &_S1598);
    float k_18;
    float s_diff_k_7;
    if((_S1595.primal_0) < 9.99999997475242708e-07f)
    {
        float _S1600 = _S1599.differential_0 * _S1599.primal_0;
        float _S1601 = 1.0f - _S1599.primal_0 * _S1599.primal_0 / 24.0f;
        float _S1602 = ((0.0f - (_S1600 + _S1600) * 0.0416666679084301f) * _S1596 - _S1601 * 0.0f) / (_S1596 * _S1596);
        k_18 = _S1601 / _S1596;
        s_diff_k_7 = _S1602;
    }
    else
    {
        float _S1603 = _S1599.differential_0 * 0.5f;
        DiffPair_float_0 _S1604;
        (&_S1604)->primal_0 = 0.5f * _S1599.primal_0;
        (&_S1604)->differential_0 = _S1603;
        DiffPair_float_0 _S1605 = _d_sin_0(&_S1604);
        float _S1606 = 2.0f * _S1605.primal_0;
        float _S1607 = (_S1605.differential_0 * 2.0f * _S1595.primal_0 - _S1606 * _S1595.differential_0) / (_S1595.primal_0 * _S1595.primal_0);
        k_18 = _S1606 / _S1595.primal_0;
        s_diff_k_7 = _S1607;
    }
    float2  _S1608 = _S1592 * make_float2 (k_18);
    float2  _S1609 = _S1593 * make_float2 (k_18) + make_float2 (s_diff_k_7) * _S1592;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1610;
    (&_S1610)->primal_0 = _S1608;
    (&_S1610)->differential_0 = _S1609;
    FixedArray<float, 58>  _S1611 = dist_coeffs_50;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1612 = s_fwd_DistKBPolarSpline_distort_0(&_S1610, &_S1611);
    float fx_12 = intrins_32.x;
    float fy_12 = intrins_32.y;
    float _S1613 = _S1612.differential_0.y * fy_12;
    *&(((&J_12)->rows + (int(0)))->x) = _S1612.differential_0.x * fx_12;
    *&(((&J_12)->rows + (int(1)))->x) = _S1613;
    float2  _S1614 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1615;
    (&_S1615)->primal_0 = _S1592;
    (&_S1615)->differential_0 = _S1614;
    DiffPair_float_0 _S1616 = s_fwd_length_impl_0(&_S1615);
    DiffPair_float_0 _S1617;
    (&_S1617)->primal_0 = _S1616.primal_0;
    (&_S1617)->differential_0 = _S1616.differential_0;
    DiffPair_float_0 _S1618;
    (&_S1618)->primal_0 = _S1596;
    (&_S1618)->differential_0 = 0.0f;
    DiffPair_float_0 _S1619 = _d_atan2_0(&_S1617, &_S1618);
    if((_S1616.primal_0) < 9.99999997475242708e-07f)
    {
        float _S1620 = _S1619.differential_0 * _S1619.primal_0;
        float _S1621 = 1.0f - _S1619.primal_0 * _S1619.primal_0 / 24.0f;
        float _S1622 = ((0.0f - (_S1620 + _S1620) * 0.0416666679084301f) * _S1596 - _S1621 * 0.0f) / (_S1596 * _S1596);
        k_18 = _S1621 / _S1596;
        s_diff_k_7 = _S1622;
    }
    else
    {
        float _S1623 = _S1619.differential_0 * 0.5f;
        DiffPair_float_0 _S1624;
        (&_S1624)->primal_0 = 0.5f * _S1619.primal_0;
        (&_S1624)->differential_0 = _S1623;
        DiffPair_float_0 _S1625 = _d_sin_0(&_S1624);
        float _S1626 = 2.0f * _S1625.primal_0;
        float _S1627 = (_S1625.differential_0 * 2.0f * _S1616.primal_0 - _S1626 * _S1616.differential_0) / (_S1616.primal_0 * _S1616.primal_0);
        k_18 = _S1626 / _S1616.primal_0;
        s_diff_k_7 = _S1627;
    }
    float2  _S1628 = _S1592 * make_float2 (k_18);
    float2  _S1629 = _S1614 * make_float2 (k_18) + make_float2 (s_diff_k_7) * _S1592;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1630;
    (&_S1630)->primal_0 = _S1628;
    (&_S1630)->differential_0 = _S1629;
    FixedArray<float, 58>  _S1631 = dist_coeffs_50;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1632 = s_fwd_DistKBPolarSpline_distort_0(&_S1630, &_S1631);
    float _S1633 = _S1632.differential_0.y * fy_12;
    *&(((&J_12)->rows + (int(0)))->y) = _S1632.differential_0.x * fx_12;
    *&(((&J_12)->rows + (int(1)))->y) = _S1633;
    float2  _S1634 = make_float2 (0.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1635;
    (&_S1635)->primal_0 = _S1592;
    (&_S1635)->differential_0 = _S1634;
    DiffPair_float_0 _S1636 = s_fwd_length_impl_0(&_S1635);
    DiffPair_float_0 _S1637;
    (&_S1637)->primal_0 = _S1636.primal_0;
    (&_S1637)->differential_0 = _S1636.differential_0;
    DiffPair_float_0 _S1638;
    (&_S1638)->primal_0 = _S1596;
    (&_S1638)->differential_0 = 1.0f;
    DiffPair_float_0 _S1639 = _d_atan2_0(&_S1637, &_S1638);
    if((_S1636.primal_0) < 9.99999997475242708e-07f)
    {
        float _S1640 = _S1639.differential_0 * _S1639.primal_0;
        float _S1641 = 1.0f - _S1639.primal_0 * _S1639.primal_0 / 24.0f;
        float _S1642 = ((0.0f - (_S1640 + _S1640) * 0.0416666679084301f) * _S1596 - _S1641) / (_S1596 * _S1596);
        k_18 = _S1641 / _S1596;
        s_diff_k_7 = _S1642;
    }
    else
    {
        float _S1643 = _S1639.differential_0 * 0.5f;
        DiffPair_float_0 _S1644;
        (&_S1644)->primal_0 = 0.5f * _S1639.primal_0;
        (&_S1644)->differential_0 = _S1643;
        DiffPair_float_0 _S1645 = _d_sin_0(&_S1644);
        float _S1646 = 2.0f * _S1645.primal_0;
        float _S1647 = (_S1645.differential_0 * 2.0f * _S1636.primal_0 - _S1646 * _S1636.differential_0) / (_S1636.primal_0 * _S1636.primal_0);
        k_18 = _S1646 / _S1636.primal_0;
        s_diff_k_7 = _S1647;
    }
    float2  _S1648 = _S1592 * make_float2 (k_18);
    float2  _S1649 = _S1634 * make_float2 (k_18) + make_float2 (s_diff_k_7) * _S1592;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1650;
    (&_S1650)->primal_0 = _S1648;
    (&_S1650)->differential_0 = _S1649;
    FixedArray<float, 58>  _S1651 = dist_coeffs_50;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S1652 = s_fwd_DistKBPolarSpline_distort_0(&_S1650, &_S1651);
    float _S1653 = _S1652.differential_0.y * fy_12;
    *&(((&J_12)->rows + (int(0)))->z) = _S1652.differential_0.x * fx_12;
    *&(((&J_12)->rows + (int(1)))->z) = _S1653;
    return J_12;
}

inline __device__ float2  distort_point_polar(float2  uv_41, int camera_model_19, FixedArray<float, 58>  dist_coeffs_51)
{
    float2  _S1654;
    for(;;)
    {
        if(camera_model_19 == int(3))
        {
            _S1654 = uv_41;
            break;
        }
        float k_19;
        if(camera_model_19 == int(1))
        {
            float r_106 = length_0(uv_41);
            float theta_18 = (F32_atan((r_106)));
            if(r_106 < 0.00100000004749745f)
            {
                k_19 = 1.0f - theta_18 * theta_18 / 6.0f;
            }
            else
            {
                k_19 = theta_18 / r_106;
            }
            _S1654 = uv_41 * make_float2 (k_19);
        }
        else
        {
            if(camera_model_19 == int(2))
            {
                float r_107 = length_0(uv_41);
                float theta_19 = (F32_atan((r_107)));
                if(r_107 < 0.00100000004749745f)
                {
                    k_19 = 1.0f - theta_19 * theta_19 / 24.0f;
                }
                else
                {
                    k_19 = 2.0f * (F32_sin((0.5f * theta_19))) / r_107;
                }
                _S1654 = uv_41 * make_float2 (k_19);
            }
            else
            {
                _S1654 = uv_41;
            }
        }
        FixedArray<float, 58>  _S1655 = dist_coeffs_51;
        float2  _S1656 = DistKBPolarSpline_distort_0(_S1654, &_S1655);
        _S1654 = _S1656;
        break;
    }
    return _S1654;
}

inline __device__ bool undistort_point_polar(float2  uv_42, int camera_model_20, FixedArray<float, 58>  dist_coeffs_52, float2  * uv_undist_7)
{
    bool _S1657;
    for(;;)
    {
        *uv_undist_7 = make_float2 (0.0f);
        if(camera_model_20 == int(3))
        {
            float lon_6 = uv_42.x;
            float lat_41 = uv_42.y;
            float cl_41 = (F32_cos((lat_41)));
            *uv_undist_7 = make_float2 (cl_41 * (F32_sin((lon_6))), (F32_sin((lat_41)))) / make_float2 ((F32_max((cl_41 * (F32_cos((lon_6)))), (9.999999960041972e-13f))));
            _S1657 = true;
            break;
        }
        FixedArray<float, 58>  _S1658 = dist_coeffs_52;
        float2  uv_u_41;
        bool _S1659 = undistort_point_3(uv_42, &_S1658, int(8), &uv_u_41);
        if(!_S1659)
        {
            _S1657 = false;
            break;
        }
        float2  _S1660 = uv_u_41;
        float3  raydir_9;
        if(camera_model_20 == int(1))
        {
            float r_108 = length_0(_S1660);
            float s_13;
            if(r_108 < 0.00100000004749745f)
            {
                s_13 = 1.0f - r_108 * r_108 / 6.0f;
            }
            else
            {
                s_13 = (F32_sin((r_108))) / r_108;
            }
            raydir_9 = make_float3 ((_S1660 * make_float2 (s_13)).x, (_S1660 * make_float2 (s_13)).y, (F32_cos((r_108))));
        }
        else
        {
            if(camera_model_20 == int(2))
            {
                float r_109 = length_0(_S1660);
                raydir_9 = make_float3 ((_S1660 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_109 * r_109)))))))).x, (_S1660 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_109 * r_109)))))))).y, 1.0f - 0.5f * r_109 * r_109);
            }
            else
            {
                raydir_9 = make_float3 (_S1660.x, _S1660.y, 1.0f);
            }
        }
        *uv_undist_7 = float2 {raydir_9.x, raydir_9.y} / make_float2 ((F32_max((raydir_9.z), (9.999999960041972e-13f))));
        _S1657 = true;
        break;
    }
    return _S1657;
}

inline __device__ bool unproject_point_polar(float2  uv_43, int camera_model_21, FixedArray<float, 58>  dist_coeffs_53, float3  * raydir_10)
{
    bool _S1661;
    for(;;)
    {
        if(camera_model_21 == int(4))
        {
            *raydir_10 = make_float3 (0.0f, 0.0f, 1.0f);
            _S1661 = true;
            break;
        }
        int3  _S1662 = make_int3 (int(0));
        float3  _S1663 = make_float3 ((float)_S1662.x, (float)_S1662.y, (float)_S1662.z);
        *raydir_10 = _S1663;
        if(camera_model_21 == int(3))
        {
            float lon_7 = uv_43.x;
            float lat_42 = uv_43.y;
            float cl_42 = (F32_cos((lat_42)));
            *raydir_10 = make_float3 (cl_42 * (F32_sin((lon_7))), (F32_sin((lat_42))), cl_42 * (F32_cos((lon_7))));
            _S1661 = true;
            break;
        }
        FixedArray<float, 58>  _S1664 = dist_coeffs_53;
        float2  uv_u_42;
        bool _S1665 = undistort_point_3(uv_43, &_S1664, int(8), &uv_u_42);
        if(!_S1665)
        {
            _S1661 = false;
            break;
        }
        float2  _S1666 = uv_u_42;
        if(camera_model_21 == int(1))
        {
            float r_110 = length_0(_S1666);
            float s_14;
            if(r_110 < 0.00100000004749745f)
            {
                s_14 = 1.0f - r_110 * r_110 / 6.0f;
            }
            else
            {
                s_14 = (F32_sin((r_110))) / r_110;
            }
            *raydir_10 = make_float3 ((_S1666 * make_float2 (s_14)).x, (_S1666 * make_float2 (s_14)).y, (F32_cos((r_110))));
        }
        else
        {
            if(camera_model_21 == int(2))
            {
                float r_111 = length_0(_S1666);
                *raydir_10 = make_float3 ((_S1666 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_111 * r_111)))))))).x, (_S1666 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_111 * r_111)))))))).y, 1.0f - 0.5f * r_111 * r_111);
            }
            else
            {
                *raydir_10 = make_float3 (_S1666.x, _S1666.y, 1.0f);
            }
        }
        _S1661 = true;
        break;
    }
    return _S1661;
}

inline __device__ bool generate_ray_polar(float2  uv_44, int camera_model_22, FixedArray<float, 58>  dist_coeffs_54, float3  * raydir_11)
{
    bool _S1667;
    for(;;)
    {
        if(camera_model_22 == int(4))
        {
            *raydir_11 = make_float3 (0.0f, 0.0f, 1.0f);
            _S1667 = true;
            break;
        }
        if(camera_model_22 == int(3))
        {
            float _S1668 = uv_44.x;
            if((F32_abs((_S1668))) > 3.14159274101257324f)
            {
                _S1667 = true;
            }
            else
            {
                _S1667 = (F32_abs((uv_44.y))) > 1.57079637050628662f;
            }
            if(_S1667)
            {
                int3  _S1669 = make_int3 (int(0));
                float3  _S1670 = make_float3 ((float)_S1669.x, (float)_S1669.y, (float)_S1669.z);
                *raydir_11 = _S1670;
                _S1667 = false;
                break;
            }
            float lat_43 = uv_44.y;
            float cl_43 = (F32_cos((lat_43)));
            *raydir_11 = make_float3 (cl_43 * (F32_sin((_S1668))), (F32_sin((lat_43))), cl_43 * (F32_cos((_S1668))));
            _S1667 = true;
            break;
        }
        FixedArray<float, 58>  _S1671 = dist_coeffs_54;
        float2  uv_u_43;
        bool _S1672 = undistort_point_3(uv_44, &_S1671, int(8), &uv_u_43);
        if(!_S1672)
        {
            int3  _S1673 = make_int3 (int(0));
            float3  _S1674 = make_float3 ((float)_S1673.x, (float)_S1673.y, (float)_S1673.z);
            *raydir_11 = _S1674;
            _S1667 = false;
            break;
        }
        float2  _S1675 = uv_u_43;
        if(camera_model_22 == int(1))
        {
            float r_112 = length_0(_S1675);
            if(r_112 >= 3.14159274101257324f)
            {
                int3  _S1676 = make_int3 (int(0));
                float3  _S1677 = make_float3 ((float)_S1676.x, (float)_S1676.y, (float)_S1676.z);
                *raydir_11 = _S1677;
                _S1667 = false;
                break;
            }
            float s_15;
            if(r_112 < 0.00100000004749745f)
            {
                s_15 = 1.0f - r_112 * r_112 / 6.0f;
            }
            else
            {
                s_15 = (F32_sin((r_112))) / r_112;
            }
            *raydir_11 = make_float3 ((_S1675 * make_float2 (s_15)).x, (_S1675 * make_float2 (s_15)).y, (F32_cos((r_112))));
        }
        else
        {
            if(camera_model_22 == int(2))
            {
                float r_113 = length_0(_S1675);
                if(r_113 >= 2.0f)
                {
                    int3  _S1678 = make_int3 (int(0));
                    float3  _S1679 = make_float3 ((float)_S1678.x, (float)_S1678.y, (float)_S1678.z);
                    *raydir_11 = _S1679;
                    _S1667 = false;
                    break;
                }
                *raydir_11 = make_float3 ((_S1675 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_113 * r_113)))))))).x, (_S1675 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_113 * r_113)))))))).y, 1.0f - 0.5f * r_113 * r_113);
            }
            else
            {
                *raydir_11 = make_float3 (_S1675.x, _S1675.y, 1.0f);
            }
        }
        *raydir_11 = normalize_0(*raydir_11);
        _S1667 = true;
        break;
    }
    return _S1667;
}

inline __device__ bool pixel_rect_quad_polar(int camera_model_23, float4  intrins_33, FixedArray<float, 58>  dist_coeffs_55, float2  lo_7, float2  hi_7, float3  * q0_7, float3  * q1_7, float3  * q2_7, float3  * q3_7)
{
    FixedArray<float, 58>  _S1680 = dist_coeffs_55;
    bool _S1681 = pixel_rect_quad_3(camera_model_23, intrins_33, &_S1680, lo_7, hi_7, q0_7, q1_7, q2_7, q3_7);
    return _S1681;
}

inline __device__ void _d_mul_1(DiffPair_vectorx3Cfloatx2C3x3E_0 * left_5, DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * right_5, float3  dOut_6)
{
    float _S1682 = (*right_5).primal_0.rows[int(0)].x * dOut_6.x;
    Matrix<float, 3, 3>  right_d_result_2;
    *&(((&right_d_result_2)->rows + (int(0)))->x) = (*left_5).primal_0.x * dOut_6.x;
    float sum_10 = _S1682 + (*right_5).primal_0.rows[int(0)].y * dOut_6.y;
    *&(((&right_d_result_2)->rows + (int(0)))->y) = (*left_5).primal_0.x * dOut_6.y;
    float sum_11 = sum_10 + (*right_5).primal_0.rows[int(0)].z * dOut_6.z;
    *&(((&right_d_result_2)->rows + (int(0)))->z) = (*left_5).primal_0.x * dOut_6.z;
    float3  left_d_result_2;
    *&((&left_d_result_2)->x) = sum_11;
    float _S1683 = (*right_5).primal_0.rows[int(1)].x * dOut_6.x;
    *&(((&right_d_result_2)->rows + (int(1)))->x) = (*left_5).primal_0.y * dOut_6.x;
    float sum_12 = _S1683 + (*right_5).primal_0.rows[int(1)].y * dOut_6.y;
    *&(((&right_d_result_2)->rows + (int(1)))->y) = (*left_5).primal_0.y * dOut_6.y;
    float sum_13 = sum_12 + (*right_5).primal_0.rows[int(1)].z * dOut_6.z;
    *&(((&right_d_result_2)->rows + (int(1)))->z) = (*left_5).primal_0.y * dOut_6.z;
    *&((&left_d_result_2)->y) = sum_13;
    float _S1684 = (*right_5).primal_0.rows[int(2)].x * dOut_6.x;
    *&(((&right_d_result_2)->rows + (int(2)))->x) = (*left_5).primal_0.z * dOut_6.x;
    float sum_14 = _S1684 + (*right_5).primal_0.rows[int(2)].y * dOut_6.y;
    *&(((&right_d_result_2)->rows + (int(2)))->y) = (*left_5).primal_0.z * dOut_6.y;
    float sum_15 = sum_14 + (*right_5).primal_0.rows[int(2)].z * dOut_6.z;
    *&(((&right_d_result_2)->rows + (int(2)))->z) = (*left_5).primal_0.z * dOut_6.z;
    *&((&left_d_result_2)->z) = sum_15;
    left_5->primal_0 = (*left_5).primal_0;
    left_5->differential_0 = left_d_result_2;
    right_5->primal_0 = (*right_5).primal_0;
    right_5->differential_0 = right_d_result_2;
    return;
}

inline __device__ float3  mul_3(float3  left_6, Matrix<float, 3, 3>  right_6)
{
    float3  result_12;
    int j_1 = int(0);
    for(;;)
    {
        if(j_1 < int(3))
        {
        }
        else
        {
            break;
        }
        int i_8 = int(0);
        float sum_16 = 0.0f;
        for(;;)
        {
            if(i_8 < int(3))
            {
            }
            else
            {
                break;
            }
            float sum_17 = sum_16 + _slang_vector_get_element(left_6, i_8) * _slang_vector_get_element(right_6.rows[i_8], j_1);
            i_8 = i_8 + int(1);
            sum_16 = sum_17;
        }
        *_slang_vector_get_element_ptr(&result_12, j_1) = sum_16;
        j_1 = j_1 + int(1);
    }
    return result_12;
}

inline __device__ float3  transform_ray_o(Matrix<float, 3, 3>  R_0, float3  t_1)
{
    return - mul_3(t_1, R_0);
}

inline __device__ float3  transform_ray_d(Matrix<float, 3, 3>  R_1, float3  raydir_12)
{
    return mul_3(raydir_12, R_1);
}

inline __device__ float3  undo_transform_ray_d(Matrix<float, 3, 3>  R_2, float3  raydir_13)
{
    return mul_3(raydir_13, transpose_0(R_2));
}

inline __device__ void s_bwd_prop_mul_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1685, DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * _S1686, float3  _S1687)
{
    _d_mul_1(_S1685, _S1686, _S1687);
    return;
}

inline __device__ void s_bwd_prop_transform_ray_o_0(DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * dpR_0, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpt_1, float3  _s_dOut_0)
{
    float3  _S1688 = - _s_dOut_0;
    float3  _S1689 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1690;
    (&_S1690)->primal_0 = (*dpt_1).primal_0;
    (&_S1690)->differential_0 = _S1689;
    Matrix<float, 3, 3>  _S1691 = makeMatrix<float, 3, 3> (0.0f);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S1692;
    (&_S1692)->primal_0 = (*dpR_0).primal_0;
    (&_S1692)->differential_0 = _S1691;
    s_bwd_prop_mul_0(&_S1690, &_S1692, _S1688);
    dpt_1->primal_0 = (*dpt_1).primal_0;
    dpt_1->differential_0 = _S1690.differential_0;
    dpR_0->primal_0 = (*dpR_0).primal_0;
    dpR_0->differential_0 = _S1692.differential_0;
    return;
}

inline __device__ void s_bwd_transform_ray_o_0(DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * _S1693, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1694, float3  _S1695)
{
    s_bwd_prop_transform_ray_o_0(_S1693, _S1694, _S1695);
    return;
}

inline __device__ void transform_ray_o_vjp(Matrix<float, 3, 3>  R_3, float3  t_2, float3  v_ray_o_0, Matrix<float, 3, 3>  * v_R_0, float3  * v_t_0)
{
    Matrix<float, 3, 3>  _S1696 = makeMatrix<float, 3, 3> (0.0f);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 dp_R_0;
    (&dp_R_0)->primal_0 = R_3;
    (&dp_R_0)->differential_0 = _S1696;
    float3  _S1697 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_t_0;
    (&dp_t_0)->primal_0 = t_2;
    (&dp_t_0)->differential_0 = _S1697;
    s_bwd_transform_ray_o_0(&dp_R_0, &dp_t_0, v_ray_o_0);
    *v_R_0 = dp_R_0.differential_0;
    *v_t_0 = dp_t_0.differential_0;
    return;
}

inline __device__ void s_bwd_prop_transform_ray_d_0(DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * dpR_1, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpraydir_0, float3  _s_dOut_1)
{
    float3  _S1698 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1699;
    (&_S1699)->primal_0 = (*dpraydir_0).primal_0;
    (&_S1699)->differential_0 = _S1698;
    Matrix<float, 3, 3>  _S1700 = makeMatrix<float, 3, 3> (0.0f);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S1701;
    (&_S1701)->primal_0 = (*dpR_1).primal_0;
    (&_S1701)->differential_0 = _S1700;
    s_bwd_prop_mul_0(&_S1699, &_S1701, _s_dOut_1);
    dpraydir_0->primal_0 = (*dpraydir_0).primal_0;
    dpraydir_0->differential_0 = _S1699.differential_0;
    dpR_1->primal_0 = (*dpR_1).primal_0;
    dpR_1->differential_0 = _S1701.differential_0;
    return;
}

inline __device__ void s_bwd_transform_ray_d_0(DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * _S1702, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1703, float3  _S1704)
{
    s_bwd_prop_transform_ray_d_0(_S1702, _S1703, _S1704);
    return;
}

inline __device__ void transform_ray_d_vjp(Matrix<float, 3, 3>  R_4, float3  raydir_14, float3  v_ray_d_0, Matrix<float, 3, 3>  * v_R_1, float3  * v_raydir_0)
{
    Matrix<float, 3, 3>  _S1705 = makeMatrix<float, 3, 3> (0.0f);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 dp_R_1;
    (&dp_R_1)->primal_0 = R_4;
    (&dp_R_1)->differential_0 = _S1705;
    float3  _S1706 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_raydir_0;
    (&dp_raydir_0)->primal_0 = raydir_14;
    (&dp_raydir_0)->differential_0 = _S1706;
    s_bwd_transform_ray_d_0(&dp_R_1, &dp_raydir_0, v_ray_d_0);
    *v_R_1 = dp_R_1.differential_0;
    *v_raydir_0 = dp_raydir_0.differential_0;
    return;
}

inline __device__ void _d_exp_0(DiffPair_float_0 * dpx_8, float dOut_7)
{
    float _S1707 = (F32_exp(((*dpx_8).primal_0))) * dOut_7;
    dpx_8->primal_0 = (*dpx_8).primal_0;
    dpx_8->differential_0 = _S1707;
    return;
}

inline __device__ float3  exp_0(float3  x_32)
{
    float3  result_13;
    int i_9 = int(0);
    for(;;)
    {
        if(i_9 < int(3))
        {
        }
        else
        {
            break;
        }
        *_slang_vector_get_element_ptr(&result_13, i_9) = (F32_exp((_slang_vector_get_element(x_32, i_9))));
        i_9 = i_9 + int(1);
    }
    return result_13;
}

inline __device__ void _d_exp_vector_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * dpx_9, float3  dOut_8)
{
    float3  _S1708 = exp_0((*dpx_9).primal_0) * dOut_8;
    dpx_9->primal_0 = (*dpx_9).primal_0;
    dpx_9->differential_0 = _S1708;
    return;
}

inline __device__ Matrix<float, 3, 3>  compute_3dgut_iscl_rot(float4  quat_5, float3  scale_4)
{
    float x_33 = quat_5.y;
    float x2_5 = x_33 * x_33;
    float y2_5 = quat_5.z * quat_5.z;
    float z2_5 = quat_5.w * quat_5.w;
    float xy_5 = quat_5.y * quat_5.z;
    float xz_5 = quat_5.y * quat_5.w;
    float yz_5 = quat_5.z * quat_5.w;
    float wx_5 = quat_5.x * quat_5.y;
    float wy_5 = quat_5.x * quat_5.z;
    float wz_5 = quat_5.x * quat_5.w;
    float3  _S1709 = exp_0(- scale_4);
    return mul_1(makeMatrix<float, 3, 3> (_S1709.x, 0.0f, 0.0f, 0.0f, _S1709.y, 0.0f, 0.0f, 0.0f, _S1709.z), transpose_0(transpose_0(makeMatrix<float, 3, 3> (1.0f - 2.0f * (y2_5 + z2_5), 2.0f * (xy_5 + wz_5), 2.0f * (xz_5 - wy_5), 2.0f * (xy_5 - wz_5), 1.0f - 2.0f * (x2_5 + z2_5), 2.0f * (yz_5 + wx_5), 2.0f * (xz_5 + wy_5), 2.0f * (yz_5 - wx_5), 1.0f - 2.0f * (x2_5 + y2_5)))));
}

struct DiffPair_vectorx3Cfloatx2C4x3E_0
{
    float4  primal_0;
    float4  differential_0;
};

inline __device__ float3  s_primal_ctx_exp_0(float3  _S1710)
{
    return exp_0(_S1710);
}

inline __device__ void s_bwd_prop_mul_1(DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * _S1711, DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * _S1712, Matrix<float, 3, 3>  _S1713)
{
    mul_0(_S1711, _S1712, _S1713);
    return;
}

inline __device__ void s_bwd_prop_exp_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1714, float3  _S1715)
{
    _d_exp_vector_0(_S1714, _S1715);
    return;
}

inline __device__ void s_bwd_prop_compute_3dgut_iscl_rot_0(DiffPair_vectorx3Cfloatx2C4x3E_0 * dpquat_0, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpscale_0, Matrix<float, 3, 3>  _s_dOut_2)
{
    float _S1716 = (*dpquat_0).primal_0.y;
    float x2_6 = _S1716 * _S1716;
    float y2_6 = (*dpquat_0).primal_0.z * (*dpquat_0).primal_0.z;
    float z2_6 = (*dpquat_0).primal_0.w * (*dpquat_0).primal_0.w;
    float xy_6 = (*dpquat_0).primal_0.y * (*dpquat_0).primal_0.z;
    float xz_6 = (*dpquat_0).primal_0.y * (*dpquat_0).primal_0.w;
    float yz_6 = (*dpquat_0).primal_0.z * (*dpquat_0).primal_0.w;
    float wx_6 = (*dpquat_0).primal_0.x * (*dpquat_0).primal_0.y;
    float wy_6 = (*dpquat_0).primal_0.x * (*dpquat_0).primal_0.z;
    float wz_6 = (*dpquat_0).primal_0.x * (*dpquat_0).primal_0.w;
    float3  _S1717 = - (*dpscale_0).primal_0;
    float3  _S1718 = s_primal_ctx_exp_0(_S1717);
    Matrix<float, 3, 3>  _S1719 = transpose_0(transpose_0(makeMatrix<float, 3, 3> (1.0f - 2.0f * (y2_6 + z2_6), 2.0f * (xy_6 + wz_6), 2.0f * (xz_6 - wy_6), 2.0f * (xy_6 - wz_6), 1.0f - 2.0f * (x2_6 + z2_6), 2.0f * (yz_6 + wx_6), 2.0f * (xz_6 + wy_6), 2.0f * (yz_6 - wx_6), 1.0f - 2.0f * (x2_6 + y2_6))));
    Matrix<float, 3, 3>  _S1720 = makeMatrix<float, 3, 3> (0.0f);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S1721;
    (&_S1721)->primal_0 = makeMatrix<float, 3, 3> (_S1718.x, 0.0f, 0.0f, 0.0f, _S1718.y, 0.0f, 0.0f, 0.0f, _S1718.z);
    (&_S1721)->differential_0 = _S1720;
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S1722;
    (&_S1722)->primal_0 = _S1719;
    (&_S1722)->differential_0 = _S1720;
    s_bwd_prop_mul_1(&_S1721, &_S1722, _s_dOut_2);
    Matrix<float, 3, 3>  _S1723 = transpose_0(_S1722.differential_0);
    float3  _S1724 = make_float3 (_S1721.differential_0.rows[int(0)].x, _S1721.differential_0.rows[int(1)].y, _S1721.differential_0.rows[int(2)].z);
    float3  _S1725 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1726;
    (&_S1726)->primal_0 = _S1717;
    (&_S1726)->differential_0 = _S1725;
    s_bwd_prop_exp_0(&_S1726, _S1724);
    float3  _S1727 = - _S1726.differential_0;
    Matrix<float, 3, 3>  _S1728 = transpose_0(_S1723);
    float _S1729 = 2.0f * - _S1728.rows[int(2)].z;
    float _S1730 = 2.0f * _S1728.rows[int(2)].y;
    float _S1731 = 2.0f * _S1728.rows[int(2)].x;
    float _S1732 = 2.0f * _S1728.rows[int(1)].z;
    float _S1733 = 2.0f * - _S1728.rows[int(1)].y;
    float _S1734 = 2.0f * _S1728.rows[int(1)].x;
    float _S1735 = 2.0f * _S1728.rows[int(0)].z;
    float _S1736 = 2.0f * _S1728.rows[int(0)].y;
    float _S1737 = 2.0f * - _S1728.rows[int(0)].x;
    float _S1738 = - _S1734 + _S1736;
    float _S1739 = _S1731 + - _S1735;
    float _S1740 = - _S1730 + _S1732;
    float _S1741 = _S1730 + _S1732;
    float _S1742 = _S1731 + _S1735;
    float _S1743 = _S1734 + _S1736;
    float _S1744 = (*dpquat_0).primal_0.w * (_S1733 + _S1737);
    float _S1745 = (*dpquat_0).primal_0.z * (_S1729 + _S1737);
    float _S1746 = (*dpquat_0).primal_0.y * (_S1729 + _S1733);
    float _S1747 = (*dpquat_0).primal_0.x * _S1738 + (*dpquat_0).primal_0.z * _S1741 + (*dpquat_0).primal_0.y * _S1742 + _S1744 + _S1744;
    float _S1748 = (*dpquat_0).primal_0.x * _S1739 + (*dpquat_0).primal_0.w * _S1741 + (*dpquat_0).primal_0.y * _S1743 + _S1745 + _S1745;
    float _S1749 = (*dpquat_0).primal_0.x * _S1740 + (*dpquat_0).primal_0.w * _S1742 + (*dpquat_0).primal_0.z * _S1743 + _S1746 + _S1746;
    float _S1750 = (*dpquat_0).primal_0.w * _S1738 + (*dpquat_0).primal_0.z * _S1739 + (*dpquat_0).primal_0.y * _S1740;
    dpscale_0->primal_0 = (*dpscale_0).primal_0;
    dpscale_0->differential_0 = _S1727;
    float4  _S1751 = make_float4 (0.0f);
    *&((&_S1751)->w) = _S1747;
    *&((&_S1751)->z) = _S1748;
    *&((&_S1751)->y) = _S1749;
    *&((&_S1751)->x) = _S1750;
    dpquat_0->primal_0 = (*dpquat_0).primal_0;
    dpquat_0->differential_0 = _S1751;
    return;
}

inline __device__ void s_bwd_compute_3dgut_iscl_rot_0(DiffPair_vectorx3Cfloatx2C4x3E_0 * _S1752, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1753, Matrix<float, 3, 3>  _S1754)
{
    s_bwd_prop_compute_3dgut_iscl_rot_0(_S1752, _S1753, _S1754);
    return;
}

inline __device__ void compute_3dgut_iscl_rot_vjp(float4  quat_6, float3  scale_5, Matrix<float, 3, 3>  v_iscl_rot_0, float4  * v_quat_0, float3  * v_scale_0)
{
    float4  _S1755 = make_float4 (0.0f);
    DiffPair_vectorx3Cfloatx2C4x3E_0 dp_quat_0;
    (&dp_quat_0)->primal_0 = quat_6;
    (&dp_quat_0)->differential_0 = _S1755;
    float3  _S1756 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_scale_0;
    (&dp_scale_0)->primal_0 = scale_5;
    (&dp_scale_0)->differential_0 = _S1756;
    s_bwd_compute_3dgut_iscl_rot_0(&dp_quat_0, &dp_scale_0, v_iscl_rot_0);
    *v_quat_0 = dp_quat_0.differential_0;
    *v_scale_0 = dp_scale_0.differential_0;
    return;
}

inline __device__ float evaluate_alpha_3dgs(float3  mean_0, Matrix<float, 3, 3>  iscl_rot_0, float opacity_0, float3  ray_o_0, float3  ray_d_0)
{
    float3  grd_0 = mul_2(iscl_rot_0, ray_d_0);
    float3  gcrod_0 = cross_0(grd_0, mul_2(iscl_rot_0, ray_o_0 - mean_0));
    return opacity_0 * (F32_exp((-0.5f * dot_1(gcrod_0, gcrod_0) / dot_1(grd_0, grd_0))));
}

inline __device__ float3  s_primal_ctx_mul_0(Matrix<float, 3, 3>  _S1757, float3  _S1758)
{
    return mul_2(_S1757, _S1758);
}

inline __device__ float3  s_primal_ctx_cross_0(float3  _S1759, float3  _S1760)
{
    return cross_0(_S1759, _S1760);
}

inline __device__ float s_primal_ctx_dot_0(float3  _S1761, float3  _S1762)
{
    return dot_1(_S1761, _S1762);
}

inline __device__ float s_primal_ctx_exp_1(float _S1763)
{
    return (F32_exp((_S1763)));
}

inline __device__ void s_bwd_prop_exp_1(DiffPair_float_0 * _S1764, float _S1765)
{
    _d_exp_0(_S1764, _S1765);
    return;
}

inline __device__ void s_bwd_prop_dot_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1766, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1767, float _S1768)
{
    _d_dot_1(_S1766, _S1767, _S1768);
    return;
}

inline __device__ void s_bwd_prop_cross_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1769, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1770, float3  _S1771)
{
    _d_cross_0(_S1769, _S1770, _S1771);
    return;
}

inline __device__ void s_bwd_prop_mul_2(DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * _S1772, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1773, float3  _S1774)
{
    _d_mul_0(_S1772, _S1773, _S1774);
    return;
}

inline __device__ void s_bwd_prop_evaluate_alpha_3dgs_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * dpmean_0, DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * dpiscl_rot_0, DiffPair_float_0 * dpopacity_0, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpray_o_0, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpray_d_0, float _s_dOut_3)
{
    float3  _S1775 = (*dpray_o_0).primal_0 - (*dpmean_0).primal_0;
    float3  _S1776 = s_primal_ctx_mul_0((*dpiscl_rot_0).primal_0, _S1775);
    float3  _S1777 = s_primal_ctx_mul_0((*dpiscl_rot_0).primal_0, (*dpray_d_0).primal_0);
    float3  _S1778 = s_primal_ctx_cross_0(_S1777, _S1776);
    float _S1779 = -0.5f * s_primal_ctx_dot_0(_S1778, _S1778);
    float _S1780 = s_primal_ctx_dot_0(_S1777, _S1777);
    float _S1781 = _S1779 / _S1780;
    float _S1782 = _S1780 * _S1780;
    float _S1783 = (*dpopacity_0).primal_0 * _s_dOut_3;
    float _S1784 = s_primal_ctx_exp_1(_S1781) * _s_dOut_3;
    DiffPair_float_0 _S1785;
    (&_S1785)->primal_0 = _S1781;
    (&_S1785)->differential_0 = 0.0f;
    s_bwd_prop_exp_1(&_S1785, _S1783);
    float _S1786 = _S1785.differential_0 / _S1782;
    float _S1787 = _S1779 * - _S1786;
    float _S1788 = _S1780 * _S1786;
    float3  _S1789 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1790;
    (&_S1790)->primal_0 = _S1777;
    (&_S1790)->differential_0 = _S1789;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1791;
    (&_S1791)->primal_0 = _S1777;
    (&_S1791)->differential_0 = _S1789;
    s_bwd_prop_dot_0(&_S1790, &_S1791, _S1787);
    float _S1792 = -0.5f * _S1788;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1793;
    (&_S1793)->primal_0 = _S1778;
    (&_S1793)->differential_0 = _S1789;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1794;
    (&_S1794)->primal_0 = _S1778;
    (&_S1794)->differential_0 = _S1789;
    s_bwd_prop_dot_0(&_S1793, &_S1794, _S1792);
    float3  _S1795 = _S1794.differential_0 + _S1793.differential_0;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1796;
    (&_S1796)->primal_0 = _S1777;
    (&_S1796)->differential_0 = _S1789;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1797;
    (&_S1797)->primal_0 = _S1776;
    (&_S1797)->differential_0 = _S1789;
    s_bwd_prop_cross_0(&_S1796, &_S1797, _S1795);
    float3  _S1798 = _S1791.differential_0 + _S1790.differential_0 + _S1796.differential_0;
    Matrix<float, 3, 3>  _S1799 = makeMatrix<float, 3, 3> (0.0f);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S1800;
    (&_S1800)->primal_0 = (*dpiscl_rot_0).primal_0;
    (&_S1800)->differential_0 = _S1799;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1801;
    (&_S1801)->primal_0 = (*dpray_d_0).primal_0;
    (&_S1801)->differential_0 = _S1789;
    s_bwd_prop_mul_2(&_S1800, &_S1801, _S1798);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S1802;
    (&_S1802)->primal_0 = (*dpiscl_rot_0).primal_0;
    (&_S1802)->differential_0 = _S1799;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1803;
    (&_S1803)->primal_0 = _S1775;
    (&_S1803)->differential_0 = _S1789;
    s_bwd_prop_mul_2(&_S1802, &_S1803, _S1797.differential_0);
    float3  _S1804 = - _S1803.differential_0;
    dpray_d_0->primal_0 = (*dpray_d_0).primal_0;
    dpray_d_0->differential_0 = _S1801.differential_0;
    dpray_o_0->primal_0 = (*dpray_o_0).primal_0;
    dpray_o_0->differential_0 = _S1803.differential_0;
    dpopacity_0->primal_0 = (*dpopacity_0).primal_0;
    dpopacity_0->differential_0 = _S1784;
    Matrix<float, 3, 3>  _S1805 = _S1800.differential_0 + _S1802.differential_0;
    dpiscl_rot_0->primal_0 = (*dpiscl_rot_0).primal_0;
    dpiscl_rot_0->differential_0 = _S1805;
    dpmean_0->primal_0 = (*dpmean_0).primal_0;
    dpmean_0->differential_0 = _S1804;
    return;
}

inline __device__ void s_bwd_evaluate_alpha_3dgs_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1806, DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * _S1807, DiffPair_float_0 * _S1808, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1809, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1810, float _S1811)
{
    s_bwd_prop_evaluate_alpha_3dgs_0(_S1806, _S1807, _S1808, _S1809, _S1810, _S1811);
    return;
}

inline __device__ void evaluate_alpha_3dgs_vjp(float3  mean_1, Matrix<float, 3, 3>  iscl_rot_1, float opacity_1, float3  ray_o_1, float3  ray_d_1, float v_alpha_0, float3  * v_mean_0, Matrix<float, 3, 3>  * v_iscl_rot_1, float * v_opacity_0, float3  * v_ray_o_1, float3  * v_ray_d_1)
{
    float3  _S1812 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_mean_0;
    (&dp_mean_0)->primal_0 = mean_1;
    (&dp_mean_0)->differential_0 = _S1812;
    Matrix<float, 3, 3>  _S1813 = makeMatrix<float, 3, 3> (0.0f);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 dp_iscl_rot_0;
    (&dp_iscl_rot_0)->primal_0 = iscl_rot_1;
    (&dp_iscl_rot_0)->differential_0 = _S1813;
    DiffPair_float_0 dp_opacity_0;
    (&dp_opacity_0)->primal_0 = opacity_1;
    (&dp_opacity_0)->differential_0 = 0.0f;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_ray_o_0;
    (&dp_ray_o_0)->primal_0 = ray_o_1;
    (&dp_ray_o_0)->differential_0 = _S1812;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_ray_d_0;
    (&dp_ray_d_0)->primal_0 = ray_d_1;
    (&dp_ray_d_0)->differential_0 = _S1812;
    s_bwd_evaluate_alpha_3dgs_0(&dp_mean_0, &dp_iscl_rot_0, &dp_opacity_0, &dp_ray_o_0, &dp_ray_d_0, v_alpha_0);
    *v_mean_0 = dp_mean_0.differential_0;
    *v_iscl_rot_1 = dp_iscl_rot_0.differential_0;
    *v_opacity_0 = dp_opacity_0.differential_0;
    *v_ray_o_1 = dp_ray_o_0.differential_0;
    *v_ray_d_1 = dp_ray_d_0.differential_0;
    return;
}

inline __device__ void evaluate_color_3dgs(float3  mean_2, Matrix<float, 3, 3>  iscl_rot_2, float opacity_2, float3  rgb_0, float3  ray_o_2, float3  ray_d_2, float3  * out_rgb_0, float * depth_0)
{
    *out_rgb_0 = rgb_0;
    float3  grd_1 = mul_2(iscl_rot_2, ray_d_2);
    *depth_0 = - dot_1(mul_2(iscl_rot_2, ray_o_2 - mean_2), grd_1) / dot_1(grd_1, grd_1);
    return;
}

inline __device__ void s_bwd_prop_evaluate_color_3dgs_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * dpmean_1, DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * dpiscl_rot_1, DiffPair_float_0 * dpopacity_1, DiffPair_vectorx3Cfloatx2C3x3E_0 * dprgb_0, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpray_o_1, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpray_d_1, float3  dpout_rgb_0, float dpdepth_0)
{
    float3  _S1814 = (*dpray_o_1).primal_0 - (*dpmean_1).primal_0;
    float3  _S1815 = s_primal_ctx_mul_0((*dpiscl_rot_1).primal_0, _S1814);
    float3  _S1816 = s_primal_ctx_mul_0((*dpiscl_rot_1).primal_0, (*dpray_d_1).primal_0);
    float _S1817 = s_primal_ctx_dot_0(_S1816, _S1816);
    float _S1818 = dpdepth_0 / (_S1817 * _S1817);
    float _S1819 = - s_primal_ctx_dot_0(_S1815, _S1816) * - _S1818;
    float _S1820 = _S1817 * _S1818;
    float3  _S1821 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1822;
    (&_S1822)->primal_0 = _S1816;
    (&_S1822)->differential_0 = _S1821;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1823;
    (&_S1823)->primal_0 = _S1816;
    (&_S1823)->differential_0 = _S1821;
    s_bwd_prop_dot_0(&_S1822, &_S1823, _S1819);
    float _S1824 = - _S1820;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1825;
    (&_S1825)->primal_0 = _S1815;
    (&_S1825)->differential_0 = _S1821;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1826;
    (&_S1826)->primal_0 = _S1816;
    (&_S1826)->differential_0 = _S1821;
    s_bwd_prop_dot_0(&_S1825, &_S1826, _S1824);
    float3  _S1827 = _S1823.differential_0 + _S1822.differential_0 + _S1826.differential_0;
    Matrix<float, 3, 3>  _S1828 = makeMatrix<float, 3, 3> (0.0f);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S1829;
    (&_S1829)->primal_0 = (*dpiscl_rot_1).primal_0;
    (&_S1829)->differential_0 = _S1828;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1830;
    (&_S1830)->primal_0 = (*dpray_d_1).primal_0;
    (&_S1830)->differential_0 = _S1821;
    s_bwd_prop_mul_2(&_S1829, &_S1830, _S1827);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S1831;
    (&_S1831)->primal_0 = (*dpiscl_rot_1).primal_0;
    (&_S1831)->differential_0 = _S1828;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1832;
    (&_S1832)->primal_0 = _S1814;
    (&_S1832)->differential_0 = _S1821;
    s_bwd_prop_mul_2(&_S1831, &_S1832, _S1825.differential_0);
    float3  _S1833 = - _S1832.differential_0;
    dpray_d_1->primal_0 = (*dpray_d_1).primal_0;
    dpray_d_1->differential_0 = _S1830.differential_0;
    dpray_o_1->primal_0 = (*dpray_o_1).primal_0;
    dpray_o_1->differential_0 = _S1832.differential_0;
    dprgb_0->primal_0 = (*dprgb_0).primal_0;
    dprgb_0->differential_0 = dpout_rgb_0;
    dpopacity_1->primal_0 = (*dpopacity_1).primal_0;
    dpopacity_1->differential_0 = 0.0f;
    Matrix<float, 3, 3>  _S1834 = _S1829.differential_0 + _S1831.differential_0;
    dpiscl_rot_1->primal_0 = (*dpiscl_rot_1).primal_0;
    dpiscl_rot_1->differential_0 = _S1834;
    dpmean_1->primal_0 = (*dpmean_1).primal_0;
    dpmean_1->differential_0 = _S1833;
    return;
}

inline __device__ void s_bwd_evaluate_color_3dgs_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1835, DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * _S1836, DiffPair_float_0 * _S1837, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1838, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1839, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1840, float3  _S1841, float _S1842)
{
    s_bwd_prop_evaluate_color_3dgs_0(_S1835, _S1836, _S1837, _S1838, _S1839, _S1840, _S1841, _S1842);
    return;
}

inline __device__ void evaluate_color_3dgs_vjp(float3  mean_3, Matrix<float, 3, 3>  iscl_rot_3, float opacity_3, float3  rgb_1, float3  ray_o_3, float3  ray_d_3, float3  v_out_rgb_0, float v_depth_0, float3  * v_mean_1, Matrix<float, 3, 3>  * v_iscl_rot_2, float * v_opacity_1, float3  * v_rgb_0, float3  * v_ray_o_2, float3  * v_ray_d_2)
{
    float3  _S1843 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_mean_1;
    (&dp_mean_1)->primal_0 = mean_3;
    (&dp_mean_1)->differential_0 = _S1843;
    Matrix<float, 3, 3>  _S1844 = makeMatrix<float, 3, 3> (0.0f);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 dp_iscl_rot_1;
    (&dp_iscl_rot_1)->primal_0 = iscl_rot_3;
    (&dp_iscl_rot_1)->differential_0 = _S1844;
    DiffPair_float_0 dp_opacity_1;
    (&dp_opacity_1)->primal_0 = opacity_3;
    (&dp_opacity_1)->differential_0 = 0.0f;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_rgb_0;
    (&dp_rgb_0)->primal_0 = rgb_1;
    (&dp_rgb_0)->differential_0 = _S1843;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_ray_o_1;
    (&dp_ray_o_1)->primal_0 = ray_o_3;
    (&dp_ray_o_1)->differential_0 = _S1843;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_ray_d_1;
    (&dp_ray_d_1)->primal_0 = ray_d_3;
    (&dp_ray_d_1)->differential_0 = _S1843;
    s_bwd_evaluate_color_3dgs_0(&dp_mean_1, &dp_iscl_rot_1, &dp_opacity_1, &dp_rgb_0, &dp_ray_o_1, &dp_ray_d_1, v_out_rgb_0, v_depth_0);
    *v_mean_1 = dp_mean_1.differential_0;
    *v_iscl_rot_2 = dp_iscl_rot_1.differential_0;
    *v_opacity_1 = dp_opacity_1.differential_0;
    *v_rgb_0 = dp_rgb_0.differential_0;
    *v_ray_o_2 = dp_ray_o_1.differential_0;
    *v_ray_d_2 = dp_ray_d_1.differential_0;
    return;
}

inline __device__ void evaluate_color_3dgs_normal(float3  mean_4, Matrix<float, 3, 3>  iscl_rot_4, float opacity_4, float3  rgb_2, float3  ray_o_4, float3  ray_d_4, float3  * out_rgb_1, float * depth_1, float3  * normal_0)
{
    *out_rgb_1 = rgb_2;
    float3  gro_0 = mul_2(iscl_rot_4, ray_o_4 - mean_4);
    float3  grd_2 = mul_2(iscl_rot_4, ray_d_4);
    float _S1845 = - dot_1(gro_0, grd_2) / dot_1(grd_2, grd_2);
    *depth_1 = _S1845;
    float3  n_4 = mul_3(gro_0 + make_float3 (2.0f * _S1845) * grd_2, iscl_rot_4);
    *normal_0 = - n_4 * make_float3 ((F32_rsqrt((dot_1(n_4, n_4)))));
    return;
}

inline __device__ float3  s_primal_ctx_mul_1(float3  _S1846, Matrix<float, 3, 3>  _S1847)
{
    return mul_3(_S1846, _S1847);
}

inline __device__ float s_primal_ctx_rsqrt_0(float _S1848)
{
    return (F32_rsqrt((_S1848)));
}

inline __device__ void s_bwd_prop_rsqrt_0(DiffPair_float_0 * _S1849, float _S1850)
{
    _d_rsqrt_0(_S1849, _S1850);
    return;
}

inline __device__ void s_bwd_prop_evaluate_color_3dgs_normal_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * dpmean_2, DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * dpiscl_rot_2, DiffPair_float_0 * dpopacity_2, DiffPair_vectorx3Cfloatx2C3x3E_0 * dprgb_1, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpray_o_2, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpray_d_2, float3  dpout_rgb_1, float dpdepth_1, float3  dpnormal_0)
{
    float3  _S1851 = (*dpray_o_2).primal_0 - (*dpmean_2).primal_0;
    float3  _S1852 = s_primal_ctx_mul_0((*dpiscl_rot_2).primal_0, _S1851);
    float3  _S1853 = s_primal_ctx_mul_0((*dpiscl_rot_2).primal_0, (*dpray_d_2).primal_0);
    float _S1854 = s_primal_ctx_dot_0(_S1853, _S1853);
    float _S1855 = - s_primal_ctx_dot_0(_S1852, _S1853);
    float _S1856 = _S1854 * _S1854;
    float _S1857 = 2.0f * (_S1855 / _S1854);
    float3  _S1858 = make_float3 (_S1857);
    float3  _S1859 = _S1852 + make_float3 (_S1857) * _S1853;
    float3  _S1860 = s_primal_ctx_mul_1(_S1859, (*dpiscl_rot_2).primal_0);
    float _S1861 = s_primal_ctx_dot_0(_S1860, _S1860);
    float3  _S1862 = - _S1860 * dpnormal_0;
    float3  _S1863 = make_float3 (s_primal_ctx_rsqrt_0(_S1861)) * dpnormal_0;
    float _S1864 = _S1862.x + _S1862.y + _S1862.z;
    DiffPair_float_0 _S1865;
    (&_S1865)->primal_0 = _S1861;
    (&_S1865)->differential_0 = 0.0f;
    s_bwd_prop_rsqrt_0(&_S1865, _S1864);
    float3  _S1866 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1867;
    (&_S1867)->primal_0 = _S1860;
    (&_S1867)->differential_0 = _S1866;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1868;
    (&_S1868)->primal_0 = _S1860;
    (&_S1868)->differential_0 = _S1866;
    s_bwd_prop_dot_0(&_S1867, &_S1868, _S1865.differential_0);
    float3  _S1869 = _S1868.differential_0 + _S1867.differential_0 + - _S1863;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1870;
    (&_S1870)->primal_0 = _S1859;
    (&_S1870)->differential_0 = _S1866;
    Matrix<float, 3, 3>  _S1871 = makeMatrix<float, 3, 3> (0.0f);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S1872;
    (&_S1872)->primal_0 = (*dpiscl_rot_2).primal_0;
    (&_S1872)->differential_0 = _S1871;
    s_bwd_prop_mul_0(&_S1870, &_S1872, _S1869);
    float3  _S1873 = _S1858 * _S1870.differential_0;
    float3  _S1874 = _S1853 * _S1870.differential_0;
    float _S1875 = (dpdepth_1 + 2.0f * (_S1874.x + _S1874.y + _S1874.z)) / _S1856;
    float _S1876 = _S1855 * - _S1875;
    float _S1877 = - (_S1854 * _S1875);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1878;
    (&_S1878)->primal_0 = _S1852;
    (&_S1878)->differential_0 = _S1866;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1879;
    (&_S1879)->primal_0 = _S1853;
    (&_S1879)->differential_0 = _S1866;
    s_bwd_prop_dot_0(&_S1878, &_S1879, _S1877);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1880;
    (&_S1880)->primal_0 = _S1853;
    (&_S1880)->differential_0 = _S1866;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1881;
    (&_S1881)->primal_0 = _S1853;
    (&_S1881)->differential_0 = _S1866;
    s_bwd_prop_dot_0(&_S1880, &_S1881, _S1876);
    float3  _S1882 = _S1873 + _S1879.differential_0 + _S1881.differential_0 + _S1880.differential_0;
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S1883;
    (&_S1883)->primal_0 = (*dpiscl_rot_2).primal_0;
    (&_S1883)->differential_0 = _S1871;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1884;
    (&_S1884)->primal_0 = (*dpray_d_2).primal_0;
    (&_S1884)->differential_0 = _S1866;
    s_bwd_prop_mul_2(&_S1883, &_S1884, _S1882);
    float3  _S1885 = _S1870.differential_0 + _S1878.differential_0;
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S1886;
    (&_S1886)->primal_0 = (*dpiscl_rot_2).primal_0;
    (&_S1886)->differential_0 = _S1871;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1887;
    (&_S1887)->primal_0 = _S1851;
    (&_S1887)->differential_0 = _S1866;
    s_bwd_prop_mul_2(&_S1886, &_S1887, _S1885);
    float3  _S1888 = - _S1887.differential_0;
    dpray_d_2->primal_0 = (*dpray_d_2).primal_0;
    dpray_d_2->differential_0 = _S1884.differential_0;
    dpray_o_2->primal_0 = (*dpray_o_2).primal_0;
    dpray_o_2->differential_0 = _S1887.differential_0;
    dprgb_1->primal_0 = (*dprgb_1).primal_0;
    dprgb_1->differential_0 = dpout_rgb_1;
    dpopacity_2->primal_0 = (*dpopacity_2).primal_0;
    dpopacity_2->differential_0 = 0.0f;
    Matrix<float, 3, 3>  _S1889 = _S1872.differential_0 + _S1883.differential_0 + _S1886.differential_0;
    dpiscl_rot_2->primal_0 = (*dpiscl_rot_2).primal_0;
    dpiscl_rot_2->differential_0 = _S1889;
    dpmean_2->primal_0 = (*dpmean_2).primal_0;
    dpmean_2->differential_0 = _S1888;
    return;
}

inline __device__ void s_bwd_evaluate_color_3dgs_normal_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1890, DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * _S1891, DiffPair_float_0 * _S1892, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1893, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1894, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1895, float3  _S1896, float _S1897, float3  _S1898)
{
    s_bwd_prop_evaluate_color_3dgs_normal_0(_S1890, _S1891, _S1892, _S1893, _S1894, _S1895, _S1896, _S1897, _S1898);
    return;
}

inline __device__ void evaluate_color_3dgs_normal_vjp(float3  mean_5, Matrix<float, 3, 3>  iscl_rot_5, float opacity_5, float3  rgb_3, float3  ray_o_5, float3  ray_d_5, float3  v_out_rgb_1, float v_depth_1, float3  v_normal_0, float3  * v_mean_2, Matrix<float, 3, 3>  * v_iscl_rot_3, float * v_opacity_2, float3  * v_rgb_1, float3  * v_ray_o_3, float3  * v_ray_d_3)
{
    float3  _S1899 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_mean_2;
    (&dp_mean_2)->primal_0 = mean_5;
    (&dp_mean_2)->differential_0 = _S1899;
    Matrix<float, 3, 3>  _S1900 = makeMatrix<float, 3, 3> (0.0f);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 dp_iscl_rot_2;
    (&dp_iscl_rot_2)->primal_0 = iscl_rot_5;
    (&dp_iscl_rot_2)->differential_0 = _S1900;
    DiffPair_float_0 dp_opacity_2;
    (&dp_opacity_2)->primal_0 = opacity_5;
    (&dp_opacity_2)->differential_0 = 0.0f;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_rgb_1;
    (&dp_rgb_1)->primal_0 = rgb_3;
    (&dp_rgb_1)->differential_0 = _S1899;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_ray_o_2;
    (&dp_ray_o_2)->primal_0 = ray_o_5;
    (&dp_ray_o_2)->differential_0 = _S1899;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_ray_d_2;
    (&dp_ray_d_2)->primal_0 = ray_d_5;
    (&dp_ray_d_2)->differential_0 = _S1899;
    s_bwd_evaluate_color_3dgs_normal_0(&dp_mean_2, &dp_iscl_rot_2, &dp_opacity_2, &dp_rgb_1, &dp_ray_o_2, &dp_ray_d_2, v_out_rgb_1, v_depth_1, v_normal_0);
    *v_mean_2 = dp_mean_2.differential_0;
    *v_iscl_rot_3 = dp_iscl_rot_2.differential_0;
    *v_opacity_2 = dp_opacity_2.differential_0;
    *v_rgb_1 = dp_rgb_1.differential_0;
    *v_ray_o_3 = dp_ray_o_2.differential_0;
    *v_ray_d_3 = dp_ray_d_2.differential_0;
    return;
}

inline __device__ Matrix<float, 3, 3>  compute_2dgs_iscl_rot(float4  quat_7, float3  scale_6)
{
    float x_34 = quat_7.y;
    float x2_7 = x_34 * x_34;
    float y2_7 = quat_7.z * quat_7.z;
    float z2_7 = quat_7.w * quat_7.w;
    float xy_7 = quat_7.y * quat_7.z;
    float xz_7 = quat_7.y * quat_7.w;
    float yz_7 = quat_7.z * quat_7.w;
    float wx_7 = quat_7.x * quat_7.y;
    float wy_7 = quat_7.x * quat_7.z;
    float wz_7 = quat_7.x * quat_7.w;
    return mul_1(makeMatrix<float, 3, 3> ((F32_exp((- scale_6.x))), 0.0f, 0.0f, 0.0f, (F32_exp((- scale_6.y))), 0.0f, 0.0f, 0.0f, 1.0f), transpose_0(transpose_0(makeMatrix<float, 3, 3> (1.0f - 2.0f * (y2_7 + z2_7), 2.0f * (xy_7 + wz_7), 2.0f * (xz_7 - wy_7), 2.0f * (xy_7 - wz_7), 1.0f - 2.0f * (x2_7 + z2_7), 2.0f * (yz_7 + wx_7), 2.0f * (xz_7 + wy_7), 2.0f * (yz_7 - wx_7), 1.0f - 2.0f * (x2_7 + y2_7)))));
}

inline __device__ void s_bwd_prop_compute_2dgs_iscl_rot_0(DiffPair_vectorx3Cfloatx2C4x3E_0 * dpquat_1, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpscale_1, Matrix<float, 3, 3>  _s_dOut_4)
{
    float _S1901 = (*dpquat_1).primal_0.y;
    float x2_8 = _S1901 * _S1901;
    float y2_8 = (*dpquat_1).primal_0.z * (*dpquat_1).primal_0.z;
    float z2_8 = (*dpquat_1).primal_0.w * (*dpquat_1).primal_0.w;
    float xy_8 = (*dpquat_1).primal_0.y * (*dpquat_1).primal_0.z;
    float xz_8 = (*dpquat_1).primal_0.y * (*dpquat_1).primal_0.w;
    float yz_8 = (*dpquat_1).primal_0.z * (*dpquat_1).primal_0.w;
    float wx_8 = (*dpquat_1).primal_0.x * (*dpquat_1).primal_0.y;
    float wy_8 = (*dpquat_1).primal_0.x * (*dpquat_1).primal_0.z;
    float wz_8 = (*dpquat_1).primal_0.x * (*dpquat_1).primal_0.w;
    float _S1902 = - (*dpscale_1).primal_0.x;
    float _S1903 = - (*dpscale_1).primal_0.y;
    Matrix<float, 3, 3>  _S1904 = transpose_0(transpose_0(makeMatrix<float, 3, 3> (1.0f - 2.0f * (y2_8 + z2_8), 2.0f * (xy_8 + wz_8), 2.0f * (xz_8 - wy_8), 2.0f * (xy_8 - wz_8), 1.0f - 2.0f * (x2_8 + z2_8), 2.0f * (yz_8 + wx_8), 2.0f * (xz_8 + wy_8), 2.0f * (yz_8 - wx_8), 1.0f - 2.0f * (x2_8 + y2_8))));
    Matrix<float, 3, 3>  _S1905 = makeMatrix<float, 3, 3> (0.0f);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S1906;
    (&_S1906)->primal_0 = makeMatrix<float, 3, 3> (s_primal_ctx_exp_1(_S1902), 0.0f, 0.0f, 0.0f, s_primal_ctx_exp_1(_S1903), 0.0f, 0.0f, 0.0f, 1.0f);
    (&_S1906)->differential_0 = _S1905;
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S1907;
    (&_S1907)->primal_0 = _S1904;
    (&_S1907)->differential_0 = _S1905;
    s_bwd_prop_mul_1(&_S1906, &_S1907, _s_dOut_4);
    Matrix<float, 3, 3>  _S1908 = transpose_0(_S1907.differential_0);
    DiffPair_float_0 _S1909;
    (&_S1909)->primal_0 = _S1903;
    (&_S1909)->differential_0 = 0.0f;
    s_bwd_prop_exp_1(&_S1909, _S1906.differential_0.rows[int(1)].y);
    float _S1910 = - _S1909.differential_0;
    DiffPair_float_0 _S1911;
    (&_S1911)->primal_0 = _S1902;
    (&_S1911)->differential_0 = 0.0f;
    s_bwd_prop_exp_1(&_S1911, _S1906.differential_0.rows[int(0)].x);
    Matrix<float, 3, 3>  _S1912 = transpose_0(_S1908);
    float _S1913 = 2.0f * - _S1912.rows[int(2)].z;
    float _S1914 = 2.0f * _S1912.rows[int(2)].y;
    float _S1915 = 2.0f * _S1912.rows[int(2)].x;
    float _S1916 = 2.0f * _S1912.rows[int(1)].z;
    float _S1917 = 2.0f * - _S1912.rows[int(1)].y;
    float _S1918 = 2.0f * _S1912.rows[int(1)].x;
    float _S1919 = 2.0f * _S1912.rows[int(0)].z;
    float _S1920 = 2.0f * _S1912.rows[int(0)].y;
    float _S1921 = 2.0f * - _S1912.rows[int(0)].x;
    float _S1922 = - _S1918 + _S1920;
    float _S1923 = _S1915 + - _S1919;
    float _S1924 = - _S1914 + _S1916;
    float _S1925 = _S1914 + _S1916;
    float _S1926 = _S1915 + _S1919;
    float _S1927 = _S1918 + _S1920;
    float _S1928 = (*dpquat_1).primal_0.w * (_S1917 + _S1921);
    float _S1929 = (*dpquat_1).primal_0.z * (_S1913 + _S1921);
    float _S1930 = (*dpquat_1).primal_0.y * (_S1913 + _S1917);
    float _S1931 = (*dpquat_1).primal_0.x * _S1922 + (*dpquat_1).primal_0.z * _S1925 + (*dpquat_1).primal_0.y * _S1926 + _S1928 + _S1928;
    float _S1932 = (*dpquat_1).primal_0.x * _S1923 + (*dpquat_1).primal_0.w * _S1925 + (*dpquat_1).primal_0.y * _S1927 + _S1929 + _S1929;
    float _S1933 = (*dpquat_1).primal_0.x * _S1924 + (*dpquat_1).primal_0.w * _S1926 + (*dpquat_1).primal_0.z * _S1927 + _S1930 + _S1930;
    float _S1934 = (*dpquat_1).primal_0.w * _S1922 + (*dpquat_1).primal_0.z * _S1923 + (*dpquat_1).primal_0.y * _S1924;
    float3  _S1935 = make_float3 (- _S1911.differential_0, _S1910, 0.0f);
    dpscale_1->primal_0 = (*dpscale_1).primal_0;
    dpscale_1->differential_0 = _S1935;
    float4  _S1936 = make_float4 (0.0f);
    *&((&_S1936)->w) = _S1931;
    *&((&_S1936)->z) = _S1932;
    *&((&_S1936)->y) = _S1933;
    *&((&_S1936)->x) = _S1934;
    dpquat_1->primal_0 = (*dpquat_1).primal_0;
    dpquat_1->differential_0 = _S1936;
    return;
}

inline __device__ void s_bwd_compute_2dgs_iscl_rot_0(DiffPair_vectorx3Cfloatx2C4x3E_0 * _S1937, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S1938, Matrix<float, 3, 3>  _S1939)
{
    s_bwd_prop_compute_2dgs_iscl_rot_0(_S1937, _S1938, _S1939);
    return;
}

inline __device__ void compute_2dgs_iscl_rot_vjp(float4  quat_8, float3  scale_7, Matrix<float, 3, 3>  v_iscl_rot_4, float4  * v_quat_1, float3  * v_scale_1)
{
    float4  _S1940 = make_float4 (0.0f);
    DiffPair_vectorx3Cfloatx2C4x3E_0 dp_quat_1;
    (&dp_quat_1)->primal_0 = quat_8;
    (&dp_quat_1)->differential_0 = _S1940;
    float3  _S1941 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_scale_1;
    (&dp_scale_1)->primal_0 = scale_7;
    (&dp_scale_1)->differential_0 = _S1941;
    s_bwd_compute_2dgs_iscl_rot_0(&dp_quat_1, &dp_scale_1, v_iscl_rot_4);
    *v_quat_1 = dp_quat_1.differential_0;
    *v_scale_1 = dp_scale_1.differential_0;
    return;
}

inline __device__ float evaluate_alpha_2dgs(float3  mean_6, Matrix<float, 3, 3>  iscl_rot_6, float opacity_6, float3  ray_o_6, float3  ray_d_6)
{
    SurfelHit_0 h_0;
    float3  gro_1 = mul_2(iscl_rot_6, ray_o_6 - mean_6);
    float3  grd_3 = mul_2(iscl_rot_6, ray_d_6);
    float _S1942 = grd_3.z;
    if((_S1942 * _S1942) > (9.99999997475242708e-07f * dot_1(ray_d_6, ray_d_6)))
    {
        float _S1943 = - gro_1.z / _S1942;
        (&h_0)->t_hit_0 = _S1943;
        float2  uv_45 = float2 {gro_1.x, gro_1.y} + make_float2 (_S1943) * float2 {grd_3.x, grd_3.y};
        (&h_0)->g_0 = (F32_exp((-0.5f * dot_0(uv_45, uv_45))));
    }
    else
    {
        (&h_0)->t_hit_0 = 0.0f;
        (&h_0)->g_0 = 0.0f;
    }
    SurfelHit_0 _S1944 = h_0;
    return opacity_6 * _S1944.g_0;
}

inline __device__ float evaluate_2dgs(float3  mean_7, Matrix<float, 3, 3>  iscl_rot_7, float opacity_7, float3  rgb_4, float3  ray_o_7, float3  ray_d_7, float3  * out_rgb_2, float * depth_2, float3  * normal_1)
{
    *out_rgb_2 = rgb_4;
    SurfelHit_0 h_1;
    float3  gro_2 = mul_2(iscl_rot_7, ray_o_7 - mean_7);
    float3  grd_4 = mul_2(iscl_rot_7, ray_d_7);
    float _S1945 = grd_4.z;
    if((_S1945 * _S1945) > (9.99999997475242708e-07f * dot_1(ray_d_7, ray_d_7)))
    {
        float _S1946 = - gro_2.z / _S1945;
        (&h_1)->t_hit_0 = _S1946;
        float2  uv_46 = float2 {gro_2.x, gro_2.y} + make_float2 (_S1946) * float2 {grd_4.x, grd_4.y};
        (&h_1)->g_0 = (F32_exp((-0.5f * dot_0(uv_46, uv_46))));
    }
    else
    {
        (&h_1)->t_hit_0 = 0.0f;
        (&h_1)->g_0 = 0.0f;
    }
    SurfelHit_0 _S1947 = h_1;
    *depth_2 = _S1947.t_hit_0;
    float3  n_5 = make_float3 (iscl_rot_7.rows[int(2)].x, iscl_rot_7.rows[int(2)].y, iscl_rot_7.rows[int(2)].z);
    float3  _S1948;
    if((dot_1(n_5, ray_d_7)) > 0.0f)
    {
        _S1948 = - n_5;
    }
    else
    {
        _S1948 = n_5;
    }
    *normal_1 = _S1948;
    return opacity_7 * _S1947.g_0;
}

inline __device__ void evaluate_color_2dgs(float3  mean_8, Matrix<float, 3, 3>  iscl_rot_8, float opacity_8, float3  rgb_5, float3  ray_o_8, float3  ray_d_8, float3  * out_rgb_3, float * depth_3, float3  * normal_2)
{
    float _S1949 = evaluate_2dgs(mean_8, iscl_rot_8, opacity_8, rgb_5, ray_o_8, ray_d_8, out_rgb_3, depth_3, normal_2);
    return;
}

inline __device__ float s_primal_ctx_dot_1(float2  _S1950, float2  _S1951)
{
    return dot_0(_S1950, _S1951);
}

inline __device__ void s_bwd_prop_dot_1(DiffPair_vectorx3Cfloatx2C2x3E_0 * _S1952, DiffPair_vectorx3Cfloatx2C2x3E_0 * _S1953, float _S1954)
{
    _d_dot_0(_S1952, _S1953, _S1954);
    return;
}

inline __device__ void s_bwd_prop_evaluate_2dgs_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * dpmean_3, DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * dpiscl_rot_3, DiffPair_float_0 * dpopacity_3, DiffPair_vectorx3Cfloatx2C3x3E_0 * dprgb_2, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpray_o_3, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpray_d_3, float3  dpout_rgb_2, float dpdepth_2, float3  dpnormal_1, float _s_dOut_5)
{
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S1955 = *dpiscl_rot_3;
    DiffPair_float_0 _S1956 = *dpopacity_3;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1957 = *dpray_d_3;
    float2  _S1958 = make_float2 (0.0f);
    float3  _S1959 = (*dpray_o_3).primal_0 - (*dpmean_3).primal_0;
    float3  _S1960 = s_primal_ctx_mul_0((*dpiscl_rot_3).primal_0, _S1959);
    float3  _S1961 = s_primal_ctx_mul_0((*dpiscl_rot_3).primal_0, (*dpray_d_3).primal_0);
    float _S1962 = _S1961.z;
    float _S1963 = _S1962 * _S1962;
    bool _S1964 = _S1963 > (9.99999997475242708e-07f * s_primal_ctx_dot_0((*dpray_d_3).primal_0, (*dpray_d_3).primal_0));
    SurfelHit_0 h_2;
    float _S1965;
    float _S1966;
    float _S1967;
    float2  _S1968;
    float2  _S1969;
    float2  _S1970;
    if(_S1964)
    {
        float _S1971 = - _S1960.z;
        float _S1972 = _S1971 / _S1962;
        float2  _S1973 = make_float2 (_S1972);
        float2  _S1974 = float2 {_S1961.x, _S1961.y};
        float2  uv_47 = float2 {_S1960.x, _S1960.y} + make_float2 (_S1972) * _S1974;
        float _S1975 = -0.5f * s_primal_ctx_dot_1(uv_47, uv_47);
        (&h_2)->g_0 = s_primal_ctx_exp_1(_S1975);
        (&h_2)->t_hit_0 = _S1972;
        _S1965 = _S1975;
        _S1968 = uv_47;
        _S1969 = _S1973;
        _S1970 = _S1974;
        _S1966 = _S1963;
        _S1967 = _S1971;
    }
    else
    {
        (&h_2)->g_0 = 0.0f;
        (&h_2)->t_hit_0 = 0.0f;
        _S1965 = 0.0f;
        _S1968 = _S1958;
        _S1969 = _S1958;
        _S1970 = _S1958;
        _S1966 = 0.0f;
        _S1967 = 0.0f;
    }
    float3  n_6 = make_float3 (_S1955.primal_0.rows[int(2)].x, _S1955.primal_0.rows[int(2)].y, _S1955.primal_0.rows[int(2)].z);
    bool _S1976 = (s_primal_ctx_dot_0(n_6, _S1957.primal_0)) > 0.0f;
    float3  _S1977 = make_float3 (0.0f);
    SurfelHit_0 _S1978 = SurfelHit_x24_syn_dzero_0();
    float _S1979 = _S1956.primal_0 * _s_dOut_5;
    float _S1980 = h_2.g_0 * _s_dOut_5;
    SurfelHit_0 _S1981 = _S1978;
    (&_S1981)->g_0 = _S1979;
    SurfelHit_0 _S1982 = _S1978;
    SurfelHit_0 _S1983 = _S1981;
    SurfelHit_0 _S1984 = SurfelHit_x24_syn_dadd_0(&_S1982, &_S1983);
    float3  _S1985;
    if(_S1976)
    {
        _S1985 = - dpnormal_1;
    }
    else
    {
        _S1985 = dpnormal_1;
    }
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1986;
    (&_S1986)->primal_0 = n_6;
    (&_S1986)->differential_0 = _S1977;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1987;
    (&_S1987)->primal_0 = _S1957.primal_0;
    (&_S1987)->differential_0 = _S1977;
    s_bwd_prop_dot_0(&_S1986, &_S1987, 0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S1988 = _S1987;
    float3  _S1989 = _S1986.differential_0 + _S1985;
    float3  _S1990 = _S1977;
    *&((&_S1990)->z) = _S1989.z;
    *&((&_S1990)->y) = _S1989.y;
    *&((&_S1990)->x) = _S1989.x;
    Matrix<float, 3, 3>  _S1991 = makeMatrix<float, 3, 3> (0.0f);
    Matrix<float, 3, 3>  _S1992 = _S1991;
    _S1992[int(2)] = _S1990;
    Matrix<float, 3, 3>  _S1993 = _S1992;
    SurfelHit_0 _S1994 = _S1978;
    (&_S1994)->t_hit_0 = dpdepth_2;
    SurfelHit_0 _S1995 = _S1984;
    SurfelHit_0 _S1996 = _S1994;
    SurfelHit_0 _S1997 = SurfelHit_x24_syn_dadd_0(&_S1995, &_S1996);
    float3  _S1998;
    if(_S1964)
    {
        DiffPair_float_0 _S1999;
        (&_S1999)->primal_0 = _S1965;
        (&_S1999)->differential_0 = 0.0f;
        s_bwd_prop_exp_1(&_S1999, _S1997.g_0);
        float _S2000 = -0.5f * _S1999.differential_0;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S2001;
        (&_S2001)->primal_0 = _S1968;
        (&_S2001)->differential_0 = _S1958;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S2002;
        (&_S2002)->primal_0 = _S1968;
        (&_S2002)->differential_0 = _S1958;
        s_bwd_prop_dot_1(&_S2001, &_S2002, _S2000);
        float2  _S2003 = _S2002.differential_0 + _S2001.differential_0;
        float2  _S2004 = _S1969 * _S2003;
        float2  _S2005 = _S1970 * _S2003;
        float _S2006 = (_S1997.t_hit_0 + _S2005.x + _S2005.y) / _S1966;
        float3  _S2007 = make_float3 (_S2003.x, _S2003.y, - (_S1962 * _S2006));
        float3  _S2008 = make_float3 (_S2004.x, _S2004.y, 0.0f);
        _S1965 = _S1967 * - _S2006;
        _S1985 = _S2008;
        _S1998 = _S2007;
    }
    else
    {
        _S1965 = 0.0f;
        _S1985 = _S1977;
        _S1998 = _S1977;
    }
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S2009;
    (&_S2009)->primal_0 = _S1957.primal_0;
    (&_S2009)->differential_0 = _S1977;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S2010;
    (&_S2010)->primal_0 = _S1957.primal_0;
    (&_S2010)->differential_0 = _S1977;
    s_bwd_prop_dot_0(&_S2009, &_S2010, 0.0f);
    float3  _S2011 = _S1985 + make_float3 (0.0f, 0.0f, _S1965);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S2012;
    (&_S2012)->primal_0 = _S1955.primal_0;
    (&_S2012)->differential_0 = _S1991;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S2013;
    (&_S2013)->primal_0 = _S1957.primal_0;
    (&_S2013)->differential_0 = _S1977;
    s_bwd_prop_mul_2(&_S2012, &_S2013, _S2011);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S2014;
    (&_S2014)->primal_0 = _S1955.primal_0;
    (&_S2014)->differential_0 = _S1991;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S2015;
    (&_S2015)->primal_0 = _S1959;
    (&_S2015)->differential_0 = _S1977;
    s_bwd_prop_mul_2(&_S2014, &_S2015, _S1998);
    float3  _S2016 = - _S2015.differential_0;
    float3  _S2017 = _S2010.differential_0 + _S2009.differential_0 + _S2013.differential_0 + _S1988.differential_0;
    dpray_d_3->primal_0 = (*dpray_d_3).primal_0;
    dpray_d_3->differential_0 = _S2017;
    dpray_o_3->primal_0 = (*dpray_o_3).primal_0;
    dpray_o_3->differential_0 = _S2015.differential_0;
    dprgb_2->primal_0 = (*dprgb_2).primal_0;
    dprgb_2->differential_0 = dpout_rgb_2;
    dpopacity_3->primal_0 = (*dpopacity_3).primal_0;
    dpopacity_3->differential_0 = _S1980;
    Matrix<float, 3, 3>  _S2018 = _S2012.differential_0 + _S2014.differential_0 + _S1993;
    dpiscl_rot_3->primal_0 = (*dpiscl_rot_3).primal_0;
    dpiscl_rot_3->differential_0 = _S2018;
    dpmean_3->primal_0 = (*dpmean_3).primal_0;
    dpmean_3->differential_0 = _S2016;
    return;
}

inline __device__ void s_bwd_evaluate_2dgs_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * _S2019, DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * _S2020, DiffPair_float_0 * _S2021, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S2022, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S2023, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S2024, float3  _S2025, float _S2026, float3  _S2027, float _S2028)
{
    s_bwd_prop_evaluate_2dgs_0(_S2019, _S2020, _S2021, _S2022, _S2023, _S2024, _S2025, _S2026, _S2027, _S2028);
    return;
}

inline __device__ void evaluate_2dgs_vjp(float3  mean_9, Matrix<float, 3, 3>  iscl_rot_9, float opacity_9, float3  rgb_6, float3  ray_o_9, float3  ray_d_9, float v_alpha_1, float3  v_out_rgb_2, float v_depth_2, float3  v_normal_1, float3  * v_mean_3, Matrix<float, 3, 3>  * v_iscl_rot_5, float * v_opacity_3, float3  * v_rgb_2, float3  * v_ray_o_4, float3  * v_ray_d_4)
{
    float3  _S2029 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_mean_3;
    (&dp_mean_3)->primal_0 = mean_9;
    (&dp_mean_3)->differential_0 = _S2029;
    Matrix<float, 3, 3>  _S2030 = makeMatrix<float, 3, 3> (0.0f);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 dp_iscl_rot_3;
    (&dp_iscl_rot_3)->primal_0 = iscl_rot_9;
    (&dp_iscl_rot_3)->differential_0 = _S2030;
    DiffPair_float_0 dp_opacity_3;
    (&dp_opacity_3)->primal_0 = opacity_9;
    (&dp_opacity_3)->differential_0 = 0.0f;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_rgb_2;
    (&dp_rgb_2)->primal_0 = rgb_6;
    (&dp_rgb_2)->differential_0 = _S2029;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_ray_o_3;
    (&dp_ray_o_3)->primal_0 = ray_o_9;
    (&dp_ray_o_3)->differential_0 = _S2029;
    DiffPair_vectorx3Cfloatx2C3x3E_0 dp_ray_d_3;
    (&dp_ray_d_3)->primal_0 = ray_d_9;
    (&dp_ray_d_3)->differential_0 = _S2029;
    s_bwd_evaluate_2dgs_0(&dp_mean_3, &dp_iscl_rot_3, &dp_opacity_3, &dp_rgb_2, &dp_ray_o_3, &dp_ray_d_3, v_out_rgb_2, v_depth_2, v_normal_1, v_alpha_1);
    *v_mean_3 = dp_mean_3.differential_0;
    *v_iscl_rot_5 = dp_iscl_rot_3.differential_0;
    *v_opacity_3 = dp_opacity_3.differential_0;
    *v_rgb_2 = dp_rgb_2.differential_0;
    *v_ray_o_4 = dp_ray_o_3.differential_0;
    *v_ray_d_4 = dp_ray_d_3.differential_0;
    return;
}

inline __device__ uint stochastic_hash(uint pixel_0, uint splat_0, uint frame_0)
{
    uint state_0 = frame_0 * 747796405U + 2891336453U;
    uint word_0 = ((state_0 >> ((state_0 >> 28U) + 4U)) ^ state_0) * 277803737U;
    uint state_1 = (splat_0 ^ ((word_0 >> 22U) ^ word_0)) * 747796405U + 2891336453U;
    uint word_1 = ((state_1 >> ((state_1 >> 28U) + 4U)) ^ state_1) * 277803737U;
    uint state_2 = (pixel_0 ^ ((word_1 >> 22U) ^ word_1)) * 747796405U + 2891336453U;
    uint word_2 = ((state_2 >> ((state_2 >> 28U) + 4U)) ^ state_2) * 277803737U;
    return (word_2 >> 22U) ^ word_2;
}

inline __device__ float stochastic_uniform(uint h_3, uint sample_0)
{
    uint state_3 = (h_3 + sample_0) * 747796405U + 2891336453U;
    uint word_3 = ((state_3 >> ((state_3 >> 28U) + 4U)) ^ state_3) * 277803737U;
    return float(((word_3 >> 22U) ^ word_3) >> 8U) * 5.9604644775390625e-08f;
}

inline __device__ float3  max_0(float3  x_35, float3  y_3)
{
    float3  result_14;
    int i_10 = int(0);
    for(;;)
    {
        if(i_10 < int(3))
        {
        }
        else
        {
            break;
        }
        *_slang_vector_get_element_ptr(&result_14, i_10) = (F32_max((_slang_vector_get_element(x_35, i_10)), (_slang_vector_get_element(y_3, i_10))));
        i_10 = i_10 + int(1);
    }
    return result_14;
}

struct FootprintDisc_0
{
    float3  c0_0;
    float3  a_2;
    float3  b_2;
    bool inside_0;
};

inline __device__ bool footprint_planar_cov(float3  mean_10, float4  quat_9, float3  log_scale_0, float opacity_10, Matrix<float, 3, 3>  R_5, float3  t_3, float4  intrins_34, bool surfel_0, int planar_0, float2  * centre_0, float3  * cov_0)
{
    bool ok_4;
    if(planar_0 == int(2))
    {
        float3  scale_8 = exp_0(log_scale_0);
        if(surfel_0)
        {
            *&((&scale_8)->z) = 0.0f;
        }
        float4  _S2031 = normalize_1(quat_9);
        float x_36 = _S2031.y;
        float x2_9 = x_36 * x_36;
        float y2_9 = _S2031.z * _S2031.z;
        float z2_9 = _S2031.w * _S2031.w;
        float xy_9 = _S2031.y * _S2031.z;
        float xz_9 = _S2031.y * _S2031.w;
        float yz_9 = _S2031.z * _S2031.w;
        float wx_9 = _S2031.x * _S2031.y;
        float wy_9 = _S2031.x * _S2031.z;
        float wz_9 = _S2031.x * _S2031.w;
        Matrix<float, 3, 3>  M_3 = mul_1(transpose_0(makeMatrix<float, 3, 3> (1.0f - 2.0f * (y2_9 + z2_9), 2.0f * (xy_9 + wz_9), 2.0f * (xz_9 - wy_9), 2.0f * (xy_9 - wz_9), 1.0f - 2.0f * (x2_9 + z2_9), 2.0f * (yz_9 + wx_9), 2.0f * (xz_9 + wy_9), 2.0f * (yz_9 - wx_9), 1.0f - 2.0f * (x2_9 + y2_9))), makeMatrix<float, 3, 3> (scale_8.x, 0.0f, 0.0f, 0.0f, scale_8.y, 0.0f, 0.0f, 0.0f, scale_8.z));
        Matrix<float, 3, 3>  covar_c_0 = mul_1(mul_1(R_5, mul_1(M_3, transpose_0(M_3))), transpose_0(R_5));
        float3  mean_c_0 = mul_2(R_5, mean_10) + t_3;
        float r2_5 = 2.0f * (F32_log((opacity_10 / 0.00392156885936856f)));
        float fx_13 = intrins_34.x;
        float fy_13 = intrins_34.y;
        *centre_0 = make_float2 (fx_13 * mean_c_0.x + intrins_34.z, fy_13 * mean_c_0.y + intrins_34.w);
        *cov_0 = make_float3 (r2_5) * make_float3 (fx_13 * fx_13 * covar_c_0.rows[int(0)].x, fx_13 * fy_13 * covar_c_0.rows[int(0)].y, fy_13 * fy_13 * covar_c_0.rows[int(1)].y);
        ok_4 = true;
    }
    else
    {
        FootprintDisc_0 _S2032;
        for(;;)
        {
            float4  _S2033 = normalize_1(quat_9);
            float x_37 = _S2033.y;
            float x2_10 = x_37 * x_37;
            float y2_10 = _S2033.z * _S2033.z;
            float z2_10 = _S2033.w * _S2033.w;
            float xy_10 = _S2033.y * _S2033.z;
            float xz_10 = _S2033.y * _S2033.w;
            float yz_10 = _S2033.z * _S2033.w;
            float wx_10 = _S2033.x * _S2033.y;
            float wy_10 = _S2033.x * _S2033.z;
            float wz_10 = _S2033.x * _S2033.w;
            Matrix<float, 3, 3>  axes_0 = transpose_0(mul_1(R_5, transpose_0(makeMatrix<float, 3, 3> (1.0f - 2.0f * (y2_10 + z2_10), 2.0f * (xy_10 + wz_10), 2.0f * (xz_10 - wy_10), 2.0f * (xy_10 - wz_10), 1.0f - 2.0f * (x2_10 + z2_10), 2.0f * (yz_10 + wx_10), 2.0f * (xz_10 + wy_10), 2.0f * (yz_10 - wx_10), 1.0f - 2.0f * (x2_10 + y2_10)))));
            float3  _S2034 = mul_2(R_5, mean_10) + t_3;
            float3  _S2035 = exp_0(log_scale_0);
            float _S2036 = 2.0f * (F32_log((opacity_10 / 0.00392156885936856f)));
            for(;;)
            {
                FootprintDisc_0 d_1;
                (&d_1)->inside_0 = false;
                if(surfel_0)
                {
                    float r_114 = (F32_sqrt((_S2036)));
                    (&d_1)->c0_0 = _S2034;
                    (&d_1)->a_2 = make_float3 (r_114 * _S2035.x) * axes_0.rows[int(0)];
                    (&d_1)->b_2 = make_float3 (r_114 * _S2035.y) * axes_0.rows[int(1)];
                    _S2032 = d_1;
                    break;
                }
                float3  _S2037 = max_0(_S2035, make_float3 (0.00100000004749745f * (F32_max((_S2035.x), ((F32_max((_S2035.y), (_S2035.z))))))));
                float3  h_4 = mul_2(axes_0, _S2034) / _S2037;
                float hh_0 = dot_1(h_4, h_4);
                if(!(hh_0 > (1.0010000467300415f * _S2036)))
                {
                    (&d_1)->inside_0 = true;
                    (&d_1)->c0_0 = _S2034;
                    float3  _S2038 = make_float3 (0.0f);
                    (&d_1)->a_2 = _S2038;
                    (&d_1)->b_2 = _S2038;
                    _S2032 = d_1;
                    break;
                }
                float _S2039 = 1.0f - _S2036 / hh_0;
                float rho_0 = (F32_sqrt((_S2036 * _S2039)));
                float3  h_5 = h_4 * make_float3 ((F32_rsqrt((hh_0))));
                float _S2040 = h_5.z;
                float sg_0;
                if(_S2040 >= 0.0f)
                {
                    sg_0 = 1.0f;
                }
                else
                {
                    sg_0 = -1.0f;
                }
                float p_0 = -1.0f / (sg_0 + _S2040);
                float _S2041 = h_5.x;
                float _S2042 = h_5.y;
                float o_0 = _S2041 * _S2042 * p_0;
                float3  _S2043 = make_float3 (rho_0) * _S2037;
                float3  u1_0 = _S2043 * make_float3 (1.0f + sg_0 * _S2041 * _S2041 * p_0, sg_0 * o_0, - sg_0 * _S2041);
                float3  u2_0 = _S2043 * make_float3 (o_0, sg_0 + _S2042 * _S2042 * p_0, - _S2042);
                (&d_1)->c0_0 = _S2034 * make_float3 (_S2039);
                (&d_1)->a_2 = mul_3(u1_0, axes_0);
                (&d_1)->b_2 = mul_3(u2_0, axes_0);
                _S2032 = d_1;
                break;
            }
            break;
        }
        for(;;)
        {
            *centre_0 = make_float2 (0.0f);
            *cov_0 = make_float3 (0.0f);
            FootprintDisc_0 _S2044 = _S2032;
            float _S2045 = _S2032.c0_0.z;
            FootprintDisc_0 _S2046 = _S2032;
            float _S2047 = _S2032.a_2.z;
            FootprintDisc_0 _S2048 = _S2032;
            float _S2049 = _S2032.b_2.z;
            float den_0 = _S2045 * _S2045 - _S2047 * _S2047 - _S2049 * _S2049;
            if(_S2032.inside_0)
            {
                ok_4 = true;
            }
            else
            {
                if(_S2045 > 0.0f)
                {
                    ok_4 = den_0 > (9.99999997475242708e-07f * _S2045 * _S2045);
                }
                else
                {
                    ok_4 = false;
                }
                ok_4 = !ok_4;
            }
            if(ok_4)
            {
                break;
            }
            float inv_0 = 1.0f / den_0;
            float _S2050 = _S2044.c0_0.x;
            float _S2051 = _S2046.a_2.x;
            float _S2052 = _S2048.b_2.x;
            float _S2053 = _S2044.c0_0.y;
            float _S2054 = _S2046.a_2.y;
            float _S2055 = _S2048.b_2.y;
            float2  ctr_0 = make_float2 (_S2050 * _S2045 - _S2051 * _S2047 - _S2052 * _S2049, _S2053 * _S2045 - _S2054 * _S2047 - _S2055 * _S2049) * make_float2 (inv_0);
            float ab_x_0 = _S2051 * _S2049 - _S2047 * _S2052;
            float ab_y_0 = _S2054 * _S2049 - _S2047 * _S2055;
            float ca_x_0 = _S2050 * _S2047 - _S2045 * _S2051;
            float cb_x_0 = _S2050 * _S2049 - _S2045 * _S2052;
            float ca_y_0 = _S2053 * _S2047 - _S2045 * _S2054;
            float cb_y_0 = _S2053 * _S2049 - _S2045 * _S2055;
            float fx_14 = intrins_34.x;
            float fy_14 = intrins_34.y;
            *centre_0 = make_float2 (fx_14 * ctr_0.x + intrins_34.z, fy_14 * ctr_0.y + intrins_34.w);
            *cov_0 = make_float3 (fx_14 * fx_14 * (F32_max((ca_x_0 * ca_x_0 + cb_x_0 * cb_x_0 - ab_x_0 * ab_x_0), (0.0f))) * inv_0 * inv_0, fx_14 * fy_14 * (ca_x_0 * ca_y_0 + cb_x_0 * cb_y_0 - ab_x_0 * ab_y_0) * inv_0 * inv_0, fy_14 * fy_14 * (F32_max((ca_y_0 * ca_y_0 + cb_y_0 * cb_y_0 - ab_y_0 * ab_y_0), (0.0f))) * inv_0 * inv_0);
            break;
        }
        ok_4 = !ok_4;
    }
    *&(cov_0->x) = *&(cov_0->x) + 0.00999999977648258f;
    *&(cov_0->z) = *&(cov_0->z) + 0.00999999977648258f;
    return ok_4;
}

struct FootprintRay_0
{
    float3  c_4;
    float3  w_0;
    float f_0;
};

inline __device__ int footprint_rays_coverage(float3  mean_11, Matrix<float, 3, 3>  M_4, float opacity_11, bool surfel_1, float3  o_1, float3  d0_0, float3  d1_0, float3  d2_0, float3  d3_0)
{
    bool _S2056;
    if((dot_1(d0_0, d0_0)) == 0.0f)
    {
        _S2056 = true;
    }
    else
    {
        _S2056 = (dot_1(d1_0, d1_0)) == 0.0f;
    }
    if(_S2056)
    {
        _S2056 = true;
    }
    else
    {
        _S2056 = (dot_1(d2_0, d2_0)) == 0.0f;
    }
    if(_S2056)
    {
        _S2056 = true;
    }
    else
    {
        _S2056 = (dot_1(d3_0, d3_0)) == 0.0f;
    }
    if(_S2056)
    {
        return int(1);
    }
    int _S2057;
    float3  _S2058 = mul_2(M_4, o_1 - mean_11);
    float3  _S2059 = mul_2(M_4, d0_0);
    float3  _S2060 = mul_2(M_4, d1_0);
    float3  _S2061 = mul_2(M_4, d2_0);
    float3  _S2062 = mul_2(M_4, d3_0);
    float _S2063 = 2.0f * (F32_log((opacity_11 / 0.00392156885936856f)));
    for(;;)
    {
        float3  _S2064 = _S2059 * make_float3 ((F32_rsqrt(((F32_max((dot_1(_S2059, _S2059)), (9.99999991097578965e-38f)))))));
        FootprintRay_0 k_20;
        if(surfel_1)
        {
            float _S2065 = _S2064.z;
            float _S2066 = _S2058.z;
            (&k_20)->c_4 = make_float3 (_S2058.x * _S2065 - _S2066 * _S2064.x, _S2058.y * _S2065 - _S2066 * _S2064.y, 0.0f);
            (&k_20)->w_0 = make_float3 (_S2065, 0.0f, 0.0f);
            (&k_20)->f_0 = - _S2066 * _S2065;
        }
        else
        {
            (&k_20)->c_4 = cross_0(_S2058, _S2064);
            (&k_20)->w_0 = _S2064;
            (&k_20)->f_0 = - dot_1(_S2058, _S2064);
        }
        FootprintRay_0 _S2067 = k_20;
        float3  _S2068 = _S2060 * make_float3 ((F32_rsqrt(((F32_max((dot_1(_S2060, _S2060)), (9.99999991097578965e-38f)))))));
        FootprintRay_0 k_21;
        if(surfel_1)
        {
            float _S2069 = _S2068.z;
            float _S2070 = _S2058.z;
            (&k_21)->c_4 = make_float3 (_S2058.x * _S2069 - _S2070 * _S2068.x, _S2058.y * _S2069 - _S2070 * _S2068.y, 0.0f);
            (&k_21)->w_0 = make_float3 (_S2069, 0.0f, 0.0f);
            (&k_21)->f_0 = - _S2070 * _S2069;
        }
        else
        {
            (&k_21)->c_4 = cross_0(_S2058, _S2068);
            (&k_21)->w_0 = _S2068;
            (&k_21)->f_0 = - dot_1(_S2058, _S2068);
        }
        FootprintRay_0 _S2071 = k_21;
        float3  _S2072 = _S2061 * make_float3 ((F32_rsqrt(((F32_max((dot_1(_S2061, _S2061)), (9.99999991097578965e-38f)))))));
        FootprintRay_0 k_22;
        if(surfel_1)
        {
            float _S2073 = _S2072.z;
            float _S2074 = _S2058.z;
            (&k_22)->c_4 = make_float3 (_S2058.x * _S2073 - _S2074 * _S2072.x, _S2058.y * _S2073 - _S2074 * _S2072.y, 0.0f);
            (&k_22)->w_0 = make_float3 (_S2073, 0.0f, 0.0f);
            (&k_22)->f_0 = - _S2074 * _S2073;
        }
        else
        {
            (&k_22)->c_4 = cross_0(_S2058, _S2072);
            (&k_22)->w_0 = _S2072;
            (&k_22)->f_0 = - dot_1(_S2058, _S2072);
        }
        FootprintRay_0 _S2075 = k_22;
        float3  _S2076 = _S2062 * make_float3 ((F32_rsqrt(((F32_max((dot_1(_S2062, _S2062)), (9.99999991097578965e-38f)))))));
        FootprintRay_0 k_23;
        if(surfel_1)
        {
            float _S2077 = _S2076.z;
            float _S2078 = _S2058.z;
            (&k_23)->c_4 = make_float3 (_S2058.x * _S2077 - _S2078 * _S2076.x, _S2058.y * _S2077 - _S2078 * _S2076.y, 0.0f);
            (&k_23)->w_0 = make_float3 (_S2077, 0.0f, 0.0f);
            (&k_23)->f_0 = - _S2078 * _S2077;
        }
        else
        {
            (&k_23)->c_4 = cross_0(_S2058, _S2076);
            (&k_23)->w_0 = _S2076;
            (&k_23)->f_0 = - dot_1(_S2058, _S2076);
        }
        FootprintRay_0 _S2079 = k_23;
        float3  _S2080 = _S2067.c_4;
        float3  _S2081 = _S2067.w_0;
        float3  _S2082 = _S2071.c_4;
        float3  _S2083 = _S2071.w_0;
        float _S2084 = dot_1(_S2082, _S2082) - _S2063 * dot_1(_S2083, _S2083);
        float3  _S2085 = _S2075.c_4;
        float3  _S2086 = _S2075.w_0;
        float _S2087 = dot_1(_S2085, _S2085) - _S2063 * dot_1(_S2086, _S2086);
        float3  _S2088 = _S2079.c_4;
        float3  _S2089 = _S2079.w_0;
        float _S2090 = dot_1(_S2088, _S2088) - _S2063 * dot_1(_S2089, _S2089);
        if((dot_1(_S2080, _S2080) - _S2063 * dot_1(_S2081, _S2081)) <= 0.0f)
        {
            _S2056 = (_S2067.f_0) > 0.0f;
        }
        else
        {
            _S2056 = false;
        }
        int _S2091 = int(_S2056);
        if(_S2084 <= 0.0f)
        {
            _S2056 = (_S2071.f_0) > 0.0f;
        }
        else
        {
            _S2056 = false;
        }
        int _S2092 = _S2091 + int(_S2056);
        if(_S2087 <= 0.0f)
        {
            _S2056 = (_S2075.f_0) > 0.0f;
        }
        else
        {
            _S2056 = false;
        }
        int _S2093 = _S2092 + int(_S2056);
        if(_S2090 <= 0.0f)
        {
            _S2056 = (_S2079.f_0) > 0.0f;
        }
        else
        {
            _S2056 = false;
        }
        int inside_1 = _S2093 + int(_S2056);
        if(inside_1 != int(0))
        {
            if(inside_1 == int(4))
            {
                _S2057 = int(2);
            }
            else
            {
                _S2057 = int(1);
            }
            break;
        }
        for(;;)
        {
            float3  dc_0 = _S2071.c_4 - _S2067.c_4;
            float3  dw_0 = _S2071.w_0 - _S2067.w_0;
            float lin_0 = dot_1(_S2067.c_4, dc_0) - _S2063 * dot_1(_S2067.w_0, dw_0);
            float quad_0 = dot_1(dc_0, dc_0) - _S2063 * dot_1(dw_0, dw_0);
            if(lin_0 < 0.0f)
            {
                _S2056 = (- lin_0) < quad_0;
            }
            else
            {
                _S2056 = false;
            }
            if(!_S2056)
            {
                _S2056 = false;
                break;
            }
            float s_16 = - lin_0 / quad_0;
            float3  c_5 = _S2067.c_4 + make_float3 (s_16) * dc_0;
            float3  w_1 = _S2067.w_0 + make_float3 (s_16) * dw_0;
            if((dot_1(c_5, c_5) - _S2063 * dot_1(w_1, w_1)) <= 0.0f)
            {
                _S2056 = (_S2067.f_0 + s_16 * (_S2071.f_0 - _S2067.f_0)) > 0.0f;
            }
            else
            {
                _S2056 = false;
            }
            break;
        }
        if(_S2056)
        {
            _S2056 = true;
        }
        else
        {
            for(;;)
            {
                float3  dc_1 = _S2075.c_4 - _S2071.c_4;
                float3  dw_1 = _S2075.w_0 - _S2071.w_0;
                float lin_1 = dot_1(_S2071.c_4, dc_1) - _S2063 * dot_1(_S2071.w_0, dw_1);
                float quad_1 = dot_1(dc_1, dc_1) - _S2063 * dot_1(dw_1, dw_1);
                if(lin_1 < 0.0f)
                {
                    _S2056 = (- lin_1) < quad_1;
                }
                else
                {
                    _S2056 = false;
                }
                if(!_S2056)
                {
                    _S2056 = false;
                    break;
                }
                float s_17 = - lin_1 / quad_1;
                float3  c_6 = _S2071.c_4 + make_float3 (s_17) * dc_1;
                float3  w_2 = _S2071.w_0 + make_float3 (s_17) * dw_1;
                if((dot_1(c_6, c_6) - _S2063 * dot_1(w_2, w_2)) <= 0.0f)
                {
                    _S2056 = (_S2071.f_0 + s_17 * (_S2075.f_0 - _S2071.f_0)) > 0.0f;
                }
                else
                {
                    _S2056 = false;
                }
                break;
            }
        }
        if(_S2056)
        {
            _S2056 = true;
        }
        else
        {
            for(;;)
            {
                float3  dc_2 = _S2079.c_4 - _S2075.c_4;
                float3  dw_2 = _S2079.w_0 - _S2075.w_0;
                float lin_2 = dot_1(_S2075.c_4, dc_2) - _S2063 * dot_1(_S2075.w_0, dw_2);
                float quad_2 = dot_1(dc_2, dc_2) - _S2063 * dot_1(dw_2, dw_2);
                if(lin_2 < 0.0f)
                {
                    _S2056 = (- lin_2) < quad_2;
                }
                else
                {
                    _S2056 = false;
                }
                if(!_S2056)
                {
                    _S2056 = false;
                    break;
                }
                float s_18 = - lin_2 / quad_2;
                float3  c_7 = _S2075.c_4 + make_float3 (s_18) * dc_2;
                float3  w_3 = _S2075.w_0 + make_float3 (s_18) * dw_2;
                if((dot_1(c_7, c_7) - _S2063 * dot_1(w_3, w_3)) <= 0.0f)
                {
                    _S2056 = (_S2075.f_0 + s_18 * (_S2079.f_0 - _S2075.f_0)) > 0.0f;
                }
                else
                {
                    _S2056 = false;
                }
                break;
            }
        }
        if(_S2056)
        {
            _S2056 = true;
        }
        else
        {
            for(;;)
            {
                float3  dc_3 = _S2067.c_4 - _S2079.c_4;
                float3  dw_3 = _S2067.w_0 - _S2079.w_0;
                float lin_3 = dot_1(_S2079.c_4, dc_3) - _S2063 * dot_1(_S2079.w_0, dw_3);
                float quad_3 = dot_1(dc_3, dc_3) - _S2063 * dot_1(dw_3, dw_3);
                if(lin_3 < 0.0f)
                {
                    _S2056 = (- lin_3) < quad_3;
                }
                else
                {
                    _S2056 = false;
                }
                if(!_S2056)
                {
                    _S2056 = false;
                    break;
                }
                float s_19 = - lin_3 / quad_3;
                float3  c_8 = _S2079.c_4 + make_float3 (s_19) * dc_3;
                float3  w_4 = _S2079.w_0 + make_float3 (s_19) * dw_3;
                if((dot_1(c_8, c_8) - _S2063 * dot_1(w_4, w_4)) <= 0.0f)
                {
                    _S2056 = (_S2079.f_0 + s_19 * (_S2067.f_0 - _S2079.f_0)) > 0.0f;
                }
                else
                {
                    _S2056 = false;
                }
                break;
            }
        }
        if(_S2056)
        {
            _S2057 = int(1);
            break;
        }
        if((dot_1(cross_0(_S2059, _S2060), _S2058)) <= 0.0f)
        {
            _S2056 = (dot_1(cross_0(_S2060, _S2061), _S2058)) <= 0.0f;
        }
        else
        {
            _S2056 = false;
        }
        if(_S2056)
        {
            _S2056 = (dot_1(cross_0(_S2061, _S2062), _S2058)) <= 0.0f;
        }
        else
        {
            _S2056 = false;
        }
        if(_S2056)
        {
            _S2056 = (dot_1(cross_0(_S2062, _S2059), _S2058)) <= 0.0f;
        }
        else
        {
            _S2056 = false;
        }
        _S2057 = int(_S2056);
        break;
    }
    return _S2057;
}

inline __device__ bool aabb_reaches_micro_tile(float4  aabb_0, float bx0_0, float by0_0, float size_0)
{
    bool _S2094;
    if((aabb_0.x) <= (bx0_0 + size_0 - 0.5f))
    {
        _S2094 = (aabb_0.z) >= (bx0_0 + 0.5f);
    }
    else
    {
        _S2094 = false;
    }
    if(_S2094)
    {
        _S2094 = (aabb_0.y) <= (by0_0 + size_0 - 0.5f);
    }
    else
    {
        _S2094 = false;
    }
    if(_S2094)
    {
        _S2094 = (aabb_0.w) >= (by0_0 + 0.5f);
    }
    else
    {
        _S2094 = false;
    }
    return _S2094;
}

inline __device__ float2  abs_0(float2  x_38)
{
    float2  result_15;
    int i_11 = int(0);
    for(;;)
    {
        if(i_11 < int(2))
        {
        }
        else
        {
            break;
        }
        *_slang_vector_get_element_ptr(&result_15, i_11) = (F32_abs((_slang_vector_get_element(x_38, i_11))));
        i_11 = i_11 + int(1);
    }
    return result_15;
}

inline __device__ bool slab_misses_box(float3  slab_0, float2  centre_1, float2  half_extent_0)
{
    float2  _S2095 = float2 {slab_0.x, slab_0.y};
    return (F32_abs((dot_0(_S2095, centre_1) - slab_0.z))) > (1.0f + dot_0(abs_0(_S2095), half_extent_0));
}

inline __device__ float view_radius_3dgs(float3  mean_12, float3  log_scale_1, float logit_opacity_0, float3  campos_0)
{
    float radius_1 = (F32_exp(((F32_max((log_scale_1.x), ((F32_max((log_scale_1.y), (log_scale_1.z))))))))) * (F32_sqrt((2.0f * (F32_log(((F32_max((255.0f / (1.0f + (F32_exp((- logit_opacity_0))))), (1.0f)))))))));
    float dist_0 = length_1(mean_12 - campos_0);
    return radius_1 / ((F32_max((dist_0), (radius_1))) + (F32_sqrt(((F32_max((dist_0 * dist_0 - radius_1 * radius_1), (0.0f)))))));
}

