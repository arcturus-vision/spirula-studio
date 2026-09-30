#pragma once

#include "generated/slang.cuh"

struct DiffPair_float_0
{
    float primal_0;
    float differential_0;
};

inline __device__ void _d_max_0(DiffPair_float_0 * dpx_0, DiffPair_float_0 * dpy_0, float dOut_0)
{
    DiffPair_float_0 _S1 = *dpx_0;
    float _S2;
    if(((*dpx_0).primal_0) > ((*dpy_0).primal_0))
    {
        _S2 = dOut_0;
    }
    else
    {
        if(((*dpx_0).primal_0) < ((*dpy_0).primal_0))
        {
            _S2 = 0.0f;
        }
        else
        {
            _S2 = 0.5f * dOut_0;
        }
    }
    dpx_0->primal_0 = _S1.primal_0;
    dpx_0->differential_0 = _S2;
    DiffPair_float_0 _S3 = *dpy_0;
    if(((*dpy_0).primal_0) > (_S1.primal_0))
    {
        _S2 = dOut_0;
    }
    else
    {
        if(((*dpy_0).primal_0) < ((*dpx_0).primal_0))
        {
            _S2 = 0.0f;
        }
        else
        {
            _S2 = 0.5f * dOut_0;
        }
    }
    dpy_0->primal_0 = _S3.primal_0;
    dpy_0->differential_0 = _S2;
    return;
}

inline __device__ float rendered_depth_to_expected_depth(float depth_0, float transmittance_0)
{
    return depth_0 / (F32_max((1.0f - transmittance_0), (1.00000001335143196e-10f)));
}

inline __device__ void s_bwd_prop_rendered_depth_to_expected_depth_0(DiffPair_float_0 * dpdepth_0, DiffPair_float_0 * dptransmittance_0, float _s_dOut_0)
{
    float _S4 = 1.0f - (*dptransmittance_0).primal_0;
    float _S5 = (F32_max((_S4), (1.00000001335143196e-10f)));
    float _S6 = _s_dOut_0 / (_S5 * _S5);
    float _S7 = (*dpdepth_0).primal_0 * - _S6;
    float _S8 = _S5 * _S6;
    DiffPair_float_0 _S9;
    (&_S9)->primal_0 = _S4;
    (&_S9)->differential_0 = 0.0f;
    DiffPair_float_0 _S10;
    (&_S10)->primal_0 = 1.00000001335143196e-10f;
    (&_S10)->differential_0 = 0.0f;
    _d_max_0(&_S9, &_S10, _S7);
    float _S11 = - _S9.differential_0;
    dptransmittance_0->primal_0 = (*dptransmittance_0).primal_0;
    dptransmittance_0->differential_0 = _S11;
    dpdepth_0->primal_0 = (*dpdepth_0).primal_0;
    dpdepth_0->differential_0 = _S8;
    return;
}

inline __device__ void s_bwd_rendered_depth_to_expected_depth_0(DiffPair_float_0 * _S12, DiffPair_float_0 * _S13, float _S14)
{
    s_bwd_prop_rendered_depth_to_expected_depth_0(_S12, _S13, _S14);
    return;
}

inline __device__ void rendered_depth_to_expected_depth_bwd(float depth_1, float transmittance_1, float v_out_depth_0, float * v_depth_0, float * v_transmittance_0)
{
    DiffPair_float_0 p_depth_0;
    (&p_depth_0)->primal_0 = depth_1;
    (&p_depth_0)->differential_0 = 0.0f;
    DiffPair_float_0 p_transmittance_0;
    (&p_transmittance_0)->primal_0 = transmittance_1;
    (&p_transmittance_0)->differential_0 = 0.0f;
    s_bwd_rendered_depth_to_expected_depth_0(&p_depth_0, &p_transmittance_0, v_out_depth_0);
    *v_depth_0 = p_depth_0.differential_0;
    *v_transmittance_0 = p_transmittance_0.differential_0;
    return;
}

struct DiffPair_vectorx3Cfloatx2C3x3E_0
{
    float3  primal_0;
    float3  differential_0;
};

inline __device__ void _d_dot_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * dpx_1, DiffPair_vectorx3Cfloatx2C3x3E_0 * dpy_1, float dOut_1)
{
    float3  x_d_result_0;
    *&((&x_d_result_0)->x) = (*dpy_1).primal_0.x * dOut_1;
    float3  y_d_result_0;
    *&((&y_d_result_0)->x) = (*dpx_1).primal_0.x * dOut_1;
    *&((&x_d_result_0)->y) = (*dpy_1).primal_0.y * dOut_1;
    *&((&y_d_result_0)->y) = (*dpx_1).primal_0.y * dOut_1;
    *&((&x_d_result_0)->z) = (*dpy_1).primal_0.z * dOut_1;
    *&((&y_d_result_0)->z) = (*dpx_1).primal_0.z * dOut_1;
    dpx_1->primal_0 = (*dpx_1).primal_0;
    dpx_1->differential_0 = x_d_result_0;
    dpy_1->primal_0 = (*dpy_1).primal_0;
    dpy_1->differential_0 = y_d_result_0;
    return;
}

struct DiffPair_vectorx3Cfloatx2C2x3E_0
{
    float2  primal_0;
    float2  differential_0;
};

inline __device__ DiffPair_float_0 _d_dot_1(DiffPair_vectorx3Cfloatx2C2x3E_0 * dpx_2, DiffPair_vectorx3Cfloatx2C2x3E_0 * dpy_2)
{
    DiffPair_float_0 _S15 = { *&((&dpx_2->primal_0)->x) * *&((&dpy_2->primal_0)->x) + *&((&dpx_2->primal_0)->y) * *&((&dpy_2->primal_0)->y), *&((&dpx_2->primal_0)->x) * *&((&dpy_2->differential_0)->x) + *&((&dpy_2->primal_0)->x) * *&((&dpx_2->differential_0)->x) + *&((&dpx_2->primal_0)->y) * *&((&dpy_2->differential_0)->y) + *&((&dpy_2->primal_0)->y) * *&((&dpx_2->differential_0)->y) };
    return _S15;
}

inline __device__ float dot_0(float3  x_0, float3  y_0)
{
    int i_0 = int(0);
    float result_0 = 0.0f;
    for(;;)
    {
        if(i_0 < int(3))
        {
        }
        else
        {
            break;
        }
        float result_1 = result_0 + _slang_vector_get_element(x_0, i_0) * _slang_vector_get_element(y_0, i_0);
        i_0 = i_0 + int(1);
        result_0 = result_1;
    }
    return result_0;
}

inline __device__ float dot_1(float2  x_1, float2  y_1)
{
    int i_1 = int(0);
    float result_2 = 0.0f;
    for(;;)
    {
        if(i_1 < int(2))
        {
        }
        else
        {
            break;
        }
        float result_3 = result_2 + _slang_vector_get_element(x_1, i_1) * _slang_vector_get_element(y_1, i_1);
        i_1 = i_1 + int(1);
        result_2 = result_3;
    }
    return result_2;
}

inline __device__ void blend_background_bwd_impl_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * dp_rgb_0, DiffPair_float_0 * dp_transmittance_0, DiffPair_vectorx3Cfloatx2C3x3E_0 * dp_background_0, float3  v_out_0)
{
    DiffPair_float_0 _S16 = *dp_transmittance_0;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S17 = *dp_background_0;
    dp_rgb_0->primal_0 = (*dp_rgb_0).primal_0;
    dp_rgb_0->differential_0 = v_out_0;
    float _S18 = dot_0(_S17.primal_0, v_out_0);
    dp_transmittance_0->primal_0 = _S16.primal_0;
    dp_transmittance_0->differential_0 = _S18;
    float3  _S19 = make_float3 (_S16.primal_0) * v_out_0;
    dp_background_0->primal_0 = _S17.primal_0;
    dp_background_0->differential_0 = _S19;
    return;
}

inline __device__ float3  blend_background(float3  rgb_0, float transmittance_2, float3  background_0)
{
    return rgb_0 + make_float3 (transmittance_2) * background_0;
}

inline __device__ float3  min_0(float3  x_2, float3  y_2)
{
    float3  result_4;
    int i_2 = int(0);
    for(;;)
    {
        if(i_2 < int(3))
        {
        }
        else
        {
            break;
        }
        *_slang_vector_get_element_ptr(&result_4, i_2) = (F32_min((_slang_vector_get_element(x_2, i_2)), (_slang_vector_get_element(y_2, i_2))));
        i_2 = i_2 + int(1);
    }
    return result_4;
}

inline __device__ float3  max_0(float3  x_3, float3  y_3)
{
    float3  result_5;
    int i_3 = int(0);
    for(;;)
    {
        if(i_3 < int(3))
        {
        }
        else
        {
            break;
        }
        *_slang_vector_get_element_ptr(&result_5, i_3) = (F32_max((_slang_vector_get_element(x_3, i_3)), (_slang_vector_get_element(y_3, i_3))));
        i_3 = i_3 + int(1);
    }
    return result_5;
}

inline __device__ float3  overexposure_grad(float3  c_0, float scale_0)
{
    float3  _S20 = make_float3 (0.0f);
    return make_float3 (scale_0) * (min_0(c_0, _S20) + max_0(c_0 - make_float3 (1.0f), _S20));
}

inline __device__ void blend_background_bwd(float3  rgb_1, float transmittance_3, float3  background_1, float3  v_out_rgb_0, float overexposure_scale_0, float3  * v_rgb_0, float * v_transmittance_1, float3  * v_background_0)
{
    float3  _S21;
    if(overexposure_scale_0 != 0.0f)
    {
        _S21 = v_out_rgb_0 + overexposure_grad(rgb_1 + make_float3 (transmittance_3) * background_1, overexposure_scale_0);
    }
    else
    {
        _S21 = v_out_rgb_0;
    }
    float3  _S22 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 p_rgb_0;
    (&p_rgb_0)->primal_0 = rgb_1;
    (&p_rgb_0)->differential_0 = _S22;
    DiffPair_float_0 p_transmittance_1;
    (&p_transmittance_1)->primal_0 = transmittance_3;
    (&p_transmittance_1)->differential_0 = 0.0f;
    DiffPair_vectorx3Cfloatx2C3x3E_0 p_background_0;
    (&p_background_0)->primal_0 = background_1;
    (&p_background_0)->differential_0 = _S22;
    blend_background_bwd_impl_0(&p_rgb_0, &p_transmittance_1, &p_background_0, _S21);
    *v_rgb_0 = p_rgb_0.differential_0;
    *v_transmittance_1 = p_transmittance_1.differential_0;
    *v_background_0 = p_background_0.differential_0;
    return;
}

inline __device__ void _d_pow_0(DiffPair_float_0 * dpx_3, DiffPair_float_0 * dpy_3, float dOut_2)
{
    if(((*dpx_3).primal_0) < 9.99999997475242708e-07f)
    {
        dpx_3->primal_0 = (*dpx_3).primal_0;
        dpx_3->differential_0 = 0.0f;
        dpy_3->primal_0 = (*dpy_3).primal_0;
        dpy_3->differential_0 = 0.0f;
    }
    else
    {
        float val_0 = (F32_pow(((*dpx_3).primal_0), ((*dpy_3).primal_0)));
        DiffPair_float_0 _S23 = *dpx_3;
        float _S24 = val_0 * (*dpy_3).primal_0 / (*dpx_3).primal_0 * dOut_2;
        dpx_3->primal_0 = (*dpx_3).primal_0;
        dpx_3->differential_0 = _S24;
        float _S25 = val_0 * (F32_log((_S23.primal_0))) * dOut_2;
        dpy_3->primal_0 = (*dpy_3).primal_0;
        dpy_3->differential_0 = _S25;
    }
    return;
}

inline __device__ DiffPair_float_0 _d_pow_1(DiffPair_float_0 * dpx_4, DiffPair_float_0 * dpy_4)
{
    float _S26 = dpx_4->primal_0;
    if((dpx_4->primal_0) < 9.99999997475242708e-07f)
    {
        DiffPair_float_0 _S27 = { 0.0f, 0.0f };
        return _S27;
    }
    float val_1 = (F32_pow((_S26), (dpy_4->primal_0)));
    DiffPair_float_0 _S28 = { val_1, val_1 * (F32_log((_S26))) * dpy_4->differential_0 + val_1 * dpy_4->primal_0 / _S26 * dpx_4->differential_0 };
    return _S28;
}

inline __device__ float linear_rgb_to_srgb(float x_4)
{
    float _S29;
    if(x_4 < 0.00313080009073019f)
    {
        _S29 = x_4 * 12.92000007629394531f;
    }
    else
    {
        _S29 = 1.0549999475479126f * (F32_pow((x_4), (0.4166666567325592f))) - 0.05499999970197678f;
    }
    return _S29;
}

inline __device__ float linear_rgb_to_srgb_grad(float x_5)
{
    float _S30;
    if(x_5 < 0.00313080009073019f)
    {
        _S30 = 12.92000007629394531f;
    }
    else
    {
        DiffPair_float_0 _S31;
        (&_S31)->primal_0 = x_5;
        (&_S31)->differential_0 = 1.0f;
        DiffPair_float_0 _S32;
        (&_S32)->primal_0 = 0.4166666567325592f;
        (&_S32)->differential_0 = 0.0f;
        DiffPair_float_0 _S33 = _d_pow_1(&_S31, &_S32);
        _S30 = _S33.differential_0 * 1.0549999475479126f;
    }
    return _S30;
}

inline __device__ float srgb_to_linear_rgb(float x_6)
{
    float _S34;
    if(x_6 < 0.04044999927282333f)
    {
        _S34 = x_6 * 0.07739938050508499f;
    }
    else
    {
        _S34 = (F32_pow((0.94786733388900757f * (x_6 + 0.05499999970197678f)), (2.40000009536743164f)));
    }
    return _S34;
}

inline __device__ float srgb_to_linear_rgb_grad(float x_7)
{
    float _S35;
    if(x_7 < 0.04044999927282333f)
    {
        _S35 = 0.07739938050508499f;
    }
    else
    {
        DiffPair_float_0 _S36;
        (&_S36)->primal_0 = 0.94786733388900757f * (x_7 + 0.05499999970197678f);
        (&_S36)->differential_0 = 0.94786733388900757f;
        DiffPair_float_0 _S37;
        (&_S37)->primal_0 = 2.40000009536743164f;
        (&_S37)->differential_0 = 0.0f;
        DiffPair_float_0 _S38 = _d_pow_1(&_S36, &_S37);
        _S35 = _S38.differential_0;
    }
    return _S35;
}

inline __device__ float splat_dc_encode(float dc_0)
{
    return 2.0f * (F32_log(((F32_max((0.564189612865448f * dc_0 + 1.0f), (9.999999960041972e-13f))))));
}

inline __device__ float splat_dc_decode(float x_8)
{
    return ((F32_exp((0.5f * x_8))) - 1.0f) * 1.77245378494262695f;
}

struct DiffPair_matrixx3Cfloatx2C3x2C3x3E_0
{
    Matrix<float, 3, 3>  primal_0;
    Matrix<float, 3, 3>  differential_0;
};

inline __device__ void _d_mul_0(DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * left_0, DiffPair_vectorx3Cfloatx2C3x3E_0 * right_0, float3  dOut_3)
{
    float _S39 = (*left_0).primal_0.rows[int(0)].x * dOut_3.x;
    Matrix<float, 3, 3>  left_d_result_0;
    *&(((&left_d_result_0)->rows + (int(0)))->x) = (*right_0).primal_0.x * dOut_3.x;
    float sum_0 = _S39 + (*left_0).primal_0.rows[int(1)].x * dOut_3.y;
    *&(((&left_d_result_0)->rows + (int(1)))->x) = (*right_0).primal_0.x * dOut_3.y;
    float sum_1 = sum_0 + (*left_0).primal_0.rows[int(2)].x * dOut_3.z;
    *&(((&left_d_result_0)->rows + (int(2)))->x) = (*right_0).primal_0.x * dOut_3.z;
    float3  right_d_result_0;
    *&((&right_d_result_0)->x) = sum_1;
    float _S40 = (*left_0).primal_0.rows[int(0)].y * dOut_3.x;
    *&(((&left_d_result_0)->rows + (int(0)))->y) = (*right_0).primal_0.y * dOut_3.x;
    float sum_2 = _S40 + (*left_0).primal_0.rows[int(1)].y * dOut_3.y;
    *&(((&left_d_result_0)->rows + (int(1)))->y) = (*right_0).primal_0.y * dOut_3.y;
    float sum_3 = sum_2 + (*left_0).primal_0.rows[int(2)].y * dOut_3.z;
    *&(((&left_d_result_0)->rows + (int(2)))->y) = (*right_0).primal_0.y * dOut_3.z;
    *&((&right_d_result_0)->y) = sum_3;
    float _S41 = (*left_0).primal_0.rows[int(0)].z * dOut_3.x;
    *&(((&left_d_result_0)->rows + (int(0)))->z) = (*right_0).primal_0.z * dOut_3.x;
    float sum_4 = _S41 + (*left_0).primal_0.rows[int(1)].z * dOut_3.y;
    *&(((&left_d_result_0)->rows + (int(1)))->z) = (*right_0).primal_0.z * dOut_3.y;
    float sum_5 = sum_4 + (*left_0).primal_0.rows[int(2)].z * dOut_3.z;
    *&(((&left_d_result_0)->rows + (int(2)))->z) = (*right_0).primal_0.z * dOut_3.z;
    *&((&right_d_result_0)->z) = sum_5;
    left_0->primal_0 = (*left_0).primal_0;
    left_0->differential_0 = left_d_result_0;
    right_0->primal_0 = (*right_0).primal_0;
    right_0->differential_0 = right_d_result_0;
    return;
}

inline __device__ float3  mul_0(Matrix<float, 3, 3>  left_1, float3  right_1)
{
    float3  result_6;
    int i_4 = int(0);
    for(;;)
    {
        if(i_4 < int(3))
        {
        }
        else
        {
            break;
        }
        int j_0 = int(0);
        float sum_6 = 0.0f;
        for(;;)
        {
            if(j_0 < int(3))
            {
            }
            else
            {
                break;
            }
            float sum_7 = sum_6 + _slang_vector_get_element(left_1.rows[i_4], j_0) * _slang_vector_get_element(right_1, j_0);
            j_0 = j_0 + int(1);
            sum_6 = sum_7;
        }
        *_slang_vector_get_element_ptr(&result_6, i_4) = sum_6;
        i_4 = i_4 + int(1);
    }
    return result_6;
}

inline __device__ void xfer_pass_grad_0(DiffPair_float_0 * dp_0, float v_out_1)
{
    dp_0->primal_0 = (*dp_0).primal_0;
    dp_0->differential_0 = v_out_1;
    return;
}

inline __device__ float xfer_max0_0(float x_9)
{
    return (F32_max((x_9), (0.0f)));
}

inline __device__ float xfer_filmic_0(float x_10)
{
    float t_0 = xfer_max0_0(x_10 - 0.00400000018998981f);
    float _S42 = 6.19999980926513672f * t_0;
    return t_0 * (_S42 + 0.5f) / (t_0 * (_S42 + 1.70000004768371582f) + 0.05999999865889549f);
}

inline __device__ float xfer_aces_0(float x_11)
{
    return x_11 * (2.50999999046325684f * x_11 + 0.02999999932944775f) / (x_11 * (2.43000006675720215f * x_11 + 0.5899999737739563f) + 0.14000000059604645f);
}

inline __device__ float clamp_0(float x_12, float minBound_0, float maxBound_0)
{
    return (F32_min(((F32_max((x_12), (minBound_0)))), (maxBound_0)));
}

inline __device__ float xfer_clamp01_0(float x_13)
{
    return clamp_0(x_13, 0.0f, 1.0f);
}

inline __device__ float xfer_hable_0(float x_14)
{
    float _S43 = 0.15000000596046448f * x_14;
    return (x_14 * (_S43 + 0.05000000074505806f) + 0.00400000018998981f) / (x_14 * (_S43 + 0.5f) + 0.06000000238418579f) - 0.06666666269302368f;
}

inline __device__ float xfer_uncharted2_0(float x_15)
{
    return xfer_hable_0(xfer_max0_0(x_15)) / xfer_hable_0(11.19999980926513672f);
}

inline __device__ float tone_encode_0(float x_16, int transfer_0)
{
    if(transfer_0 == int(3))
    {
        return xfer_filmic_0(x_16);
    }
    float _S44;
    if(transfer_0 == int(2))
    {
        float _S45 = xfer_clamp01_0(xfer_aces_0(xfer_max0_0(x_16)));
        if(_S45 < 0.00313080009073019f)
        {
            _S44 = _S45 * 12.92000007629394531f;
        }
        else
        {
            _S44 = 1.0549999475479126f * (F32_pow((_S45), (0.4166666567325592f))) - 0.05499999970197678f;
        }
        return _S44;
    }
    if(transfer_0 == int(4))
    {
        float _S46 = xfer_clamp01_0(xfer_uncharted2_0(x_16));
        if(_S46 < 0.00313080009073019f)
        {
            _S44 = _S46 * 12.92000007629394531f;
        }
        else
        {
            _S44 = 1.0549999475479126f * (F32_pow((_S46), (0.4166666567325592f))) - 0.05499999970197678f;
        }
        return _S44;
    }
    if(transfer_0 == int(1))
    {
        float _S47 = xfer_clamp01_0(x_16);
        if(_S47 < 0.00313080009073019f)
        {
            _S44 = _S47 * 12.92000007629394531f;
        }
        else
        {
            _S44 = 1.0549999475479126f * (F32_pow((_S47), (0.4166666567325592f))) - 0.05499999970197678f;
        }
        return _S44;
    }
    float _S48 = xfer_max0_0(x_16);
    if(_S48 < 0.00313080009073019f)
    {
        _S44 = _S48 * 12.92000007629394531f;
    }
    else
    {
        _S44 = 1.0549999475479126f * (F32_pow((_S48), (0.4166666567325592f))) - 0.05499999970197678f;
    }
    return _S44;
}

inline __device__ float3  working_to_display(float3  rgb_2, Matrix<float, 3, 3>  color_matrix_0, int transfer_1, bool is_linear_0)
{
    float3  _S49;
    if(!is_linear_0)
    {
        float _S50 = rgb_2.x;
        float _S51;
        if(_S50 < 0.04044999927282333f)
        {
            _S51 = _S50 * 0.07739938050508499f;
        }
        else
        {
            _S51 = (F32_pow((0.94786733388900757f * (_S50 + 0.05499999970197678f)), (2.40000009536743164f)));
        }
        float _S52 = rgb_2.y;
        float _S53;
        if(_S52 < 0.04044999927282333f)
        {
            _S53 = _S52 * 0.07739938050508499f;
        }
        else
        {
            _S53 = (F32_pow((0.94786733388900757f * (_S52 + 0.05499999970197678f)), (2.40000009536743164f)));
        }
        float _S54 = rgb_2.z;
        float _S55;
        if(_S54 < 0.04044999927282333f)
        {
            _S55 = _S54 * 0.07739938050508499f;
        }
        else
        {
            _S55 = (F32_pow((0.94786733388900757f * (_S54 + 0.05499999970197678f)), (2.40000009536743164f)));
        }
        _S49 = make_float3 (_S51, _S53, _S55);
    }
    else
    {
        _S49 = rgb_2;
    }
    float3  _S56 = mul_0(color_matrix_0, _S49);
    return make_float3 (tone_encode_0(_S56.x, transfer_1), tone_encode_0(_S56.y, transfer_1), tone_encode_0(_S56.z, transfer_1));
}

inline __device__ float s_primal_ctx_pow_0(float _S57, float _S58)
{
    return (F32_pow((_S57), (_S58)));
}

inline __device__ float3  s_primal_ctx_mul_0(Matrix<float, 3, 3>  _S59, float3  _S60)
{
    return mul_0(_S59, _S60);
}

inline __device__ float s_primal_ctx_xfer_max0_0(float _S61)
{
    return xfer_max0_0(_S61);
}

inline __device__ float s_primal_ctx_xfer_aces_0(float dpx_5)
{
    return dpx_5 * (2.50999999046325684f * dpx_5 + 0.02999999932944775f) / (dpx_5 * (2.43000006675720215f * dpx_5 + 0.5899999737739563f) + 0.14000000059604645f);
}

inline __device__ float s_primal_ctx_xfer_clamp01_0(float _S62)
{
    return xfer_clamp01_0(_S62);
}

inline __device__ float s_primal_ctx_xfer_hable_0(float dpx_6)
{
    float _S63 = 0.15000000596046448f * dpx_6;
    return (dpx_6 * (_S63 + 0.05000000074505806f) + 0.00400000018998981f) / (dpx_6 * (_S63 + 0.5f) + 0.06000000238418579f) - 0.06666666269302368f;
}

inline __device__ float s_primal_ctx_xfer_uncharted2_0(float dpx_7)
{
    return s_primal_ctx_xfer_hable_0(s_primal_ctx_xfer_max0_0(dpx_7)) / s_primal_ctx_xfer_hable_0(11.19999980926513672f);
}

inline __device__ void s_bwd_prop_pow_0(DiffPair_float_0 * _S64, DiffPair_float_0 * _S65, float _S66)
{
    _d_pow_0(_S64, _S65, _S66);
    return;
}

inline __device__ void s_bwd_prop_xfer_max0_0(DiffPair_float_0 * _S67, float _S68)
{
    xfer_pass_grad_0(_S67, _S68);
    return;
}

inline __device__ void s_bwd_prop_xfer_clamp01_0(DiffPair_float_0 * _S69, float _S70)
{
    xfer_pass_grad_0(_S69, _S70);
    return;
}

inline __device__ void s_bwd_prop_xfer_hable_0(DiffPair_float_0 * dpx_8, float _s_dOut_1)
{
    float _S71 = 0.15000000596046448f * (*dpx_8).primal_0;
    float _S72 = _S71 + 0.05000000074505806f;
    float _S73 = _S71 + 0.5f;
    float _S74 = (*dpx_8).primal_0 * _S73 + 0.06000000238418579f;
    float _S75 = _s_dOut_1 / (_S74 * _S74);
    float _S76 = ((*dpx_8).primal_0 * _S72 + 0.00400000018998981f) * - _S75;
    float _S77 = _S74 * _S75;
    float _S78 = _S73 * _S76 + _S72 * _S77 + 0.15000000596046448f * ((*dpx_8).primal_0 * _S76 + (*dpx_8).primal_0 * _S77);
    dpx_8->primal_0 = (*dpx_8).primal_0;
    dpx_8->differential_0 = _S78;
    return;
}

inline __device__ void s_bwd_prop_xfer_uncharted2_0(DiffPair_float_0 * dpx_9, float _s_dOut_2)
{
    float _S79 = s_primal_ctx_xfer_hable_0(11.19999980926513672f);
    float _S80 = _S79 * (_s_dOut_2 / (_S79 * _S79));
    DiffPair_float_0 _S81;
    (&_S81)->primal_0 = s_primal_ctx_xfer_max0_0((*dpx_9).primal_0);
    (&_S81)->differential_0 = 0.0f;
    s_bwd_prop_xfer_hable_0(&_S81, _S80);
    DiffPair_float_0 _S82;
    (&_S82)->primal_0 = (*dpx_9).primal_0;
    (&_S82)->differential_0 = 0.0f;
    s_bwd_prop_xfer_max0_0(&_S82, _S81.differential_0);
    dpx_9->primal_0 = (*dpx_9).primal_0;
    dpx_9->differential_0 = _S82.differential_0;
    return;
}

inline __device__ void s_bwd_prop_xfer_aces_0(DiffPair_float_0 * dpx_10, float _s_dOut_3)
{
    float _S83 = 2.50999999046325684f * (*dpx_10).primal_0 + 0.02999999932944775f;
    float _S84 = 2.43000006675720215f * (*dpx_10).primal_0 + 0.5899999737739563f;
    float _S85 = (*dpx_10).primal_0 * _S84 + 0.14000000059604645f;
    float _S86 = _s_dOut_3 / (_S85 * _S85);
    float _S87 = (*dpx_10).primal_0 * _S83 * - _S86;
    float _S88 = _S85 * _S86;
    float _S89 = _S84 * _S87 + 2.43000006675720215f * ((*dpx_10).primal_0 * _S87) + _S83 * _S88 + 2.50999999046325684f * ((*dpx_10).primal_0 * _S88);
    dpx_10->primal_0 = (*dpx_10).primal_0;
    dpx_10->differential_0 = _S89;
    return;
}

inline __device__ void s_bwd_prop_xfer_filmic_0(DiffPair_float_0 * dpx_11, float _s_dOut_4)
{
    float _S90 = (*dpx_11).primal_0 - 0.00400000018998981f;
    float _S91 = s_primal_ctx_xfer_max0_0(_S90);
    float _S92 = 6.19999980926513672f * _S91;
    float _S93 = _S92 + 0.5f;
    float _S94 = _S92 + 1.70000004768371582f;
    float _S95 = _S91 * _S94 + 0.05999999865889549f;
    float _S96 = _s_dOut_4 / (_S95 * _S95);
    float _S97 = _S91 * _S93 * - _S96;
    float _S98 = _S95 * _S96;
    float _S99 = _S94 * _S97 + _S93 * _S98 + 6.19999980926513672f * (_S91 * _S97 + _S91 * _S98);
    DiffPair_float_0 _S100;
    (&_S100)->primal_0 = _S90;
    (&_S100)->differential_0 = 0.0f;
    s_bwd_prop_xfer_max0_0(&_S100, _S99);
    dpx_11->primal_0 = (*dpx_11).primal_0;
    dpx_11->differential_0 = _S100.differential_0;
    return;
}

inline __device__ void s_bwd_prop_tone_encode_0(DiffPair_float_0 * dpx_12, int transfer_2, float _s_dOut_5)
{
    DiffPair_float_0 _S101 = *dpx_12;
    bool _S102 = transfer_2 == int(3);
    bool _S103 = !_S102;
    bool _runFlag_0;
    bool _runFlag_1;
    bool _runFlag_2;
    bool _S104;
    bool _S105;
    bool _S106;
    float _S107;
    float _S108;
    float _S109;
    float _S110;
    float _S111;
    float _S112;
    float _S113;
    if(_S103)
    {
        bool _S114 = transfer_2 == int(2);
        if(_S114)
        {
            float _S115 = s_primal_ctx_xfer_max0_0(_S101.primal_0);
            float _S116 = s_primal_ctx_xfer_aces_0(_S115);
            float _S117 = s_primal_ctx_xfer_clamp01_0(_S116);
            _runFlag_0 = false;
            _S107 = _S117;
            _S108 = _S116;
            _S109 = _S115;
        }
        else
        {
            _runFlag_0 = _S103;
            _S107 = 0.0f;
            _S108 = 0.0f;
            _S109 = 0.0f;
        }
        if(_runFlag_0)
        {
            bool _S118 = transfer_2 == int(4);
            if(_S118)
            {
                float _S119 = s_primal_ctx_xfer_uncharted2_0(_S101.primal_0);
                float _S120 = s_primal_ctx_xfer_clamp01_0(_S119);
                _runFlag_1 = false;
                _S110 = _S120;
                _S111 = _S119;
            }
            else
            {
                _runFlag_1 = _runFlag_0;
                _S110 = 0.0f;
                _S111 = 0.0f;
            }
            if(_runFlag_1)
            {
                bool _S121 = transfer_2 == int(1);
                if(_S121)
                {
                    float _S122 = s_primal_ctx_xfer_clamp01_0(_S101.primal_0);
                    _runFlag_2 = false;
                    _S112 = _S122;
                }
                else
                {
                    _runFlag_2 = _runFlag_1;
                    _S112 = 0.0f;
                }
                if(_runFlag_2)
                {
                    _S113 = s_primal_ctx_xfer_max0_0(_S101.primal_0);
                }
                else
                {
                    _S113 = 0.0f;
                }
                float _S123 = _S112;
                _S112 = _S113;
                _S104 = _S121;
                _S113 = _S123;
            }
            else
            {
                _runFlag_2 = false;
                _S112 = 0.0f;
                _S104 = false;
                _S113 = 0.0f;
            }
            float _S124 = _S110;
            float _S125 = _S111;
            _S110 = _S112;
            _S111 = _S113;
            _S105 = _S118;
            _S112 = _S124;
            _S113 = _S125;
        }
        else
        {
            _runFlag_1 = false;
            _runFlag_2 = false;
            _S110 = 0.0f;
            _S104 = false;
            _S111 = 0.0f;
            _S105 = false;
            _S112 = 0.0f;
            _S113 = 0.0f;
        }
        float _S126 = _S107;
        float _S127 = _S108;
        float _S128 = _S109;
        _S107 = _S110;
        _S108 = _S111;
        _S109 = _S112;
        _S110 = _S113;
        _S106 = _S114;
        _S111 = _S126;
        _S112 = _S127;
        _S113 = _S128;
    }
    else
    {
        _runFlag_0 = false;
        _runFlag_1 = false;
        _runFlag_2 = false;
        _S107 = 0.0f;
        _S104 = false;
        _S108 = 0.0f;
        _S105 = false;
        _S109 = 0.0f;
        _S110 = 0.0f;
        _S106 = false;
        _S111 = 0.0f;
        _S112 = 0.0f;
        _S113 = 0.0f;
    }
    if(_S103)
    {
        if(_runFlag_0)
        {
            if(_runFlag_1)
            {
                float _S129;
                if(_runFlag_2)
                {
                    if(_S107 < 0.00313080009073019f)
                    {
                        _S107 = 12.92000007629394531f * _s_dOut_5;
                    }
                    else
                    {
                        float _S130 = 1.0549999475479126f * _s_dOut_5;
                        DiffPair_float_0 _S131;
                        (&_S131)->primal_0 = _S107;
                        (&_S131)->differential_0 = 0.0f;
                        DiffPair_float_0 _S132;
                        (&_S132)->primal_0 = 0.4166666567325592f;
                        (&_S132)->differential_0 = 0.0f;
                        s_bwd_prop_pow_0(&_S131, &_S132, _S130);
                        _S107 = _S131.differential_0;
                    }
                    DiffPair_float_0 _S133;
                    (&_S133)->primal_0 = _S101.primal_0;
                    (&_S133)->differential_0 = 0.0f;
                    s_bwd_prop_xfer_max0_0(&_S133, _S107);
                    _S107 = 0.0f;
                    _S129 = _S133.differential_0;
                }
                else
                {
                    _S107 = _s_dOut_5;
                    _S129 = 0.0f;
                }
                if(_S104)
                {
                    if(_S108 < 0.00313080009073019f)
                    {
                        _S107 = 12.92000007629394531f * _S107;
                    }
                    else
                    {
                        float _S134 = 1.0549999475479126f * _S107;
                        DiffPair_float_0 _S135;
                        (&_S135)->primal_0 = _S108;
                        (&_S135)->differential_0 = 0.0f;
                        DiffPair_float_0 _S136;
                        (&_S136)->primal_0 = 0.4166666567325592f;
                        (&_S136)->differential_0 = 0.0f;
                        s_bwd_prop_pow_0(&_S135, &_S136, _S134);
                        _S107 = _S135.differential_0;
                    }
                    DiffPair_float_0 _S137;
                    (&_S137)->primal_0 = _S101.primal_0;
                    (&_S137)->differential_0 = 0.0f;
                    s_bwd_prop_xfer_clamp01_0(&_S137, _S107);
                    float _S138 = _S137.differential_0 + _S129;
                    _S107 = 0.0f;
                    _S108 = _S138;
                }
                else
                {
                    _S108 = _S129;
                }
            }
            else
            {
                _S107 = _s_dOut_5;
                _S108 = 0.0f;
            }
            if(_S105)
            {
                if(_S109 < 0.00313080009073019f)
                {
                    _S107 = 12.92000007629394531f * _S107;
                }
                else
                {
                    float _S139 = 1.0549999475479126f * _S107;
                    DiffPair_float_0 _S140;
                    (&_S140)->primal_0 = _S109;
                    (&_S140)->differential_0 = 0.0f;
                    DiffPair_float_0 _S141;
                    (&_S141)->primal_0 = 0.4166666567325592f;
                    (&_S141)->differential_0 = 0.0f;
                    s_bwd_prop_pow_0(&_S140, &_S141, _S139);
                    _S107 = _S140.differential_0;
                }
                DiffPair_float_0 _S142;
                (&_S142)->primal_0 = _S110;
                (&_S142)->differential_0 = 0.0f;
                s_bwd_prop_xfer_clamp01_0(&_S142, _S107);
                DiffPair_float_0 _S143;
                (&_S143)->primal_0 = _S101.primal_0;
                (&_S143)->differential_0 = 0.0f;
                s_bwd_prop_xfer_uncharted2_0(&_S143, _S142.differential_0);
                float _S144 = _S143.differential_0 + _S108;
                _S107 = 0.0f;
                _S108 = _S144;
            }
        }
        else
        {
            _S107 = _s_dOut_5;
            _S108 = 0.0f;
        }
        if(_S106)
        {
            if(_S111 < 0.00313080009073019f)
            {
                _S107 = 12.92000007629394531f * _S107;
            }
            else
            {
                float _S145 = 1.0549999475479126f * _S107;
                DiffPair_float_0 _S146;
                (&_S146)->primal_0 = _S111;
                (&_S146)->differential_0 = 0.0f;
                DiffPair_float_0 _S147;
                (&_S147)->primal_0 = 0.4166666567325592f;
                (&_S147)->differential_0 = 0.0f;
                s_bwd_prop_pow_0(&_S146, &_S147, _S145);
                _S107 = _S146.differential_0;
            }
            DiffPair_float_0 _S148;
            (&_S148)->primal_0 = _S112;
            (&_S148)->differential_0 = 0.0f;
            s_bwd_prop_xfer_clamp01_0(&_S148, _S107);
            DiffPair_float_0 _S149;
            (&_S149)->primal_0 = _S113;
            (&_S149)->differential_0 = 0.0f;
            s_bwd_prop_xfer_aces_0(&_S149, _S148.differential_0);
            DiffPair_float_0 _S150;
            (&_S150)->primal_0 = _S101.primal_0;
            (&_S150)->differential_0 = 0.0f;
            s_bwd_prop_xfer_max0_0(&_S150, _S149.differential_0);
            float _S151 = _S150.differential_0 + _S108;
            _S107 = 0.0f;
            _S108 = _S151;
        }
    }
    else
    {
        _S107 = _s_dOut_5;
        _S108 = 0.0f;
    }
    if(_S102)
    {
        DiffPair_float_0 _S152;
        (&_S152)->primal_0 = _S101.primal_0;
        (&_S152)->differential_0 = 0.0f;
        s_bwd_prop_xfer_filmic_0(&_S152, _S107);
        _S107 = _S152.differential_0 + _S108;
    }
    else
    {
        _S107 = _S108;
    }
    dpx_12->primal_0 = (*dpx_12).primal_0;
    dpx_12->differential_0 = _S107;
    return;
}

inline __device__ void s_bwd_prop_mul_0(DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 * _S153, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S154, float3  _S155)
{
    _d_mul_0(_S153, _S154, _S155);
    return;
}

inline __device__ void s_bwd_prop_working_to_display_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * dprgb_0, Matrix<float, 3, 3>  color_matrix_1, int transfer_3, bool is_linear_1, float3  _s_dOut_6)
{
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S156 = *dprgb_0;
    bool _S157 = !is_linear_1;
    float _S158;
    float _S159;
    float _S160;
    float3  _S161;
    if(_S157)
    {
        float _S162 = _S156.primal_0.x;
        if(_S162 < 0.04044999927282333f)
        {
            _S158 = _S162 * 0.07739938050508499f;
        }
        else
        {
            _S158 = s_primal_ctx_pow_0(0.94786733388900757f * (_S162 + 0.05499999970197678f), 2.40000009536743164f);
        }
        float _S163 = _S156.primal_0.y;
        if(_S163 < 0.04044999927282333f)
        {
            _S159 = _S163 * 0.07739938050508499f;
        }
        else
        {
            _S159 = s_primal_ctx_pow_0(0.94786733388900757f * (_S163 + 0.05499999970197678f), 2.40000009536743164f);
        }
        float _S164 = _S156.primal_0.z;
        if(_S164 < 0.04044999927282333f)
        {
            _S160 = _S164 * 0.07739938050508499f;
        }
        else
        {
            _S160 = s_primal_ctx_pow_0(0.94786733388900757f * (_S164 + 0.05499999970197678f), 2.40000009536743164f);
        }
        _S161 = make_float3 (_S158, _S159, _S160);
        _S158 = _S164;
        _S159 = _S163;
        _S160 = _S162;
    }
    else
    {
        _S161 = _S156.primal_0;
        _S158 = 0.0f;
        _S159 = 0.0f;
        _S160 = 0.0f;
    }
    float3  _S165 = s_primal_ctx_mul_0(color_matrix_1, _S161);
    float _S166 = _S165.x;
    float _S167 = _S165.y;
    float _S168 = _S165.z;
    DiffPair_float_0 _S169;
    (&_S169)->primal_0 = _S168;
    (&_S169)->differential_0 = 0.0f;
    s_bwd_prop_tone_encode_0(&_S169, transfer_3, _s_dOut_6.z);
    DiffPair_float_0 _S170;
    (&_S170)->primal_0 = _S167;
    (&_S170)->differential_0 = 0.0f;
    s_bwd_prop_tone_encode_0(&_S170, transfer_3, _s_dOut_6.y);
    DiffPair_float_0 _S171;
    (&_S171)->primal_0 = _S166;
    (&_S171)->differential_0 = 0.0f;
    s_bwd_prop_tone_encode_0(&_S171, transfer_3, _s_dOut_6.x);
    float3  _S172 = make_float3 (_S171.differential_0, _S170.differential_0, _S169.differential_0);
    Matrix<float, 3, 3>  _S173 = makeMatrix<float, 3, 3> (0.0f);
    DiffPair_matrixx3Cfloatx2C3x2C3x3E_0 _S174;
    (&_S174)->primal_0 = color_matrix_1;
    (&_S174)->differential_0 = _S173;
    float3  _S175 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S176;
    (&_S176)->primal_0 = _S161;
    (&_S176)->differential_0 = _S175;
    s_bwd_prop_mul_0(&_S174, &_S176, _S172);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S177 = _S176;
    if(_S157)
    {
        bool _S178 = _S158 < 0.04044999927282333f;
        if(_S178)
        {
            _S158 = 0.0f;
        }
        else
        {
            _S158 = 0.94786733388900757f * (_S158 + 0.05499999970197678f);
        }
        if(_S178)
        {
            _S158 = 0.07739938050508499f * _S177.differential_0.z;
        }
        else
        {
            DiffPair_float_0 _S179;
            (&_S179)->primal_0 = _S158;
            (&_S179)->differential_0 = 0.0f;
            DiffPair_float_0 _S180;
            (&_S180)->primal_0 = 2.40000009536743164f;
            (&_S180)->differential_0 = 0.0f;
            s_bwd_prop_pow_0(&_S179, &_S180, _S177.differential_0.z);
            _S158 = 0.94786733388900757f * _S179.differential_0;
        }
        bool _S181 = _S159 < 0.04044999927282333f;
        if(_S181)
        {
            _S159 = 0.0f;
        }
        else
        {
            _S159 = 0.94786733388900757f * (_S159 + 0.05499999970197678f);
        }
        if(_S181)
        {
            _S159 = 0.07739938050508499f * _S177.differential_0.y;
        }
        else
        {
            DiffPair_float_0 _S182;
            (&_S182)->primal_0 = _S159;
            (&_S182)->differential_0 = 0.0f;
            DiffPair_float_0 _S183;
            (&_S183)->primal_0 = 2.40000009536743164f;
            (&_S183)->differential_0 = 0.0f;
            s_bwd_prop_pow_0(&_S182, &_S183, _S177.differential_0.y);
            _S159 = 0.94786733388900757f * _S182.differential_0;
        }
        bool _S184 = _S160 < 0.04044999927282333f;
        if(_S184)
        {
            _S160 = 0.0f;
        }
        else
        {
            _S160 = 0.94786733388900757f * (_S160 + 0.05499999970197678f);
        }
        if(_S184)
        {
            _S160 = 0.07739938050508499f * _S177.differential_0.x;
        }
        else
        {
            DiffPair_float_0 _S185;
            (&_S185)->primal_0 = _S160;
            (&_S185)->differential_0 = 0.0f;
            DiffPair_float_0 _S186;
            (&_S186)->primal_0 = 2.40000009536743164f;
            (&_S186)->differential_0 = 0.0f;
            s_bwd_prop_pow_0(&_S185, &_S186, _S177.differential_0.x);
            _S160 = 0.94786733388900757f * _S185.differential_0;
        }
        _S161 = make_float3 (_S160, _S159, _S158);
    }
    else
    {
        _S161 = _S177.differential_0;
    }
    dprgb_0->primal_0 = (*dprgb_0).primal_0;
    dprgb_0->differential_0 = _S161;
    return;
}

inline __device__ void s_bwd_working_to_display_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * _S187, Matrix<float, 3, 3>  _S188, int _S189, bool _S190, float3  _S191)
{
    s_bwd_prop_working_to_display_0(_S187, _S188, _S189, _S190, _S191);
    return;
}

inline __device__ float3  working_to_display_bwd(float3  rgb_3, Matrix<float, 3, 3>  color_matrix_2, int transfer_4, bool is_linear_2, float3  v_out_rgb_1)
{
    float3  _S192 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 p_rgb_1;
    (&p_rgb_1)->primal_0 = rgb_3;
    (&p_rgb_1)->differential_0 = _S192;
    s_bwd_working_to_display_0(&p_rgb_1, color_matrix_2, transfer_4, is_linear_2, v_out_rgb_1);
    return p_rgb_1.differential_0;
}

inline __device__ void _d_sqrt_0(DiffPair_float_0 * dpx_13, float dOut_4)
{
    float _S193 = 0.5f / (F32_sqrt(((F32_max((1.00000001168609742e-07f), ((*dpx_13).primal_0)))))) * dOut_4;
    dpx_13->primal_0 = (*dpx_13).primal_0;
    dpx_13->differential_0 = _S193;
    return;
}

inline __device__ DiffPair_float_0 _d_sqrt_1(DiffPair_float_0 * dpx_14)
{
    DiffPair_float_0 _S194 = { (F32_sqrt((dpx_14->primal_0))), 0.5f / (F32_sqrt(((F32_max((1.00000001168609742e-07f), (dpx_14->primal_0)))))) * dpx_14->differential_0 };
    return _S194;
}

inline __device__ float xfer_filmic_inv_0(float y_4)
{
    float _S195 = (F32_min((y_4), (xfer_filmic_0(11.19999980926513672f))));
    float a_0 = 6.19999980926513672f * (1.0f - _S195);
    float b_0 = 0.5f - 1.70000004768371582f * _S195;
    return (- b_0 + (F32_sqrt(((F32_max((b_0 * b_0 - 4.0f * a_0 * (-0.05999999865889549f * _S195)), (0.0f))))))) / (2.0f * a_0) + 0.00400000018998981f;
}

inline __device__ float xfer_aces_inv_0(float y_5)
{
    float a_1 = 2.50999999046325684f - 2.43000006675720215f * y_5;
    float b_1 = 0.02999999932944775f - 0.5899999737739563f * y_5;
    return (- b_1 + (F32_sqrt(((F32_max((b_1 * b_1 - 4.0f * a_1 * (-0.14000000059604645f * y_5)), (0.0f))))))) / (2.0f * a_1);
}

inline __device__ float xfer_uncharted2_inv_0(float y_6)
{
    float r_0 = y_6 * xfer_hable_0(11.19999980926513672f) + 0.06666666269302368f;
    float a_2 = 0.15000000596046448f * (1.0f - r_0);
    float b_2 = 0.5f * (0.10000000149011612f - r_0);
    return (- b_2 + (F32_sqrt(((F32_max((b_2 * b_2 - 4.0f * a_2 * (0.20000000298023224f * (0.01999999955296516f - r_0 * 0.30000001192092896f))), (0.0f))))))) / (2.0f * a_2);
}

inline __device__ float tone_decode_0(float d_0, int transfer_5)
{
    if(transfer_5 == int(3))
    {
        return xfer_filmic_inv_0(d_0);
    }
    float _S196;
    if(transfer_5 == int(2))
    {
        if(d_0 < 0.04044999927282333f)
        {
            _S196 = d_0 * 0.07739938050508499f;
        }
        else
        {
            _S196 = (F32_pow((0.94786733388900757f * (d_0 + 0.05499999970197678f)), (2.40000009536743164f)));
        }
        return xfer_aces_inv_0(_S196);
    }
    if(transfer_5 == int(4))
    {
        if(d_0 < 0.04044999927282333f)
        {
            _S196 = d_0 * 0.07739938050508499f;
        }
        else
        {
            _S196 = (F32_pow((0.94786733388900757f * (d_0 + 0.05499999970197678f)), (2.40000009536743164f)));
        }
        return xfer_uncharted2_inv_0(_S196);
    }
    if(d_0 < 0.04044999927282333f)
    {
        _S196 = d_0 * 0.07739938050508499f;
    }
    else
    {
        _S196 = (F32_pow((0.94786733388900757f * (d_0 + 0.05499999970197678f)), (2.40000009536743164f)));
    }
    return _S196;
}

inline __device__ float3  display_to_working3(float3  rgb_4, int transfer_6, bool is_linear_3)
{
    float _S197 = tone_decode_0(rgb_4.x, transfer_6);
    float _S198 = tone_decode_0(rgb_4.y, transfer_6);
    float _S199 = tone_decode_0(rgb_4.z, transfer_6);
    float3  lin_0 = make_float3 (_S197, _S198, _S199);
    if(is_linear_3)
    {
        return lin_0;
    }
    float _S200;
    if(_S197 < 0.00313080009073019f)
    {
        _S200 = _S197 * 12.92000007629394531f;
    }
    else
    {
        _S200 = 1.0549999475479126f * (F32_pow((_S197), (0.4166666567325592f))) - 0.05499999970197678f;
    }
    float _S201;
    if(_S198 < 0.00313080009073019f)
    {
        _S201 = _S198 * 12.92000007629394531f;
    }
    else
    {
        _S201 = 1.0549999475479126f * (F32_pow((_S198), (0.4166666567325592f))) - 0.05499999970197678f;
    }
    float _S202;
    if(_S199 < 0.00313080009073019f)
    {
        _S202 = _S199 * 12.92000007629394531f;
    }
    else
    {
        _S202 = 1.0549999475479126f * (F32_pow((_S199), (0.4166666567325592f))) - 0.05499999970197678f;
    }
    return make_float3 (_S200, _S201, _S202);
}

inline __device__ float3  background_apply_exponent(float3  display_0, float p_0)
{
    if(p_0 == 1.0f)
    {
        return display_0;
    }
    return make_float3 ((F32_pow(((F32_max((display_0.x), (0.0f)))), (p_0))), (F32_pow(((F32_max((display_0.y), (0.0f)))), (p_0))), (F32_pow(((F32_max((display_0.z), (0.0f)))), (p_0))));
}

inline __device__ void _d_cross_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * a_3, DiffPair_vectorx3Cfloatx2C3x3E_0 * b_3, float3  dOut_5)
{
    float _S203 = dOut_5.y;
    float _S204 = dOut_5.z;
    float _S205 = dOut_5.x;
    float _S206 = (*a_3).primal_0.z * _S203 + - (*a_3).primal_0.y * _S204;
    float _S207 = - (*a_3).primal_0.z * _S205 + (*a_3).primal_0.x * _S204;
    float _S208 = (*a_3).primal_0.y * _S205 + - (*a_3).primal_0.x * _S203;
    float3  _S209 = make_float3 (- (*b_3).primal_0.z * _S203 + (*b_3).primal_0.y * _S204, (*b_3).primal_0.z * _S205 + - (*b_3).primal_0.x * _S204, - (*b_3).primal_0.y * _S205 + (*b_3).primal_0.x * _S203);
    a_3->primal_0 = (*a_3).primal_0;
    a_3->differential_0 = _S209;
    float3  _S210 = make_float3 (_S206, _S207, _S208);
    b_3->primal_0 = (*b_3).primal_0;
    b_3->differential_0 = _S210;
    return;
}

inline __device__ float3  cross_0(float3  left_2, float3  right_2)
{
    float _S211 = left_2.y;
    float _S212 = right_2.z;
    float _S213 = left_2.z;
    float _S214 = right_2.y;
    float _S215 = right_2.x;
    float _S216 = left_2.x;
    return make_float3 (_S211 * _S212 - _S213 * _S214, _S213 * _S215 - _S216 * _S212, _S216 * _S214 - _S211 * _S215);
}

inline __device__ float length_0(float3  x_17)
{
    return (F32_sqrt((dot_0(x_17, x_17))));
}

inline __device__ float length_1(float2  x_18)
{
    return (F32_sqrt((dot_1(x_18, x_18))));
}

inline __device__ float3  points_to_normal(FixedArray<float3 , 4>  points_0)
{
    float3  _S217 = points_0[int(0)];
    bool _S218;
    if((dot_0(_S217, _S217)) == 0.0f)
    {
        _S218 = true;
    }
    else
    {
        float3  _S219 = points_0[int(1)];
        _S218 = (dot_0(_S219, _S219)) == 0.0f;
    }
    if(_S218)
    {
        _S218 = true;
    }
    else
    {
        float3  _S220 = points_0[int(2)];
        _S218 = (dot_0(_S220, _S220)) == 0.0f;
    }
    if(_S218)
    {
        _S218 = true;
    }
    else
    {
        float3  _S221 = points_0[int(3)];
        _S218 = (dot_0(_S221, _S221)) == 0.0f;
    }
    if(_S218)
    {
        return make_float3 (0.0f);
    }
    float3  normal_0 = cross_0(points_0[int(1)] - points_0[int(0)], - (points_0[int(3)] - points_0[int(2)]));
    float3  normal_1;
    if((dot_0(normal_0, normal_0)) != 0.0f)
    {
        normal_1 = normal_0 / make_float3 (length_0(normal_0));
    }
    else
    {
        normal_1 = normal_0;
    }
    return normal_1;
}

struct DiffPair_arrayx3Cvectorx3Cfloatx2C3x3Ex2C4x3E_0
{
    FixedArray<float3 , 4>  primal_0;
    FixedArray<float3 , 4>  differential_0;
};

inline __device__ float s_primal_ctx_dot_0(float3  _S222, float3  _S223)
{
    return dot_0(_S222, _S223);
}

inline __device__ float3  s_primal_ctx_cross_0(float3  _S224, float3  _S225)
{
    return cross_0(_S224, _S225);
}

inline __device__ void s_bwd_prop_sqrt_0(DiffPair_float_0 * _S226, float _S227)
{
    _d_sqrt_0(_S226, _S227);
    return;
}

inline __device__ void s_bwd_prop_length_impl_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * dpx_15, float _s_dOut_7)
{
    float _S228 = (*dpx_15).primal_0.x;
    float _S229 = (*dpx_15).primal_0.y;
    float _S230 = (*dpx_15).primal_0.z;
    DiffPair_float_0 _S231;
    (&_S231)->primal_0 = _S228 * _S228 + _S229 * _S229 + _S230 * _S230;
    (&_S231)->differential_0 = 0.0f;
    s_bwd_prop_sqrt_0(&_S231, _s_dOut_7);
    float _S232 = (*dpx_15).primal_0.z * _S231.differential_0;
    float _S233 = _S232 + _S232;
    float _S234 = (*dpx_15).primal_0.y * _S231.differential_0;
    float _S235 = _S234 + _S234;
    float _S236 = (*dpx_15).primal_0.x * _S231.differential_0;
    float _S237 = _S236 + _S236;
    float3  _S238 = make_float3 (0.0f);
    *&((&_S238)->z) = _S233;
    *&((&_S238)->y) = _S235;
    *&((&_S238)->x) = _S237;
    dpx_15->primal_0 = (*dpx_15).primal_0;
    dpx_15->differential_0 = _S238;
    return;
}

inline __device__ void s_bwd_length_impl_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * _S239, float _S240)
{
    s_bwd_prop_length_impl_0(_S239, _S240);
    return;
}

inline __device__ void s_bwd_prop_dot_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * _S241, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S242, float _S243)
{
    _d_dot_0(_S241, _S242, _S243);
    return;
}

inline __device__ void s_bwd_prop_cross_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * _S244, DiffPair_vectorx3Cfloatx2C3x3E_0 * _S245, float3  _S246)
{
    _d_cross_0(_S244, _S245, _S246);
    return;
}

inline __device__ void s_bwd_prop_points_to_normal_0(DiffPair_arrayx3Cvectorx3Cfloatx2C3x3Ex2C4x3E_0 * dppoints_0, float3  _s_dOut_8)
{
    FixedArray<float3 , 4>  _S247 = dppoints_0->primal_0;
    float3  _S248 = make_float3 (0.0f);
    float3  _S249 = dppoints_0->primal_0[int(0)];
    bool _S250 = (s_primal_ctx_dot_0(_S249, _S249)) == 0.0f;
    bool _S251;
    float3  _S252;
    if(_S250)
    {
        _S251 = true;
        _S252 = _S248;
    }
    else
    {
        float3  _S253 = _S247[int(1)];
        _S251 = (s_primal_ctx_dot_0(_S253, _S253)) == 0.0f;
        _S252 = _S247[int(1)];
    }
    bool _S254;
    float3  _S255;
    if(_S251)
    {
        _S254 = true;
        _S255 = _S248;
    }
    else
    {
        float3  _S256 = _S247[int(2)];
        _S254 = (s_primal_ctx_dot_0(_S256, _S256)) == 0.0f;
        _S255 = _S247[int(2)];
    }
    bool _S257;
    float3  _S258;
    if(_S254)
    {
        _S257 = true;
        _S258 = _S248;
    }
    else
    {
        float3  _S259 = _S247[int(3)];
        _S257 = (s_primal_ctx_dot_0(_S259, _S259)) == 0.0f;
        _S258 = _S247[int(3)];
    }
    bool _S260 = !_S257;
    float3  _S261;
    float3  _S262;
    float3  _S263;
    float3  _S264;
    float3  _S265;
    if(_S260)
    {
        float3  dx_0 = _S247[int(1)] - _S247[int(0)];
        float3  _S266 = - (_S247[int(3)] - _S247[int(2)]);
        float3  _S267 = s_primal_ctx_cross_0(dx_0, _S266);
        bool _S268 = (s_primal_ctx_dot_0(_S267, _S267)) != 0.0f;
        if(_S268)
        {
            float _S269 = length_0(_S267);
            float3  _S270 = make_float3 (_S269);
            _S261 = make_float3 (_S269 * _S269);
            _S262 = _S270;
        }
        else
        {
            _S261 = _S248;
            _S262 = _S248;
        }
        float3  _S271 = _S262;
        _S257 = _S268;
        _S262 = _S267;
        _S263 = _S271;
        _S264 = dx_0;
        _S265 = _S266;
    }
    else
    {
        _S257 = false;
        _S261 = _S248;
        _S262 = _S248;
        _S263 = _S248;
        _S264 = _S248;
        _S265 = _S248;
    }
    FixedArray<float3 , 4>  _S272;
    if(_S260)
    {
        if(_S257)
        {
            float3  _S273 = _s_dOut_8 / _S261;
            float3  _S274 = _S262 * - _S273;
            float3  _S275 = _S263 * _S273;
            float _S276 = _S274.x + _S274.y + _S274.z;
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S277;
            (&_S277)->primal_0 = _S262;
            (&_S277)->differential_0 = _S248;
            s_bwd_length_impl_0(&_S277, _S276);
            _S261 = _S275 + _S277.differential_0;
        }
        else
        {
            _S261 = _s_dOut_8;
        }
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S278;
        (&_S278)->primal_0 = _S262;
        (&_S278)->differential_0 = _S248;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S279;
        (&_S279)->primal_0 = _S262;
        (&_S279)->differential_0 = _S248;
        s_bwd_prop_dot_0(&_S278, &_S279, 0.0f);
        float3  _S280 = _S279.differential_0 + _S278.differential_0 + _S261;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S281;
        (&_S281)->primal_0 = _S264;
        (&_S281)->differential_0 = _S248;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S282;
        (&_S282)->primal_0 = _S265;
        (&_S282)->differential_0 = _S248;
        s_bwd_prop_cross_0(&_S281, &_S282, _S280);
        float3  s_diff_dy_T_0 = - _S282.differential_0;
        float3  _S283 = - s_diff_dy_T_0;
        float3  _S284 = - _S281.differential_0;
        FixedArray<float3 , 4>  _S285;
        _S285[int(0)] = _S248;
        _S285[int(1)] = _S248;
        _S285[int(2)] = _S248;
        _S285[int(3)] = _S248;
        _S285[int(2)] = _S283;
        _S285[int(3)] = s_diff_dy_T_0;
        _S285[int(1)] = _S281.differential_0;
        _S272[int(0)] = _S285[int(0)];
        _S272[int(1)] = _S285[int(1)];
        _S272[int(2)] = _S285[int(2)];
        _S272[int(3)] = _S285[int(3)];
        _S261 = _S284;
    }
    else
    {
        _S272[int(0)] = _S248;
        _S272[int(1)] = _S248;
        _S272[int(2)] = _S248;
        _S272[int(3)] = _S248;
        _S261 = _S248;
    }
    if(_S254)
    {
    }
    else
    {
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S286;
        (&_S286)->primal_0 = _S258;
        (&_S286)->differential_0 = _S248;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S287;
        (&_S287)->primal_0 = _S258;
        (&_S287)->differential_0 = _S248;
        s_bwd_prop_dot_0(&_S286, &_S287, 0.0f);
        float3  _S288 = _S287.differential_0 + _S286.differential_0;
        FixedArray<float3 , 4>  _S289;
        _S289[int(0)] = _S248;
        _S289[int(1)] = _S248;
        _S289[int(2)] = _S248;
        _S289[int(3)] = _S248;
        _S289[int(3)] = _S288;
        float3  _S290 = _S272[int(1)] + _S289[int(1)];
        float3  _S291 = _S272[int(2)] + _S289[int(2)];
        float3  _S292 = _S272[int(3)] + _S289[int(3)];
        _S272[int(0)] = _S272[int(0)] + _S289[int(0)];
        _S272[int(1)] = _S290;
        _S272[int(2)] = _S291;
        _S272[int(3)] = _S292;
    }
    if(_S251)
    {
    }
    else
    {
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S293;
        (&_S293)->primal_0 = _S255;
        (&_S293)->differential_0 = _S248;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S294;
        (&_S294)->primal_0 = _S255;
        (&_S294)->differential_0 = _S248;
        s_bwd_prop_dot_0(&_S293, &_S294, 0.0f);
        float3  _S295 = _S294.differential_0 + _S293.differential_0;
        FixedArray<float3 , 4>  _S296;
        _S296[int(0)] = _S248;
        _S296[int(1)] = _S248;
        _S296[int(2)] = _S248;
        _S296[int(3)] = _S248;
        _S296[int(2)] = _S295;
        float3  _S297 = _S272[int(1)] + _S296[int(1)];
        float3  _S298 = _S272[int(2)] + _S296[int(2)];
        float3  _S299 = _S272[int(3)] + _S296[int(3)];
        _S272[int(0)] = _S272[int(0)] + _S296[int(0)];
        _S272[int(1)] = _S297;
        _S272[int(2)] = _S298;
        _S272[int(3)] = _S299;
    }
    if(_S250)
    {
    }
    else
    {
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S300;
        (&_S300)->primal_0 = _S252;
        (&_S300)->differential_0 = _S248;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S301;
        (&_S301)->primal_0 = _S252;
        (&_S301)->differential_0 = _S248;
        s_bwd_prop_dot_0(&_S300, &_S301, 0.0f);
        float3  _S302 = _S301.differential_0 + _S300.differential_0;
        FixedArray<float3 , 4>  _S303;
        _S303[int(0)] = _S248;
        _S303[int(1)] = _S248;
        _S303[int(2)] = _S248;
        _S303[int(3)] = _S248;
        _S303[int(1)] = _S302;
        float3  _S304 = _S272[int(1)] + _S303[int(1)];
        float3  _S305 = _S272[int(2)] + _S303[int(2)];
        float3  _S306 = _S272[int(3)] + _S303[int(3)];
        _S272[int(0)] = _S272[int(0)] + _S303[int(0)];
        _S272[int(1)] = _S304;
        _S272[int(2)] = _S305;
        _S272[int(3)] = _S306;
    }
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S307;
    (&_S307)->primal_0 = _S247[int(0)];
    (&_S307)->differential_0 = _S248;
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S308;
    (&_S308)->primal_0 = _S247[int(0)];
    (&_S308)->differential_0 = _S248;
    s_bwd_prop_dot_0(&_S307, &_S308, 0.0f);
    float3  _S309 = _S308.differential_0 + _S307.differential_0 + _S261;
    FixedArray<float3 , 4>  _S310;
    _S310[int(0)] = _S248;
    _S310[int(1)] = _S248;
    _S310[int(2)] = _S248;
    _S310[int(3)] = _S248;
    _S310[int(0)] = _S309;
    FixedArray<float3 , 4>  _S311 = {
        _S272[int(0)] + _S310[int(0)], _S272[int(1)] + _S310[int(1)], _S272[int(2)] + _S310[int(2)], _S272[int(3)] + _S310[int(3)]
    };
    dppoints_0->primal_0 = dppoints_0->primal_0;
    dppoints_0->differential_0 = _S311;
    return;
}

inline __device__ void s_bwd_points_to_normal_0(DiffPair_arrayx3Cvectorx3Cfloatx2C3x3Ex2C4x3E_0 * _S312, float3  _S313)
{
    s_bwd_prop_points_to_normal_0(_S312, _S313);
    return;
}

inline __device__ void points_to_normal_vjp(FixedArray<float3 , 4>  points_1, float3  v_normal_0, FixedArray<float3 , 4>  * v_points_0)
{
    FixedArray<float3 , 4>  _S314 = { make_float3 (0.0f), make_float3 (0.0f), make_float3 (0.0f), make_float3 (0.0f) };
    DiffPair_arrayx3Cvectorx3Cfloatx2C3x3Ex2C4x3E_0 dp_points_0;
    (&dp_points_0)->primal_0 = points_1;
    (&dp_points_0)->differential_0 = _S314;
    s_bwd_points_to_normal_0(&dp_points_0, v_normal_0);
    *v_points_0 = (&dp_points_0)->differential_0;
    return;
}

inline __device__ Matrix<float, 2, 2>  transpose_0(Matrix<float, 2, 2>  x_19)
{
    Matrix<float, 2, 2>  result_7;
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
            *_slang_vector_get_element_ptr(((&result_7)->rows + (r_1)), c_1) = _slang_vector_get_element(x_19.rows[c_1], r_1);
            c_1 = c_1 + int(1);
        }
        r_1 = r_1 + int(1);
    }
    return result_7;
}

inline __device__ float determinant_0(Matrix<float, 2, 2>  m_0)
{
    return m_0.rows[int(0)].x * m_0.rows[int(1)].y - m_0.rows[int(0)].y * m_0.rows[int(1)].x;
}

inline __device__ bool undistort_point_0(float2  uv_0, FixedArray<float, 1>  * dist_coeffs_0, int maxiter_0, float2  * uv_undist_0)
{
    *uv_undist_0 = uv_0;
    return true;
}

inline __device__ float2  DistOpenCV_distort_0(float2  uv_1, FixedArray<float, 4>  * coeffs_0)
{
    float u_0 = uv_1.x;
    float v_0 = uv_1.y;
    float r2_0 = u_0 * u_0 + v_0 * v_0;
    return uv_1 * make_float2 (1.0f + r2_0 * ((*coeffs_0)[int(0)] + r2_0 * (*coeffs_0)[int(1)])) + make_float2 (2.0f * (*coeffs_0)[int(2)] * u_0 * v_0 + (*coeffs_0)[int(3)] * (r2_0 + 2.0f * u_0 * u_0), 2.0f * (*coeffs_0)[int(3)] * u_0 * v_0 + (*coeffs_0)[int(2)] * (r2_0 + 2.0f * v_0 * v_0));
}

inline __device__ DiffPair_vectorx3Cfloatx2C2x3E_0 s_fwd_DistOpenCV_distort_0(DiffPair_vectorx3Cfloatx2C2x3E_0 * dpuv_0, FixedArray<float, 4>  * coeffs_1)
{
    float u_1 = dpuv_0->primal_0.x;
    float s_diff_u_0 = dpuv_0->differential_0.x;
    float v_1 = dpuv_0->primal_0.y;
    float s_diff_v_0 = dpuv_0->differential_0.y;
    float _S315 = s_diff_u_0 * u_1;
    float _S316 = s_diff_v_0 * v_1;
    float r2_1 = u_1 * u_1 + v_1 * v_1;
    float s_diff_r2_0 = _S315 + _S315 + (_S316 + _S316);
    float _S317 = (*coeffs_1)[int(0)] + r2_1 * (*coeffs_1)[int(1)];
    float radial_0 = 1.0f + r2_1 * _S317;
    float _S318 = 2.0f * (*coeffs_1)[int(2)];
    float _S319 = _S318 * u_1;
    float _S320 = 2.0f * u_1;
    float _S321 = 2.0f * (*coeffs_1)[int(3)];
    float _S322 = _S321 * u_1;
    float _S323 = 2.0f * v_1;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S324 = { dpuv_0->primal_0 * make_float2 (radial_0) + make_float2 (_S319 * v_1 + (*coeffs_1)[int(3)] * (r2_1 + _S320 * u_1), _S322 * v_1 + (*coeffs_1)[int(2)] * (r2_1 + _S323 * v_1)), dpuv_0->differential_0 * make_float2 (radial_0) + make_float2 (s_diff_r2_0 * _S317 + s_diff_r2_0 * (*coeffs_1)[int(1)] * r2_1) * dpuv_0->primal_0 + make_float2 (s_diff_u_0 * _S318 * v_1 + s_diff_v_0 * _S319 + (s_diff_r2_0 + (s_diff_u_0 * 2.0f * u_1 + s_diff_u_0 * _S320)) * (*coeffs_1)[int(3)], s_diff_u_0 * _S321 * v_1 + s_diff_v_0 * _S322 + (s_diff_r2_0 + (s_diff_v_0 * 2.0f * v_1 + s_diff_v_0 * _S323)) * (*coeffs_1)[int(2)]) };
    return _S324;
}

inline __device__ bool undistort_point_1(float2  uv_2, FixedArray<float, 4>  * dist_coeffs_1, int maxiter_1, float2  * uv_undist_1)
{
    int i_5 = int(0);
    float2  q_0 = uv_2;
    for(;;)
    {
        if(i_5 < maxiter_1)
        {
        }
        else
        {
            break;
        }
        float2  _S325 = DistOpenCV_distort_0(q_0, dist_coeffs_1);
        float2  r_2 = _S325 - uv_2;
        float2  _S326 = make_float2 (1.0f, 0.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S327;
        (&_S327)->primal_0 = q_0;
        (&_S327)->differential_0 = _S326;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S328 = s_fwd_DistOpenCV_distort_0(&_S327, dist_coeffs_1);
        float2  _S329 = make_float2 (0.0f, 1.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S330;
        (&_S330)->primal_0 = q_0;
        (&_S330)->differential_0 = _S329;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S331 = s_fwd_DistOpenCV_distort_0(&_S330, dist_coeffs_1);
        Matrix<float, 2, 2>  _S332 = transpose_0(makeMatrix<float, 2, 2> (_S328.differential_0, _S331.differential_0));
        float inv_det_0 = 1.0f / (_S332.rows[int(0)].x * _S332.rows[int(1)].y - _S332.rows[int(0)].y * _S332.rows[int(1)].x);
        float _S333 = r_2.x;
        float _S334 = r_2.y;
        float2  q_1 = q_0 - make_float2 ((_S333 * _S332.rows[int(1)].y - _S334 * _S332.rows[int(0)].y) * inv_det_0, (- _S333 * _S332.rows[int(1)].x + _S334 * _S332.rows[int(0)].x) * inv_det_0);
        i_5 = i_5 + int(1);
        q_0 = q_1;
    }
    *uv_undist_1 = q_0;
    float2  _S335 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S336;
    (&_S336)->primal_0 = q_0;
    (&_S336)->differential_0 = _S335;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S337 = s_fwd_DistOpenCV_distort_0(&_S336, dist_coeffs_1);
    float2  _S338 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S339;
    (&_S339)->primal_0 = q_0;
    (&_S339)->differential_0 = _S338;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S340 = s_fwd_DistOpenCV_distort_0(&_S339, dist_coeffs_1);
    Matrix<float, 2, 2>  _S341 = transpose_0(makeMatrix<float, 2, 2> (_S337.differential_0, _S340.differential_0));
    float _S342 = (F32_min((determinant_0(_S341)), ((F32_min((_S341.rows[int(0)].x), (_S341.rows[int(1)].y))))));
    bool _S343;
    if(_S342 > 0.25f)
    {
        _S343 = _S342 < 4.0f;
    }
    else
    {
        _S343 = false;
    }
    if(_S343)
    {
        float2  _S344 = DistOpenCV_distort_0(q_0, dist_coeffs_1);
        _S343 = (dot_1(q_0, _S344)) >= 0.0f;
    }
    else
    {
        _S343 = false;
    }
    if(_S343)
    {
        float2  _S345 = DistOpenCV_distort_0(*uv_undist_1, dist_coeffs_1);
        _S343 = (length_1(_S345 - uv_2)) < 0.00999999977648258f;
    }
    else
    {
        _S343 = false;
    }
    return _S343;
}

inline __device__ float2  DistThinPrism_distort_0(float2  uv_3, FixedArray<float, 8>  * coeffs_2)
{
    float u_2 = uv_3.x;
    float v_2 = uv_3.y;
    float r2_2 = u_2 * u_2 + v_2 * v_2;
    return uv_3 * make_float2 (1.0f + r2_2 * ((*coeffs_2)[int(0)] + r2_2 * ((*coeffs_2)[int(1)] + r2_2 * ((*coeffs_2)[int(2)] + r2_2 * (*coeffs_2)[int(3)])))) + make_float2 (2.0f * (*coeffs_2)[int(4)] * u_2 * v_2 + (*coeffs_2)[int(5)] * (r2_2 + 2.0f * u_2 * u_2) + (*coeffs_2)[int(6)] * r2_2, 2.0f * (*coeffs_2)[int(5)] * u_2 * v_2 + (*coeffs_2)[int(4)] * (r2_2 + 2.0f * v_2 * v_2) + (*coeffs_2)[int(7)] * r2_2);
}

inline __device__ DiffPair_vectorx3Cfloatx2C2x3E_0 s_fwd_DistThinPrism_distort_0(DiffPair_vectorx3Cfloatx2C2x3E_0 * dpuv_1, FixedArray<float, 8>  * coeffs_3)
{
    float u_3 = dpuv_1->primal_0.x;
    float s_diff_u_1 = dpuv_1->differential_0.x;
    float v_3 = dpuv_1->primal_0.y;
    float s_diff_v_1 = dpuv_1->differential_0.y;
    float _S346 = s_diff_u_1 * u_3;
    float _S347 = s_diff_v_1 * v_3;
    float r2_3 = u_3 * u_3 + v_3 * v_3;
    float s_diff_r2_1 = _S346 + _S346 + (_S347 + _S347);
    float _S348 = (*coeffs_3)[int(2)] + r2_3 * (*coeffs_3)[int(3)];
    float _S349 = (*coeffs_3)[int(1)] + r2_3 * _S348;
    float _S350 = (*coeffs_3)[int(0)] + r2_3 * _S349;
    float radial_1 = 1.0f + r2_3 * _S350;
    float _S351 = 2.0f * (*coeffs_3)[int(4)];
    float _S352 = _S351 * u_3;
    float _S353 = 2.0f * u_3;
    float _S354 = 2.0f * (*coeffs_3)[int(5)];
    float _S355 = _S354 * u_3;
    float _S356 = 2.0f * v_3;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S357 = { dpuv_1->primal_0 * make_float2 (radial_1) + make_float2 (_S352 * v_3 + (*coeffs_3)[int(5)] * (r2_3 + _S353 * u_3) + (*coeffs_3)[int(6)] * r2_3, _S355 * v_3 + (*coeffs_3)[int(4)] * (r2_3 + _S356 * v_3) + (*coeffs_3)[int(7)] * r2_3), dpuv_1->differential_0 * make_float2 (radial_1) + make_float2 (s_diff_r2_1 * _S350 + (s_diff_r2_1 * _S349 + (s_diff_r2_1 * _S348 + s_diff_r2_1 * (*coeffs_3)[int(3)] * r2_3) * r2_3) * r2_3) * dpuv_1->primal_0 + make_float2 (s_diff_u_1 * _S351 * v_3 + s_diff_v_1 * _S352 + (s_diff_r2_1 + (s_diff_u_1 * 2.0f * u_3 + s_diff_u_1 * _S353)) * (*coeffs_3)[int(5)] + s_diff_r2_1 * (*coeffs_3)[int(6)], s_diff_u_1 * _S354 * v_3 + s_diff_v_1 * _S355 + (s_diff_r2_1 + (s_diff_v_1 * 2.0f * v_3 + s_diff_v_1 * _S356)) * (*coeffs_3)[int(4)] + s_diff_r2_1 * (*coeffs_3)[int(7)]) };
    return _S357;
}

inline __device__ bool undistort_point_2(float2  uv_4, FixedArray<float, 8>  * dist_coeffs_2, int maxiter_2, float2  * uv_undist_2)
{
    int i_6 = int(0);
    float2  q_2 = uv_4;
    for(;;)
    {
        if(i_6 < maxiter_2)
        {
        }
        else
        {
            break;
        }
        float2  _S358 = DistThinPrism_distort_0(q_2, dist_coeffs_2);
        float2  r_3 = _S358 - uv_4;
        float2  _S359 = make_float2 (1.0f, 0.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S360;
        (&_S360)->primal_0 = q_2;
        (&_S360)->differential_0 = _S359;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S361 = s_fwd_DistThinPrism_distort_0(&_S360, dist_coeffs_2);
        float2  _S362 = make_float2 (0.0f, 1.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S363;
        (&_S363)->primal_0 = q_2;
        (&_S363)->differential_0 = _S362;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S364 = s_fwd_DistThinPrism_distort_0(&_S363, dist_coeffs_2);
        Matrix<float, 2, 2>  _S365 = transpose_0(makeMatrix<float, 2, 2> (_S361.differential_0, _S364.differential_0));
        float inv_det_1 = 1.0f / (_S365.rows[int(0)].x * _S365.rows[int(1)].y - _S365.rows[int(0)].y * _S365.rows[int(1)].x);
        float _S366 = r_3.x;
        float _S367 = r_3.y;
        float2  q_3 = q_2 - make_float2 ((_S366 * _S365.rows[int(1)].y - _S367 * _S365.rows[int(0)].y) * inv_det_1, (- _S366 * _S365.rows[int(1)].x + _S367 * _S365.rows[int(0)].x) * inv_det_1);
        i_6 = i_6 + int(1);
        q_2 = q_3;
    }
    *uv_undist_2 = q_2;
    float2  _S368 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S369;
    (&_S369)->primal_0 = q_2;
    (&_S369)->differential_0 = _S368;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S370 = s_fwd_DistThinPrism_distort_0(&_S369, dist_coeffs_2);
    float2  _S371 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S372;
    (&_S372)->primal_0 = q_2;
    (&_S372)->differential_0 = _S371;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S373 = s_fwd_DistThinPrism_distort_0(&_S372, dist_coeffs_2);
    Matrix<float, 2, 2>  _S374 = transpose_0(makeMatrix<float, 2, 2> (_S370.differential_0, _S373.differential_0));
    float _S375 = (F32_min((determinant_0(_S374)), ((F32_min((_S374.rows[int(0)].x), (_S374.rows[int(1)].y))))));
    bool _S376;
    if(_S375 > 0.25f)
    {
        _S376 = _S375 < 4.0f;
    }
    else
    {
        _S376 = false;
    }
    if(_S376)
    {
        float2  _S377 = DistThinPrism_distort_0(q_2, dist_coeffs_2);
        _S376 = (dot_1(q_2, _S377)) >= 0.0f;
    }
    else
    {
        _S376 = false;
    }
    if(_S376)
    {
        float2  _S378 = DistThinPrism_distort_0(*uv_undist_2, dist_coeffs_2);
        _S376 = (length_1(_S378 - uv_4)) < 0.00999999977648258f;
    }
    else
    {
        _S376 = false;
    }
    return _S376;
}

inline __device__ int clamp_1(int x_20, int minBound_1, int maxBound_1)
{
    return (I32_min(((I32_max((x_20), (minBound_1)))), (maxBound_1)));
}

inline __device__ float DistKBPolarSpline_cubic_0(float a_4, float b_4, float c_2, float d_1, float t_1)
{
    return b_4 + 0.5f * t_1 * (c_2 - a_4 + t_1 * (2.0f * a_4 - 5.0f * b_4 + 4.0f * c_2 - d_1 + t_1 * (3.0f * (b_4 - c_2) + d_1 - a_4)));
}

inline __device__ float2  DistKBPolarSpline_distort_0(float2  uv_5, FixedArray<float, 58>  * coeffs_4)
{
    float r2_4 = dot_1(uv_5, uv_5);
    float2  kb_0 = uv_5 * make_float2 (1.0f + r2_4 * ((*coeffs_4)[int(0)] + r2_4 * ((*coeffs_4)[int(1)] + r2_4 * ((*coeffs_4)[int(2)] + r2_4 * (*coeffs_4)[int(3)]))));
    float2  grid_0 = kb_0 * make_float2 ((*coeffs_4)[int(4)], (*coeffs_4)[int(5)]);
    if((dot_1(grid_0, grid_0)) < 9.99999968265522539e-21f)
    {
        return kb_0;
    }
    float radius_0 = length_1(grid_0);
    float _S379 = grid_0.y;
    float _S380 = grid_0.x;
    float theta_0 = (F32_atan2((_S379), (_S380))) * 0.79577469825744629f;
    float theta_1;
    if(theta_0 < 0.0f)
    {
        theta_1 = theta_0 + 5.0f;
    }
    else
    {
        theta_1 = theta_0;
    }
    int _S381 = int((F32_floor((radius_0))));
    int _S382 = int((F32_floor((theta_1))));
    int2  _S383 = make_int2 (int(0));
    float2  _S384 = make_float2 ((float)_S383.x, (float)_S383.y);
    float2  rt_0 = _S384;
    FixedArray<float, 4>  rows_0;
    int _S385 = clamp_1(_S381 - int(1), int(0), int(6));
    int col_0 = (_S382 + int(4)) % int(5);
    FixedArray<float, 4>  nodes_0;
    bool _S386 = _S385 < int(2);
    float _S387;
    if(_S386)
    {
        _S387 = 0.0f;
    }
    else
    {
        _S387 = (*coeffs_4)[int(8) + (_S385 - int(2)) * int(5) + col_0];
    }
    nodes_0[int(0)] = _S387;
    int col_1 = (_S382 + int(1) + int(4)) % int(5);
    if(_S386)
    {
        _S387 = 0.0f;
    }
    else
    {
        _S387 = (*coeffs_4)[int(8) + (_S385 - int(2)) * int(5) + col_1];
    }
    nodes_0[int(1)] = _S387;
    int col_2 = (_S382 + int(2) + int(4)) % int(5);
    if(_S386)
    {
        _S387 = 0.0f;
    }
    else
    {
        _S387 = (*coeffs_4)[int(8) + (_S385 - int(2)) * int(5) + col_2];
    }
    nodes_0[int(2)] = _S387;
    int col_3 = (_S382 + int(3) + int(4)) % int(5);
    if(_S386)
    {
        _S387 = 0.0f;
    }
    else
    {
        _S387 = (*coeffs_4)[int(8) + (_S385 - int(2)) * int(5) + col_3];
    }
    nodes_0[int(3)] = _S387;
    float _S388 = theta_1 - float(_S382);
    rows_0[int(0)] = DistKBPolarSpline_cubic_0(nodes_0[int(0)], nodes_0[int(1)], nodes_0[int(2)], nodes_0[int(3)], _S388);
    int _S389 = clamp_1(_S381 + int(1) - int(1), int(0), int(6));
    FixedArray<float, 4>  nodes_1;
    bool _S390 = _S389 < int(2);
    if(_S390)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(8) + (_S389 - int(2)) * int(5) + col_0];
    }
    nodes_1[int(0)] = theta_1;
    if(_S390)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(8) + (_S389 - int(2)) * int(5) + col_1];
    }
    nodes_1[int(1)] = theta_1;
    if(_S390)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(8) + (_S389 - int(2)) * int(5) + col_2];
    }
    nodes_1[int(2)] = theta_1;
    if(_S390)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(8) + (_S389 - int(2)) * int(5) + col_3];
    }
    nodes_1[int(3)] = theta_1;
    rows_0[int(1)] = DistKBPolarSpline_cubic_0(nodes_1[int(0)], nodes_1[int(1)], nodes_1[int(2)], nodes_1[int(3)], _S388);
    int _S391 = clamp_1(_S381 + int(2) - int(1), int(0), int(6));
    FixedArray<float, 4>  nodes_2;
    bool _S392 = _S391 < int(2);
    if(_S392)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(8) + (_S391 - int(2)) * int(5) + col_0];
    }
    nodes_2[int(0)] = theta_1;
    if(_S392)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(8) + (_S391 - int(2)) * int(5) + col_1];
    }
    nodes_2[int(1)] = theta_1;
    if(_S392)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(8) + (_S391 - int(2)) * int(5) + col_2];
    }
    nodes_2[int(2)] = theta_1;
    if(_S392)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(8) + (_S391 - int(2)) * int(5) + col_3];
    }
    nodes_2[int(3)] = theta_1;
    rows_0[int(2)] = DistKBPolarSpline_cubic_0(nodes_2[int(0)], nodes_2[int(1)], nodes_2[int(2)], nodes_2[int(3)], _S388);
    int _S393 = clamp_1(_S381 + int(3) - int(1), int(0), int(6));
    FixedArray<float, 4>  nodes_3;
    bool _S394 = _S393 < int(2);
    if(_S394)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(8) + (_S393 - int(2)) * int(5) + col_0];
    }
    nodes_3[int(0)] = theta_1;
    if(_S394)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(8) + (_S393 - int(2)) * int(5) + col_1];
    }
    nodes_3[int(1)] = theta_1;
    if(_S394)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(8) + (_S393 - int(2)) * int(5) + col_2];
    }
    nodes_3[int(2)] = theta_1;
    if(_S394)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(8) + (_S393 - int(2)) * int(5) + col_3];
    }
    nodes_3[int(3)] = theta_1;
    float _S395 = DistKBPolarSpline_cubic_0(nodes_3[int(0)], nodes_3[int(1)], nodes_3[int(2)], nodes_3[int(3)], _S388);
    rows_0[int(3)] = _S395;
    float _S396 = radius_0 - float(_S381);
    *&((&rt_0)->x) = DistKBPolarSpline_cubic_0(rows_0[int(0)], rows_0[int(1)], rows_0[int(2)], _S395, _S396);
    FixedArray<float, 4>  rows_1;
    FixedArray<float, 4>  nodes_4;
    if(_S386)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(33) + (_S385 - int(2)) * int(5) + col_0];
    }
    nodes_4[int(0)] = theta_1;
    if(_S386)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(33) + (_S385 - int(2)) * int(5) + col_1];
    }
    nodes_4[int(1)] = theta_1;
    if(_S386)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(33) + (_S385 - int(2)) * int(5) + col_2];
    }
    nodes_4[int(2)] = theta_1;
    if(_S386)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(33) + (_S385 - int(2)) * int(5) + col_3];
    }
    nodes_4[int(3)] = theta_1;
    rows_1[int(0)] = DistKBPolarSpline_cubic_0(nodes_4[int(0)], nodes_4[int(1)], nodes_4[int(2)], nodes_4[int(3)], _S388);
    FixedArray<float, 4>  nodes_5;
    if(_S390)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(33) + (_S389 - int(2)) * int(5) + col_0];
    }
    nodes_5[int(0)] = theta_1;
    if(_S390)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(33) + (_S389 - int(2)) * int(5) + col_1];
    }
    nodes_5[int(1)] = theta_1;
    if(_S390)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(33) + (_S389 - int(2)) * int(5) + col_2];
    }
    nodes_5[int(2)] = theta_1;
    if(_S390)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(33) + (_S389 - int(2)) * int(5) + col_3];
    }
    nodes_5[int(3)] = theta_1;
    rows_1[int(1)] = DistKBPolarSpline_cubic_0(nodes_5[int(0)], nodes_5[int(1)], nodes_5[int(2)], nodes_5[int(3)], _S388);
    FixedArray<float, 4>  nodes_6;
    if(_S392)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(33) + (_S391 - int(2)) * int(5) + col_0];
    }
    nodes_6[int(0)] = theta_1;
    if(_S392)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(33) + (_S391 - int(2)) * int(5) + col_1];
    }
    nodes_6[int(1)] = theta_1;
    if(_S392)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(33) + (_S391 - int(2)) * int(5) + col_2];
    }
    nodes_6[int(2)] = theta_1;
    if(_S392)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(33) + (_S391 - int(2)) * int(5) + col_3];
    }
    nodes_6[int(3)] = theta_1;
    rows_1[int(2)] = DistKBPolarSpline_cubic_0(nodes_6[int(0)], nodes_6[int(1)], nodes_6[int(2)], nodes_6[int(3)], _S388);
    FixedArray<float, 4>  nodes_7;
    if(_S394)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(33) + (_S393 - int(2)) * int(5) + col_0];
    }
    nodes_7[int(0)] = theta_1;
    if(_S394)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(33) + (_S393 - int(2)) * int(5) + col_1];
    }
    nodes_7[int(1)] = theta_1;
    if(_S394)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(33) + (_S393 - int(2)) * int(5) + col_2];
    }
    nodes_7[int(2)] = theta_1;
    if(_S394)
    {
        theta_1 = 0.0f;
    }
    else
    {
        theta_1 = (*coeffs_4)[int(33) + (_S393 - int(2)) * int(5) + col_3];
    }
    nodes_7[int(3)] = theta_1;
    float _S397 = DistKBPolarSpline_cubic_0(nodes_7[int(0)], nodes_7[int(1)], nodes_7[int(2)], nodes_7[int(3)], _S388);
    rows_1[int(3)] = _S397;
    *&((&rt_0)->y) = DistKBPolarSpline_cubic_0(rows_1[int(0)], rows_1[int(1)], rows_1[int(2)], _S397, _S396);
    return kb_0 + make_float2 (rt_0.x * _S380 - rt_0.y * _S379, rt_0.x * _S379 + rt_0.y * _S380) / make_float2 (radius_0) * make_float2 ((*coeffs_4)[int(6)], (*coeffs_4)[int(7)]);
}

inline __device__ DiffPair_float_0 s_fwd_length_impl_0(DiffPair_vectorx3Cfloatx2C2x3E_0 * dpx_16)
{
    float _S398 = *&((&dpx_16->differential_0)->x) * *&((&dpx_16->primal_0)->x);
    float _S399 = *&((&dpx_16->differential_0)->y) * *&((&dpx_16->primal_0)->y);
    float s_diff_len_0 = _S398 + _S398 + (_S399 + _S399);
    DiffPair_float_0 _S400;
    (&_S400)->primal_0 = *&((&dpx_16->primal_0)->x) * *&((&dpx_16->primal_0)->x) + *&((&dpx_16->primal_0)->y) * *&((&dpx_16->primal_0)->y);
    (&_S400)->differential_0 = s_diff_len_0;
    DiffPair_float_0 _S401 = _d_sqrt_1(&_S400);
    DiffPair_float_0 _S402 = { _S401.primal_0, _S401.differential_0 };
    return _S402;
}

inline __device__ DiffPair_float_0 _d_atan2_0(DiffPair_float_0 * dpy_5, DiffPair_float_0 * dpx_17)
{
    float _S403 = dpx_17->primal_0 * dpx_17->primal_0 + dpy_5->primal_0 * dpy_5->primal_0;
    DiffPair_float_0 _S404 = { (F32_atan2((dpy_5->primal_0), (dpx_17->primal_0))), - dpy_5->primal_0 / _S403 * dpx_17->differential_0 + dpx_17->primal_0 / _S403 * dpy_5->differential_0 };
    return _S404;
}

inline __device__ DiffPair_float_0 s_fwd_DistKBPolarSpline_cubic_0(DiffPair_float_0 * dpa_0, DiffPair_float_0 * dpb_0, DiffPair_float_0 * dpc_0, DiffPair_float_0 * dpd_0, DiffPair_float_0 * dpt_0)
{
    float _S405 = 0.5f * dpt_0->primal_0;
    float _S406 = 3.0f * (dpb_0->primal_0 - dpc_0->primal_0) + dpd_0->primal_0 - dpa_0->primal_0;
    float _S407 = 2.0f * dpa_0->primal_0 - 5.0f * dpb_0->primal_0 + 4.0f * dpc_0->primal_0 - dpd_0->primal_0 + dpt_0->primal_0 * _S406;
    float _S408 = dpc_0->primal_0 - dpa_0->primal_0 + dpt_0->primal_0 * _S407;
    DiffPair_float_0 _S409 = { dpb_0->primal_0 + _S405 * _S408, dpb_0->differential_0 + (dpt_0->differential_0 * 0.5f * _S408 + (dpc_0->differential_0 - dpa_0->differential_0 + (dpt_0->differential_0 * _S407 + (dpa_0->differential_0 * 2.0f - dpb_0->differential_0 * 5.0f + dpc_0->differential_0 * 4.0f - dpd_0->differential_0 + (dpt_0->differential_0 * _S406 + ((dpb_0->differential_0 - dpc_0->differential_0) * 3.0f + dpd_0->differential_0 - dpa_0->differential_0) * dpt_0->primal_0)) * dpt_0->primal_0)) * _S405) };
    return _S409;
}

inline __device__ DiffPair_vectorx3Cfloatx2C2x3E_0 s_fwd_DistKBPolarSpline_distort_0(DiffPair_vectorx3Cfloatx2C2x3E_0 * dpuv_2, FixedArray<float, 58>  * coeffs_5)
{
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S410;
    (&_S410)->primal_0 = dpuv_2->primal_0;
    (&_S410)->differential_0 = dpuv_2->differential_0;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S411;
    (&_S411)->primal_0 = dpuv_2->primal_0;
    (&_S411)->differential_0 = dpuv_2->differential_0;
    DiffPair_float_0 _S412 = _d_dot_1(&_S410, &_S411);
    float _S413 = (*coeffs_5)[int(2)] + _S412.primal_0 * (*coeffs_5)[int(3)];
    float _S414 = (*coeffs_5)[int(1)] + _S412.primal_0 * _S413;
    float _S415 = (*coeffs_5)[int(0)] + _S412.primal_0 * _S414;
    float radial_2 = 1.0f + _S412.primal_0 * _S415;
    float2  kb_1 = dpuv_2->primal_0 * make_float2 (radial_2);
    float2  s_diff_kb_0 = dpuv_2->differential_0 * make_float2 (radial_2) + make_float2 (_S412.differential_0 * _S415 + (_S412.differential_0 * _S414 + (_S412.differential_0 * _S413 + _S412.differential_0 * (*coeffs_5)[int(3)] * _S412.primal_0) * _S412.primal_0) * _S412.primal_0) * dpuv_2->primal_0;
    float2  _S416 = make_float2 ((*coeffs_5)[int(4)], (*coeffs_5)[int(5)]);
    float2  grid_1 = kb_1 * _S416;
    float2  _S417 = s_diff_kb_0 * _S416;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S418;
    (&_S418)->primal_0 = grid_1;
    (&_S418)->differential_0 = _S417;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S419;
    (&_S419)->primal_0 = grid_1;
    (&_S419)->differential_0 = _S417;
    DiffPair_float_0 _S420 = _d_dot_1(&_S418, &_S419);
    if((_S420.primal_0) < 9.99999968265522539e-21f)
    {
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S421 = { kb_1, s_diff_kb_0 };
        return _S421;
    }
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S422;
    (&_S422)->primal_0 = grid_1;
    (&_S422)->differential_0 = _S417;
    DiffPair_float_0 _S423 = s_fwd_length_impl_0(&_S422);
    float _S424 = grid_1.y;
    float _S425 = _S417.y;
    float _S426 = grid_1.x;
    float _S427 = _S417.x;
    DiffPair_float_0 _S428;
    (&_S428)->primal_0 = _S424;
    (&_S428)->differential_0 = _S425;
    DiffPair_float_0 _S429;
    (&_S429)->primal_0 = _S426;
    (&_S429)->differential_0 = _S427;
    DiffPair_float_0 _S430 = _d_atan2_0(&_S428, &_S429);
    float theta_2 = _S430.primal_0 * 0.79577469825744629f;
    float _S431 = _S430.differential_0 * 0.79577469825744629f;
    float theta_3;
    if(theta_2 < 0.0f)
    {
        theta_3 = theta_2 + 5.0f;
    }
    else
    {
        theta_3 = theta_2;
    }
    int _S432 = int((F32_floor((_S423.primal_0))));
    int _S433 = int((F32_floor((theta_3))));
    int2  _S434 = make_int2 (int(0));
    float2  rt_1 = make_float2 ((float)_S434.x, (float)_S434.y);
    int _S435 = clamp_1(_S432 - int(1), int(0), int(6));
    int col_4 = (_S433 + int(4)) % int(5);
    bool _S436 = _S435 < int(2);
    int _S437 = (_S435 - int(2)) * int(5);
    int _S438 = int(8) + _S437;
    float _S439 = (*coeffs_5)[_S438 + col_4];
    int col_5 = (_S433 + int(1) + int(4)) % int(5);
    float _S440 = (*coeffs_5)[_S438 + col_5];
    int col_6 = (_S433 + int(2) + int(4)) % int(5);
    float _S441 = (*coeffs_5)[_S438 + col_6];
    int col_7 = (_S433 + int(3) + int(4)) % int(5);
    float _S442 = (*coeffs_5)[_S438 + col_7];
    float _S443 = theta_3 - float(_S433);
    int _S444 = clamp_1(_S432 + int(1) - int(1), int(0), int(6));
    bool _S445 = _S444 < int(2);
    int _S446 = (_S444 - int(2)) * int(5);
    int _S447 = int(8) + _S446;
    float _S448 = (*coeffs_5)[_S447 + col_4];
    float _S449 = (*coeffs_5)[_S447 + col_5];
    float _S450 = (*coeffs_5)[_S447 + col_6];
    float _S451 = (*coeffs_5)[_S447 + col_7];
    int _S452 = clamp_1(_S432 + int(2) - int(1), int(0), int(6));
    bool _S453 = _S452 < int(2);
    int _S454 = (_S452 - int(2)) * int(5);
    int _S455 = int(8) + _S454;
    float _S456 = (*coeffs_5)[_S455 + col_4];
    float _S457 = (*coeffs_5)[_S455 + col_5];
    float _S458 = (*coeffs_5)[_S455 + col_6];
    float _S459 = (*coeffs_5)[_S455 + col_7];
    int _S460 = clamp_1(_S432 + int(3) - int(1), int(0), int(6));
    bool _S461 = _S460 < int(2);
    int _S462 = (_S460 - int(2)) * int(5);
    int _S463 = int(8) + _S462;
    float _S464 = (*coeffs_5)[_S463 + col_4];
    float _S465 = (*coeffs_5)[_S463 + col_5];
    float _S466 = (*coeffs_5)[_S463 + col_6];
    float _S467 = (*coeffs_5)[_S463 + col_7];
    float _S468 = _S423.primal_0 - float(_S432);
    int _S469 = int(33) + _S437;
    float _S470 = (*coeffs_5)[_S469 + col_4];
    float _S471 = (*coeffs_5)[_S469 + col_5];
    float _S472 = (*coeffs_5)[_S469 + col_6];
    float _S473 = (*coeffs_5)[_S469 + col_7];
    int _S474 = int(33) + _S446;
    float _S475 = (*coeffs_5)[_S474 + col_4];
    float _S476 = (*coeffs_5)[_S474 + col_5];
    float _S477 = (*coeffs_5)[_S474 + col_6];
    float _S478 = (*coeffs_5)[_S474 + col_7];
    int _S479 = int(33) + _S454;
    float _S480 = (*coeffs_5)[_S479 + col_4];
    float _S481 = (*coeffs_5)[_S479 + col_5];
    float _S482 = (*coeffs_5)[_S479 + col_6];
    float _S483 = (*coeffs_5)[_S479 + col_7];
    int _S484 = int(33) + _S462;
    float _S485 = (*coeffs_5)[_S484 + col_4];
    float _S486 = (*coeffs_5)[_S484 + col_5];
    float _S487 = (*coeffs_5)[_S484 + col_6];
    float _S488 = (*coeffs_5)[_S484 + col_7];
    float2  _S489 = make_float2 ((*coeffs_5)[int(6)], (*coeffs_5)[int(7)]);
    if(_S436)
    {
        theta_3 = 0.0f;
    }
    else
    {
        theta_3 = _S439;
    }
    float _S490;
    if(_S436)
    {
        _S490 = 0.0f;
    }
    else
    {
        _S490 = _S440;
    }
    float _S491;
    if(_S436)
    {
        _S491 = 0.0f;
    }
    else
    {
        _S491 = _S441;
    }
    float _S492;
    if(_S436)
    {
        _S492 = 0.0f;
    }
    else
    {
        _S492 = _S442;
    }
    DiffPair_float_0 _S493;
    (&_S493)->primal_0 = theta_3;
    (&_S493)->differential_0 = 0.0f;
    DiffPair_float_0 _S494;
    (&_S494)->primal_0 = _S490;
    (&_S494)->differential_0 = 0.0f;
    DiffPair_float_0 _S495;
    (&_S495)->primal_0 = _S491;
    (&_S495)->differential_0 = 0.0f;
    DiffPair_float_0 _S496;
    (&_S496)->primal_0 = _S492;
    (&_S496)->differential_0 = 0.0f;
    DiffPair_float_0 _S497;
    (&_S497)->primal_0 = _S443;
    (&_S497)->differential_0 = _S431;
    DiffPair_float_0 _S498 = s_fwd_DistKBPolarSpline_cubic_0(&_S493, &_S494, &_S495, &_S496, &_S497);
    if(_S445)
    {
        theta_3 = 0.0f;
    }
    else
    {
        theta_3 = _S448;
    }
    if(_S445)
    {
        _S490 = 0.0f;
    }
    else
    {
        _S490 = _S449;
    }
    if(_S445)
    {
        _S491 = 0.0f;
    }
    else
    {
        _S491 = _S450;
    }
    if(_S445)
    {
        _S492 = 0.0f;
    }
    else
    {
        _S492 = _S451;
    }
    DiffPair_float_0 _S499;
    (&_S499)->primal_0 = theta_3;
    (&_S499)->differential_0 = 0.0f;
    DiffPair_float_0 _S500;
    (&_S500)->primal_0 = _S490;
    (&_S500)->differential_0 = 0.0f;
    DiffPair_float_0 _S501;
    (&_S501)->primal_0 = _S491;
    (&_S501)->differential_0 = 0.0f;
    DiffPair_float_0 _S502;
    (&_S502)->primal_0 = _S492;
    (&_S502)->differential_0 = 0.0f;
    DiffPair_float_0 _S503;
    (&_S503)->primal_0 = _S443;
    (&_S503)->differential_0 = _S431;
    DiffPair_float_0 _S504 = s_fwd_DistKBPolarSpline_cubic_0(&_S499, &_S500, &_S501, &_S502, &_S503);
    if(_S453)
    {
        theta_3 = 0.0f;
    }
    else
    {
        theta_3 = _S456;
    }
    if(_S453)
    {
        _S490 = 0.0f;
    }
    else
    {
        _S490 = _S457;
    }
    if(_S453)
    {
        _S491 = 0.0f;
    }
    else
    {
        _S491 = _S458;
    }
    if(_S453)
    {
        _S492 = 0.0f;
    }
    else
    {
        _S492 = _S459;
    }
    DiffPair_float_0 _S505;
    (&_S505)->primal_0 = theta_3;
    (&_S505)->differential_0 = 0.0f;
    DiffPair_float_0 _S506;
    (&_S506)->primal_0 = _S490;
    (&_S506)->differential_0 = 0.0f;
    DiffPair_float_0 _S507;
    (&_S507)->primal_0 = _S491;
    (&_S507)->differential_0 = 0.0f;
    DiffPair_float_0 _S508;
    (&_S508)->primal_0 = _S492;
    (&_S508)->differential_0 = 0.0f;
    DiffPair_float_0 _S509;
    (&_S509)->primal_0 = _S443;
    (&_S509)->differential_0 = _S431;
    DiffPair_float_0 _S510 = s_fwd_DistKBPolarSpline_cubic_0(&_S505, &_S506, &_S507, &_S508, &_S509);
    if(_S461)
    {
        theta_3 = 0.0f;
    }
    else
    {
        theta_3 = _S464;
    }
    if(_S461)
    {
        _S490 = 0.0f;
    }
    else
    {
        _S490 = _S465;
    }
    if(_S461)
    {
        _S491 = 0.0f;
    }
    else
    {
        _S491 = _S466;
    }
    if(_S461)
    {
        _S492 = 0.0f;
    }
    else
    {
        _S492 = _S467;
    }
    DiffPair_float_0 _S511;
    (&_S511)->primal_0 = theta_3;
    (&_S511)->differential_0 = 0.0f;
    DiffPair_float_0 _S512;
    (&_S512)->primal_0 = _S490;
    (&_S512)->differential_0 = 0.0f;
    DiffPair_float_0 _S513;
    (&_S513)->primal_0 = _S491;
    (&_S513)->differential_0 = 0.0f;
    DiffPair_float_0 _S514;
    (&_S514)->primal_0 = _S492;
    (&_S514)->differential_0 = 0.0f;
    DiffPair_float_0 _S515;
    (&_S515)->primal_0 = _S443;
    (&_S515)->differential_0 = _S431;
    DiffPair_float_0 _S516 = s_fwd_DistKBPolarSpline_cubic_0(&_S511, &_S512, &_S513, &_S514, &_S515);
    DiffPair_float_0 _S517;
    (&_S517)->primal_0 = _S498.primal_0;
    (&_S517)->differential_0 = _S498.differential_0;
    DiffPair_float_0 _S518;
    (&_S518)->primal_0 = _S504.primal_0;
    (&_S518)->differential_0 = _S504.differential_0;
    DiffPair_float_0 _S519;
    (&_S519)->primal_0 = _S510.primal_0;
    (&_S519)->differential_0 = _S510.differential_0;
    DiffPair_float_0 _S520;
    (&_S520)->primal_0 = _S516.primal_0;
    (&_S520)->differential_0 = _S516.differential_0;
    DiffPair_float_0 _S521;
    (&_S521)->primal_0 = _S468;
    (&_S521)->differential_0 = _S423.differential_0;
    DiffPair_float_0 _S522 = s_fwd_DistKBPolarSpline_cubic_0(&_S517, &_S518, &_S519, &_S520, &_S521);
    float2  _S523 = rt_1;
    *&((&_S523)->x) = _S522.primal_0;
    float2  _S524 = make_float2 (0.0f);
    *&((&_S524)->x) = _S522.differential_0;
    if(_S436)
    {
        theta_3 = 0.0f;
    }
    else
    {
        theta_3 = _S470;
    }
    if(_S436)
    {
        _S490 = 0.0f;
    }
    else
    {
        _S490 = _S471;
    }
    if(_S436)
    {
        _S491 = 0.0f;
    }
    else
    {
        _S491 = _S472;
    }
    if(_S436)
    {
        _S492 = 0.0f;
    }
    else
    {
        _S492 = _S473;
    }
    DiffPair_float_0 _S525;
    (&_S525)->primal_0 = theta_3;
    (&_S525)->differential_0 = 0.0f;
    DiffPair_float_0 _S526;
    (&_S526)->primal_0 = _S490;
    (&_S526)->differential_0 = 0.0f;
    DiffPair_float_0 _S527;
    (&_S527)->primal_0 = _S491;
    (&_S527)->differential_0 = 0.0f;
    DiffPair_float_0 _S528;
    (&_S528)->primal_0 = _S492;
    (&_S528)->differential_0 = 0.0f;
    DiffPair_float_0 _S529;
    (&_S529)->primal_0 = _S443;
    (&_S529)->differential_0 = _S431;
    DiffPair_float_0 _S530 = s_fwd_DistKBPolarSpline_cubic_0(&_S525, &_S526, &_S527, &_S528, &_S529);
    if(_S445)
    {
        theta_3 = 0.0f;
    }
    else
    {
        theta_3 = _S475;
    }
    if(_S445)
    {
        _S490 = 0.0f;
    }
    else
    {
        _S490 = _S476;
    }
    if(_S445)
    {
        _S491 = 0.0f;
    }
    else
    {
        _S491 = _S477;
    }
    if(_S445)
    {
        _S492 = 0.0f;
    }
    else
    {
        _S492 = _S478;
    }
    DiffPair_float_0 _S531;
    (&_S531)->primal_0 = theta_3;
    (&_S531)->differential_0 = 0.0f;
    DiffPair_float_0 _S532;
    (&_S532)->primal_0 = _S490;
    (&_S532)->differential_0 = 0.0f;
    DiffPair_float_0 _S533;
    (&_S533)->primal_0 = _S491;
    (&_S533)->differential_0 = 0.0f;
    DiffPair_float_0 _S534;
    (&_S534)->primal_0 = _S492;
    (&_S534)->differential_0 = 0.0f;
    DiffPair_float_0 _S535;
    (&_S535)->primal_0 = _S443;
    (&_S535)->differential_0 = _S431;
    DiffPair_float_0 _S536 = s_fwd_DistKBPolarSpline_cubic_0(&_S531, &_S532, &_S533, &_S534, &_S535);
    if(_S453)
    {
        theta_3 = 0.0f;
    }
    else
    {
        theta_3 = _S480;
    }
    if(_S453)
    {
        _S490 = 0.0f;
    }
    else
    {
        _S490 = _S481;
    }
    if(_S453)
    {
        _S491 = 0.0f;
    }
    else
    {
        _S491 = _S482;
    }
    if(_S453)
    {
        _S492 = 0.0f;
    }
    else
    {
        _S492 = _S483;
    }
    DiffPair_float_0 _S537;
    (&_S537)->primal_0 = theta_3;
    (&_S537)->differential_0 = 0.0f;
    DiffPair_float_0 _S538;
    (&_S538)->primal_0 = _S490;
    (&_S538)->differential_0 = 0.0f;
    DiffPair_float_0 _S539;
    (&_S539)->primal_0 = _S491;
    (&_S539)->differential_0 = 0.0f;
    DiffPair_float_0 _S540;
    (&_S540)->primal_0 = _S492;
    (&_S540)->differential_0 = 0.0f;
    DiffPair_float_0 _S541;
    (&_S541)->primal_0 = _S443;
    (&_S541)->differential_0 = _S431;
    DiffPair_float_0 _S542 = s_fwd_DistKBPolarSpline_cubic_0(&_S537, &_S538, &_S539, &_S540, &_S541);
    if(_S461)
    {
        theta_3 = 0.0f;
    }
    else
    {
        theta_3 = _S485;
    }
    if(_S461)
    {
        _S490 = 0.0f;
    }
    else
    {
        _S490 = _S486;
    }
    if(_S461)
    {
        _S491 = 0.0f;
    }
    else
    {
        _S491 = _S487;
    }
    if(_S461)
    {
        _S492 = 0.0f;
    }
    else
    {
        _S492 = _S488;
    }
    DiffPair_float_0 _S543;
    (&_S543)->primal_0 = theta_3;
    (&_S543)->differential_0 = 0.0f;
    DiffPair_float_0 _S544;
    (&_S544)->primal_0 = _S490;
    (&_S544)->differential_0 = 0.0f;
    DiffPair_float_0 _S545;
    (&_S545)->primal_0 = _S491;
    (&_S545)->differential_0 = 0.0f;
    DiffPair_float_0 _S546;
    (&_S546)->primal_0 = _S492;
    (&_S546)->differential_0 = 0.0f;
    DiffPair_float_0 _S547;
    (&_S547)->primal_0 = _S443;
    (&_S547)->differential_0 = _S431;
    DiffPair_float_0 _S548 = s_fwd_DistKBPolarSpline_cubic_0(&_S543, &_S544, &_S545, &_S546, &_S547);
    DiffPair_float_0 _S549;
    (&_S549)->primal_0 = _S530.primal_0;
    (&_S549)->differential_0 = _S530.differential_0;
    DiffPair_float_0 _S550;
    (&_S550)->primal_0 = _S536.primal_0;
    (&_S550)->differential_0 = _S536.differential_0;
    DiffPair_float_0 _S551;
    (&_S551)->primal_0 = _S542.primal_0;
    (&_S551)->differential_0 = _S542.differential_0;
    DiffPair_float_0 _S552;
    (&_S552)->primal_0 = _S548.primal_0;
    (&_S552)->differential_0 = _S548.differential_0;
    DiffPair_float_0 _S553;
    (&_S553)->primal_0 = _S468;
    (&_S553)->differential_0 = _S423.differential_0;
    DiffPair_float_0 _S554 = s_fwd_DistKBPolarSpline_cubic_0(&_S549, &_S550, &_S551, &_S552, &_S553);
    *&((&_S523)->y) = _S554.primal_0;
    *&((&_S524)->y) = _S554.differential_0;
    float _S555 = _S523.x;
    float _S556 = _S524.x;
    float _S557 = _S523.y;
    float _S558 = _S524.y;
    float2  _S559 = make_float2 (_S555 * _S426 - _S557 * _S424, _S555 * _S424 + _S557 * _S426);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S560 = { kb_1 + _S559 / make_float2 (_S423.primal_0) * _S489, s_diff_kb_0 + (make_float2 (_S556 * _S426 + _S427 * _S555 - (_S558 * _S424 + _S425 * _S557), _S556 * _S424 + _S425 * _S555 + (_S558 * _S426 + _S427 * _S557)) * make_float2 (_S423.primal_0) - _S559 * make_float2 (_S423.differential_0)) / make_float2 (_S423.primal_0 * _S423.primal_0) * _S489 };
    return _S560;
}

inline __device__ bool undistort_point_3(float2  uv_6, FixedArray<float, 58>  * dist_coeffs_3, int maxiter_3, float2  * uv_undist_3)
{
    int i_7 = int(0);
    float2  q_4 = uv_6;
    for(;;)
    {
        if(i_7 < maxiter_3)
        {
        }
        else
        {
            break;
        }
        float2  _S561 = DistKBPolarSpline_distort_0(q_4, dist_coeffs_3);
        float2  r_4 = _S561 - uv_6;
        float2  _S562 = make_float2 (1.0f, 0.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S563;
        (&_S563)->primal_0 = q_4;
        (&_S563)->differential_0 = _S562;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S564 = s_fwd_DistKBPolarSpline_distort_0(&_S563, dist_coeffs_3);
        float2  _S565 = make_float2 (0.0f, 1.0f);
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S566;
        (&_S566)->primal_0 = q_4;
        (&_S566)->differential_0 = _S565;
        DiffPair_vectorx3Cfloatx2C2x3E_0 _S567 = s_fwd_DistKBPolarSpline_distort_0(&_S566, dist_coeffs_3);
        Matrix<float, 2, 2>  _S568 = transpose_0(makeMatrix<float, 2, 2> (_S564.differential_0, _S567.differential_0));
        float inv_det_2 = 1.0f / (_S568.rows[int(0)].x * _S568.rows[int(1)].y - _S568.rows[int(0)].y * _S568.rows[int(1)].x);
        float _S569 = r_4.x;
        float _S570 = r_4.y;
        float2  q_5 = q_4 - make_float2 ((_S569 * _S568.rows[int(1)].y - _S570 * _S568.rows[int(0)].y) * inv_det_2, (- _S569 * _S568.rows[int(1)].x + _S570 * _S568.rows[int(0)].x) * inv_det_2);
        i_7 = i_7 + int(1);
        q_4 = q_5;
    }
    *uv_undist_3 = q_4;
    float2  _S571 = make_float2 (1.0f, 0.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S572;
    (&_S572)->primal_0 = q_4;
    (&_S572)->differential_0 = _S571;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S573 = s_fwd_DistKBPolarSpline_distort_0(&_S572, dist_coeffs_3);
    float2  _S574 = make_float2 (0.0f, 1.0f);
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S575;
    (&_S575)->primal_0 = q_4;
    (&_S575)->differential_0 = _S574;
    DiffPair_vectorx3Cfloatx2C2x3E_0 _S576 = s_fwd_DistKBPolarSpline_distort_0(&_S575, dist_coeffs_3);
    Matrix<float, 2, 2>  _S577 = transpose_0(makeMatrix<float, 2, 2> (_S573.differential_0, _S576.differential_0));
    float _S578 = (F32_min((determinant_0(_S577)), ((F32_min((_S577.rows[int(0)].x), (_S577.rows[int(1)].y))))));
    bool _S579;
    if(_S578 > 0.25f)
    {
        _S579 = _S578 < 4.0f;
    }
    else
    {
        _S579 = false;
    }
    if(_S579)
    {
        float2  _S580 = DistKBPolarSpline_distort_0(q_4, dist_coeffs_3);
        _S579 = (dot_1(q_4, _S580)) >= 0.0f;
    }
    else
    {
        _S579 = false;
    }
    if(_S579)
    {
        float2  _S581 = DistKBPolarSpline_distort_0(*uv_undist_3, dist_coeffs_3);
        _S579 = (length_1(_S581 - uv_6)) < 0.00999999977648258f;
    }
    else
    {
        _S579 = false;
    }
    return _S579;
}

inline __device__ float3  normalize_0(float3  x_21)
{
    return x_21 / make_float3 (length_0(x_21));
}

inline __device__ float3  unproject_raydir_0(float2  uv_7, int camera_model_0, bool is_ray_depth_0)
{
    if(camera_model_0 == int(4))
    {
        return make_float3 (0.0f, 0.0f, 1.0f);
    }
    float3  raydir_0;
    bool is_unit_0;
    if(camera_model_0 == int(1))
    {
        float theta_4 = length_1(uv_7);
        float3  _S582 = make_float3 ((uv_7 / make_float2 ((F32_max((theta_4), (1.00000001168609742e-07f)))) * make_float2 ((F32_sin((theta_4))))).x, (uv_7 / make_float2 ((F32_max((theta_4), (1.00000001168609742e-07f)))) * make_float2 ((F32_sin((theta_4))))).y, (F32_cos((theta_4))));
        is_unit_0 = true;
        raydir_0 = _S582;
    }
    else
    {
        if(camera_model_0 == int(2))
        {
            float r_5 = length_1(uv_7);
            float3  _S583 = make_float3 ((uv_7 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_5 * r_5)))))))).x, (uv_7 * make_float2 ((F32_sqrt(((F32_max((0.0f), (1.0f - 0.25f * r_5 * r_5)))))))).y, 1.0f - 0.5f * r_5 * r_5);
            is_unit_0 = true;
            raydir_0 = _S583;
        }
        else
        {
            bool _S584 = camera_model_0 == int(3);
            if(_S584)
            {
                float lon_0 = uv_7.x;
                float lat_0 = uv_7.y;
                float cl_0 = (F32_cos((lat_0)));
                raydir_0 = make_float3 (cl_0 * (F32_sin((lon_0))), (F32_sin((lat_0))), cl_0 * (F32_cos((lon_0))));
            }
            else
            {
                raydir_0 = make_float3 (uv_7.x, uv_7.y, 1.0f);
            }
            is_unit_0 = _S584;
        }
    }
    if(is_ray_depth_0)
    {
        if(is_unit_0)
        {
        }
        else
        {
            raydir_0 = normalize_0(raydir_0);
        }
    }
    else
    {
        raydir_0 = raydir_0 / make_float3 (raydir_0.z);
    }
    return raydir_0;
}

inline __device__ float3  generate_ray_d2n_none(float2  pix_pos_0, float4  intrins_0, FixedArray<float, 1>  dist_coeffs_4, int camera_model_1, bool is_ray_depth_1)
{
    float3  _S585;
    for(;;)
    {
        float2  uv_8 = (pix_pos_0 - float2 {intrins_0.z, intrins_0.w}) / float2 {intrins_0.x, intrins_0.y};
        FixedArray<float, 1>  _S586 = dist_coeffs_4;
        float2  uv_u_0;
        bool _S587 = undistort_point_0(uv_8, &_S586, int(12), &uv_u_0);
        if(!_S587)
        {
            int3  _S588 = make_int3 (int(0));
            float3  _S589 = make_float3 ((float)_S588.x, (float)_S588.y, (float)_S588.z);
            _S585 = _S589;
            break;
        }
        _S585 = unproject_raydir_0(uv_u_0, camera_model_1, is_ray_depth_1);
        break;
    }
    return _S585;
}

inline __device__ float3  depth_to_point_none(float2  pix_pos_1, float4  intrins_1, FixedArray<float, 1>  dist_coeffs_5, int camera_model_2, bool is_ray_depth_2, float depth_2)
{
    float3  _S590;
    for(;;)
    {
        float2  uv_9 = (pix_pos_1 - float2 {intrins_1.z, intrins_1.w}) / float2 {intrins_1.x, intrins_1.y};
        FixedArray<float, 1>  _S591 = dist_coeffs_5;
        float2  uv_u_1;
        bool _S592 = undistort_point_0(uv_9, &_S591, int(12), &uv_u_1);
        if(!_S592)
        {
            _S590 = make_float3 (0.0f);
            break;
        }
        if(camera_model_2 == int(4))
        {
            _S590 = make_float3 (uv_9.x, uv_9.y, depth_2);
            break;
        }
        _S590 = make_float3 (depth_2) * unproject_raydir_0(uv_u_1, camera_model_2, is_ray_depth_2);
        break;
    }
    return _S590;
}

struct s_bwd_prop_depth_to_point_Intermediates_0
{
    float2  _S593;
    bool _S594;
};

inline __device__ float s_primal_ctx_sin_0(float _S595)
{
    return (F32_sin((_S595)));
}

inline __device__ float s_primal_ctx_cos_0(float _S596)
{
    return (F32_cos((_S596)));
}

inline __device__ float s_primal_ctx_sqrt_0(float _S597)
{
    return (F32_sqrt((_S597)));
}

inline __device__ float3  s_primal_ctx_unproject_raydir_0(float2  dpuv_3, int camera_model_3, bool is_ray_depth_3)
{
    bool _S598 = camera_model_3 == int(4);
    float3  raydir_1;
    if(_S598)
    {
        raydir_1 = make_float3 (0.0f, 0.0f, 1.0f);
    }
    bool _S599 = !_S598;
    if(_S599)
    {
        bool is_unit_1;
        if(camera_model_3 == int(1))
        {
            float _S600 = length_1(dpuv_3);
            float3  _S601 = make_float3 ((dpuv_3 / make_float2 ((F32_max((_S600), (1.00000001168609742e-07f)))) * make_float2 (s_primal_ctx_sin_0(_S600))).x, (dpuv_3 / make_float2 ((F32_max((_S600), (1.00000001168609742e-07f)))) * make_float2 (s_primal_ctx_sin_0(_S600))).y, s_primal_ctx_cos_0(_S600));
            is_unit_1 = true;
            raydir_1 = _S601;
        }
        else
        {
            if(camera_model_3 == int(2))
            {
                float _S602 = length_1(dpuv_3);
                float3  _S603 = make_float3 ((dpuv_3 * make_float2 (s_primal_ctx_sqrt_0((F32_max((0.0f), (1.0f - 0.25f * _S602 * _S602)))))).x, (dpuv_3 * make_float2 (s_primal_ctx_sqrt_0((F32_max((0.0f), (1.0f - 0.25f * _S602 * _S602)))))).y, 1.0f - 0.5f * _S602 * _S602);
                is_unit_1 = true;
                raydir_1 = _S603;
            }
            else
            {
                bool _S604 = camera_model_3 == int(3);
                if(_S604)
                {
                    float lon_1 = dpuv_3.x;
                    float lat_1 = dpuv_3.y;
                    float _S605 = s_primal_ctx_cos_0(lat_1);
                    raydir_1 = make_float3 (_S605 * s_primal_ctx_sin_0(lon_1), s_primal_ctx_sin_0(lat_1), _S605 * s_primal_ctx_cos_0(lon_1));
                }
                else
                {
                    raydir_1 = make_float3 (dpuv_3.x, dpuv_3.y, 1.0f);
                }
                is_unit_1 = _S604;
            }
        }
        if(is_ray_depth_3)
        {
            if(is_unit_1)
            {
            }
            else
            {
                raydir_1 = normalize_0(raydir_1);
            }
        }
        else
        {
            raydir_1 = raydir_1 / make_float3 (raydir_1.z);
        }
    }
    return raydir_1;
}

inline __device__ float depth_to_point_vjp_none(float2  pix_pos_2, float4  intrins_2, FixedArray<float, 1>  dist_coeffs_6, int camera_model_4, bool is_ray_depth_4, float depth_3, float3  v_point_0)
{
    float2  _S606 = make_float2 (0.0f);
    s_bwd_prop_depth_to_point_Intermediates_0 _S607;
    (&_S607)->_S593 = _S606;
    (&_S607)->_S594 = false;
    float2  uv_10 = (pix_pos_2 - float2 {intrins_2.z, intrins_2.w}) / float2 {intrins_2.x, intrins_2.y};
    float2  _S608 = _S606;
    FixedArray<float, 1>  _S609 = dist_coeffs_6;
    bool _S610 = undistort_point_0(uv_10, &_S609, int(12), &_S608);
    (&_S607)->_S593 = _S608;
    (&_S607)->_S594 = _S610;
    s_bwd_prop_depth_to_point_Intermediates_0 _S611 = _S607;
    float3  _S612 = make_float3 (0.0f);
    bool _S613 = !!_S607._S594;
    bool _runFlag_3;
    bool _S614;
    float3  _S615;
    if(_S613)
    {
        bool _S616 = camera_model_4 == int(4);
        if(_S616)
        {
            _runFlag_3 = false;
        }
        else
        {
            _runFlag_3 = _S613;
        }
        if(_runFlag_3)
        {
            _S615 = s_primal_ctx_unproject_raydir_0(_S611._S593, camera_model_4, is_ray_depth_4);
        }
        else
        {
            _S615 = _S612;
        }
        _S614 = _S616;
    }
    else
    {
        _runFlag_3 = false;
        _S615 = _S612;
        _S614 = false;
    }
    float _S617;
    if(_S613)
    {
        float3  _S618;
        if(_runFlag_3)
        {
            float3  _S619 = _S615 * v_point_0;
            _S615 = _S612;
            _S618 = _S619;
        }
        else
        {
            _S615 = v_point_0;
            _S618 = _S612;
        }
        if(_S614)
        {
            _S617 = _S615.z;
        }
        else
        {
            _S617 = 0.0f;
        }
        _S615 = _S618;
    }
    else
    {
        _S615 = _S612;
        _S617 = 0.0f;
    }
    return _S615.x + _S615.y + _S615.z + _S617;
}

inline __device__ float3  depth_to_normal_none(float2  pix_center_0, float4  intrins_3, FixedArray<float, 1>  dist_coeffs_7, int camera_model_5, bool is_ray_depth_5, float4  depths_0)
{
    float3  normal_2;
    for(;;)
    {
        bool _S620;
        if((depths_0.x) == 0.0f)
        {
            _S620 = true;
        }
        else
        {
            _S620 = (depths_0.y) == 0.0f;
        }
        if(_S620)
        {
            _S620 = true;
        }
        else
        {
            _S620 = (depths_0.z) == 0.0f;
        }
        if(_S620)
        {
            _S620 = true;
        }
        else
        {
            _S620 = (depths_0.w) == 0.0f;
        }
        if(_S620)
        {
            normal_2 = make_float3 (0.0f);
            break;
        }
        float3  * _S621;
        float3  * _S622;
        float3  * _S623;
        float3  * _S624;
        int _S625;
        FixedArray<float3 , 4>  points_2;
        for(;;)
        {
            float2  _S626 = float2 {intrins_3.z, intrins_3.w};
            float2  _S627 = float2 {intrins_3.x, intrins_3.y};
            float2  uv_11 = (pix_center_0 + make_float2 (-1.0f, -0.0f) - _S626) / _S627;
            FixedArray<float, 1>  _S628 = dist_coeffs_7;
            float2  uv_u_2;
            bool _S629 = undistort_point_0(uv_11, &_S628, int(12), &uv_u_2);
            if(!_S629)
            {
                float3  _S630 = make_float3 (0.0f);
                _S625 = int(0);
                _S624 = nullptr;
                _S623 = nullptr;
                _S622 = nullptr;
                _S621 = nullptr;
                normal_2 = _S630;
                break;
            }
            points_2[int(0)] = make_float3 (depths_0.x) * unproject_raydir_0(uv_u_2, camera_model_5, is_ray_depth_5);
            for(;;)
            {
                float2  uv_12 = (pix_center_0 + make_float2 (1.0f, -0.0f) - _S626) / _S627;
                FixedArray<float, 1>  _S631 = dist_coeffs_7;
                float2  uv_u_3;
                bool _S632 = undistort_point_0(uv_12, &_S631, int(12), &uv_u_3);
                if(!_S632)
                {
                    float3  _S633 = make_float3 (0.0f);
                    _S625 = int(0);
                    _S624 = nullptr;
                    normal_2 = _S633;
                    break;
                }
                points_2[int(1)] = make_float3 (depths_0.y) * unproject_raydir_0(uv_u_3, camera_model_5, is_ray_depth_5);
                _S625 = int(2);
                _S624 = &points_2[int(1)];
                break;
            }
            if(_S625 != int(2))
            {
                _S623 = &points_2[int(0)];
                _S622 = nullptr;
                _S621 = nullptr;
                break;
            }
            float2  uv_13 = (pix_center_0 + make_float2 (0.0f, -1.0f) - _S626) / _S627;
            FixedArray<float, 1>  _S634 = dist_coeffs_7;
            float2  uv_u_4;
            bool _S635 = undistort_point_0(uv_13, &_S634, int(12), &uv_u_4);
            if(!_S635)
            {
                float3  _S636 = make_float3 (0.0f);
                _S625 = int(0);
                _S623 = &points_2[int(0)];
                _S622 = nullptr;
                _S621 = nullptr;
                normal_2 = _S636;
                break;
            }
            points_2[int(2)] = make_float3 (depths_0.z) * unproject_raydir_0(uv_u_4, camera_model_5, is_ray_depth_5);
            for(;;)
            {
                float2  uv_14 = (pix_center_0 + make_float2 (0.0f, 1.0f) - _S626) / _S627;
                FixedArray<float, 1>  _S637 = dist_coeffs_7;
                float2  uv_u_5;
                bool _S638 = undistort_point_0(uv_14, &_S637, int(12), &uv_u_5);
                if(!_S638)
                {
                    float3  _S639 = make_float3 (0.0f);
                    _S625 = int(0);
                    _S623 = nullptr;
                    normal_2 = _S639;
                    break;
                }
                points_2[int(3)] = make_float3 (depths_0.w) * unproject_raydir_0(uv_u_5, camera_model_5, is_ray_depth_5);
                _S625 = int(2);
                _S623 = &points_2[int(3)];
                break;
            }
            if(_S625 != int(2))
            {
                float3  * _S640 = _S623;
                _S623 = &points_2[int(0)];
                _S622 = _S640;
                _S621 = &points_2[int(2)];
                break;
            }
            float3  * _S641 = _S623;
            _S625 = int(1);
            _S623 = &points_2[int(0)];
            _S622 = _S641;
            _S621 = &points_2[int(2)];
            break;
        }
        if(_S625 != int(1))
        {
            break;
        }
        float3  normal_3 = cross_0(*_S624 - *_S623, - (*_S622 - *_S621));
        if((dot_0(normal_3, normal_3)) != 0.0f)
        {
            normal_2 = normal_3 / make_float3 (length_0(normal_3));
        }
        else
        {
            normal_2 = normal_3;
        }
        break;
    }
    return normal_2;
}

struct s_bwd_prop_depth_to_normal_Intermediates_0
{
    float2  _S642;
    bool _S643;
    float2  _S644;
    bool _S645;
    float2  _S646;
    bool _S647;
    float2  _S648;
    bool _S649;
};

inline __device__ void depth_to_normal_vjp_none(float2  pix_center_1, float4  intrins_4, FixedArray<float, 1>  dist_coeffs_8, int camera_model_6, bool is_ray_depth_6, float4  depths_1, float3  v_normal_1, float4  * v_depths_0)
{
    float2  _S650 = make_float2 (0.0f);
    s_bwd_prop_depth_to_normal_Intermediates_0 _S651;
    (&_S651)->_S642 = _S650;
    (&_S651)->_S643 = false;
    (&_S651)->_S644 = _S650;
    (&_S651)->_S645 = false;
    (&_S651)->_S646 = _S650;
    (&_S651)->_S647 = false;
    (&_S651)->_S648 = _S650;
    (&_S651)->_S649 = false;
    (&_S651)->_S642 = _S650;
    (&_S651)->_S643 = false;
    (&_S651)->_S644 = _S650;
    (&_S651)->_S645 = false;
    (&_S651)->_S646 = _S650;
    (&_S651)->_S647 = false;
    (&_S651)->_S648 = _S650;
    (&_S651)->_S649 = false;
    bool _S652 = (depths_1.x) == 0.0f;
    bool _runFlag_4;
    if(_S652)
    {
        _runFlag_4 = true;
    }
    else
    {
        _runFlag_4 = (depths_1.y) == 0.0f;
    }
    if(_runFlag_4)
    {
        _runFlag_4 = true;
    }
    else
    {
        _runFlag_4 = (depths_1.z) == 0.0f;
    }
    if(_runFlag_4)
    {
        _runFlag_4 = true;
    }
    else
    {
        _runFlag_4 = (depths_1.w) == 0.0f;
    }
    int _S653;
    if(!_runFlag_4)
    {
        float2  _S654 = float2 {intrins_4.z, intrins_4.w};
        float2  _S655 = float2 {intrins_4.x, intrins_4.y};
        float2  uv_15 = (pix_center_1 + make_float2 (-1.0f, -0.0f) - _S654) / _S655;
        float2  _S656 = _S650;
        FixedArray<float, 1>  _S657 = dist_coeffs_8;
        bool _S658 = undistort_point_0(uv_15, &_S657, int(12), &_S656);
        (&_S651)->_S642 = _S656;
        (&_S651)->_S643 = _S658;
        bool _S659 = !!_S658;
        if(_S659)
        {
            float2  uv_16 = (pix_center_1 + make_float2 (1.0f, -0.0f) - _S654) / _S655;
            float2  _S660 = _S650;
            FixedArray<float, 1>  _S661 = dist_coeffs_8;
            bool _S662 = undistort_point_0(uv_16, &_S661, int(12), &_S660);
            (&_S651)->_S644 = _S660;
            (&_S651)->_S645 = _S662;
            if(!!_S662)
            {
                _S653 = int(2);
            }
            else
            {
                _S653 = int(0);
            }
            if(_S653 != int(2))
            {
                _runFlag_4 = false;
            }
            else
            {
                _runFlag_4 = _S659;
            }
            if(_runFlag_4)
            {
                float2  uv_17 = (pix_center_1 + make_float2 (0.0f, -1.0f) - _S654) / _S655;
                float2  _S663 = _S650;
                FixedArray<float, 1>  _S664 = dist_coeffs_8;
                bool _S665 = undistort_point_0(uv_17, &_S664, int(12), &_S663);
                (&_S651)->_S646 = _S663;
                (&_S651)->_S647 = _S665;
                if(!_S665)
                {
                    _runFlag_4 = false;
                }
                if(_runFlag_4)
                {
                    float2  uv_18 = (pix_center_1 + make_float2 (0.0f, 1.0f) - _S654) / _S655;
                    float2  _S666 = _S650;
                    FixedArray<float, 1>  _S667 = dist_coeffs_8;
                    bool _S668 = undistort_point_0(uv_18, &_S667, int(12), &_S666);
                    (&_S651)->_S648 = _S666;
                    (&_S651)->_S649 = _S668;
                }
            }
        }
    }
    s_bwd_prop_depth_to_normal_Intermediates_0 _S669 = _S651;
    float3  _S670 = make_float3 (0.0f);
    if(_S652)
    {
        _runFlag_4 = true;
    }
    else
    {
        _runFlag_4 = (depths_1.y) == 0.0f;
    }
    if(_runFlag_4)
    {
        _runFlag_4 = true;
    }
    else
    {
        _runFlag_4 = (depths_1.z) == 0.0f;
    }
    if(_runFlag_4)
    {
        _runFlag_4 = true;
    }
    else
    {
        _runFlag_4 = (depths_1.w) == 0.0f;
    }
    bool _S671 = !_runFlag_4;
    bool _runFlag_5;
    bool _runFlag_6;
    bool _S672;
    bool _runFlag_7;
    bool _S673;
    bool _S674;
    FixedArray<float3 , 4>  points_3;
    float3  _S675;
    float3  _S676;
    float3  _S677;
    float3  _S678;
    float3  _S679;
    float3  _S680;
    float3  _S681;
    float3  _S682;
    float3  _S683;
    if(_S671)
    {
        bool _S684 = !!_S669._S643;
        if(_S684)
        {
            float3  _S685 = s_primal_ctx_unproject_raydir_0(_S669._S642, camera_model_6, is_ray_depth_6);
            float3  _S686 = make_float3 (depths_1.x) * _S685;
            bool _S687 = !!_S669._S645;
            if(_S687)
            {
                float3  _S688 = s_primal_ctx_unproject_raydir_0(_S669._S644, camera_model_6, is_ray_depth_6);
                float3  _S689 = make_float3 (depths_1.y) * _S688;
                _S653 = int(2);
                points_3[int(0)] = _S686;
                points_3[int(1)] = _S689;
                points_3[int(2)] = _S670;
                points_3[int(3)] = _S670;
                _S675 = _S688;
            }
            else
            {
                _S653 = int(0);
                points_3[int(0)] = _S686;
                points_3[int(1)] = _S670;
                points_3[int(2)] = _S670;
                points_3[int(3)] = _S670;
                _S675 = _S670;
            }
            if(_S653 != int(2))
            {
                _runFlag_4 = false;
            }
            else
            {
                _runFlag_4 = _S684;
                _S653 = int(0);
            }
            if(_runFlag_4)
            {
                if(!_S669._S647)
                {
                    _runFlag_5 = false;
                    _S653 = int(0);
                }
                else
                {
                    _runFlag_5 = _runFlag_4;
                }
                if(_runFlag_5)
                {
                    float3  _S690 = s_primal_ctx_unproject_raydir_0(_S669._S646, camera_model_6, is_ray_depth_6);
                    points_3[int(2)] = make_float3 (depths_1.z) * _S690;
                    bool _S691 = !!_S669._S649;
                    int _S692;
                    if(_S691)
                    {
                        float3  _S693 = s_primal_ctx_unproject_raydir_0(_S669._S648, camera_model_6, is_ray_depth_6);
                        points_3[int(3)] = make_float3 (depths_1.w) * _S693;
                        _S692 = int(2);
                        _S676 = _S693;
                    }
                    else
                    {
                        _S692 = int(0);
                        _S676 = _S670;
                    }
                    if(_S692 != int(2))
                    {
                        _runFlag_6 = false;
                        _S653 = _S692;
                    }
                    else
                    {
                        _runFlag_6 = _runFlag_5;
                    }
                    if(_runFlag_6)
                    {
                        _S653 = int(1);
                    }
                    _runFlag_6 = _S691;
                    _S677 = _S690;
                }
                else
                {
                    _runFlag_6 = false;
                    _S676 = _S670;
                    _S677 = _S670;
                }
            }
            else
            {
                _runFlag_5 = false;
                _runFlag_6 = false;
                _S676 = _S670;
                _S677 = _S670;
            }
            float3  _S694 = _S675;
            _S675 = _S676;
            _S676 = _S677;
            _S672 = _S687;
            _S677 = _S694;
            _S678 = _S685;
        }
        else
        {
            _S653 = int(0);
            points_3[int(0)] = _S670;
            points_3[int(1)] = _S670;
            points_3[int(2)] = _S670;
            points_3[int(3)] = _S670;
            _runFlag_4 = false;
            _runFlag_5 = false;
            _runFlag_6 = false;
            _S675 = _S670;
            _S676 = _S670;
            _S672 = false;
            _S677 = _S670;
            _S678 = _S670;
        }
        if(_S653 != int(1))
        {
            _runFlag_7 = false;
        }
        else
        {
            _runFlag_7 = _S671;
        }
        if(_runFlag_7)
        {
            float3  dx_1 = points_3[int(1)] - points_3[int(0)];
            float3  _S695 = - (points_3[int(3)] - points_3[int(2)]);
            float3  _S696 = s_primal_ctx_cross_0(dx_1, _S695);
            bool _S697 = (s_primal_ctx_dot_0(_S696, _S696)) != 0.0f;
            if(_S697)
            {
                float _S698 = length_0(_S696);
                float3  _S699 = make_float3 (_S698);
                _S679 = make_float3 (_S698 * _S698);
                _S680 = _S699;
            }
            else
            {
                _S679 = _S670;
                _S680 = _S670;
            }
            float3  _S700 = _S680;
            _S673 = _S697;
            _S680 = _S696;
            _S681 = _S700;
            _S682 = dx_1;
            _S683 = _S695;
        }
        else
        {
            _S673 = false;
            _S679 = _S670;
            _S680 = _S670;
            _S681 = _S670;
            _S682 = _S670;
            _S683 = _S670;
        }
        bool _S701 = _runFlag_4;
        bool _S702 = _runFlag_5;
        bool _S703 = _runFlag_6;
        float3  _S704 = _S675;
        float3  _S705 = _S676;
        bool _S706 = _S672;
        float3  _S707 = _S677;
        float3  _S708 = _S678;
        _runFlag_4 = _runFlag_7;
        _runFlag_5 = _S673;
        _S675 = _S679;
        _S676 = _S680;
        _S677 = _S681;
        _S678 = _S682;
        _S679 = _S683;
        _runFlag_6 = _S684;
        _S672 = _S701;
        _runFlag_7 = _S702;
        _S673 = _S703;
        _S680 = _S704;
        _S681 = _S705;
        _S674 = _S706;
        _S682 = _S707;
        _S683 = _S708;
    }
    else
    {
        _runFlag_4 = false;
        _runFlag_5 = false;
        _S675 = _S670;
        _S676 = _S670;
        _S677 = _S670;
        _S678 = _S670;
        _S679 = _S670;
        _runFlag_6 = false;
        _S672 = false;
        _runFlag_7 = false;
        _S673 = false;
        _S680 = _S670;
        _S681 = _S670;
        _S674 = false;
        _S682 = _S670;
        _S683 = _S670;
    }
    float4  _S709 = make_float4 (0.0f);
    float4  _S710;
    if(_S671)
    {
        if(_runFlag_4)
        {
            if(_runFlag_5)
            {
                float3  _S711 = v_normal_1 / _S675;
                float3  _S712 = _S676 * - _S711;
                float3  _S713 = _S677 * _S711;
                float _S714 = _S712.x + _S712.y + _S712.z;
                DiffPair_vectorx3Cfloatx2C3x3E_0 _S715;
                (&_S715)->primal_0 = _S676;
                (&_S715)->differential_0 = _S670;
                s_bwd_length_impl_0(&_S715, _S714);
                _S675 = _S713 + _S715.differential_0;
            }
            else
            {
                _S675 = v_normal_1;
            }
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S716;
            (&_S716)->primal_0 = _S676;
            (&_S716)->differential_0 = _S670;
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S717;
            (&_S717)->primal_0 = _S676;
            (&_S717)->differential_0 = _S670;
            s_bwd_prop_dot_0(&_S716, &_S717, 0.0f);
            float3  _S718 = _S717.differential_0 + _S716.differential_0 + _S675;
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S719;
            (&_S719)->primal_0 = _S678;
            (&_S719)->differential_0 = _S670;
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S720;
            (&_S720)->primal_0 = _S679;
            (&_S720)->differential_0 = _S670;
            s_bwd_prop_cross_0(&_S719, &_S720, _S718);
            float3  s_diff_dy_T_1 = - _S720.differential_0;
            float3  _S721 = - s_diff_dy_T_1;
            float3  _S722 = - _S719.differential_0;
            FixedArray<float3 , 4>  _S723;
            _S723[int(0)] = _S670;
            _S723[int(1)] = _S670;
            _S723[int(2)] = _S670;
            _S723[int(3)] = _S670;
            _S723[int(2)] = _S721;
            _S723[int(3)] = s_diff_dy_T_1;
            _S723[int(0)] = _S722;
            _S723[int(1)] = _S719.differential_0;
            points_3[int(0)] = _S723[int(0)];
            points_3[int(1)] = _S723[int(1)];
            points_3[int(2)] = _S723[int(2)];
            points_3[int(3)] = _S723[int(3)];
        }
        else
        {
            points_3[int(0)] = _S670;
            points_3[int(1)] = _S670;
            points_3[int(2)] = _S670;
            points_3[int(3)] = _S670;
        }
        if(_runFlag_6)
        {
            if(_S672)
            {
                if(_runFlag_7)
                {
                    FixedArray<float3 , 4>  _S724 = points_3;
                    FixedArray<float3 , 4>  _S725 = points_3;
                    FixedArray<float3 , 4>  _S726 = points_3;
                    FixedArray<float3 , 4>  _S727 = points_3;
                    if(_S673)
                    {
                        float3  _S728 = _S680 * _S727[int(3)];
                        float _S729 = _S728.x + _S728.y + _S728.z;
                        float4  _S730 = _S709;
                        *&((&_S730)->w) = _S729;
                        points_3[int(0)] = _S724[int(0)];
                        points_3[int(1)] = _S725[int(1)];
                        points_3[int(2)] = _S726[int(2)];
                        points_3[int(3)] = _S670;
                        _S710 = _S730;
                    }
                    else
                    {
                        points_3[int(0)] = _S724[int(0)];
                        points_3[int(1)] = _S725[int(1)];
                        points_3[int(2)] = _S726[int(2)];
                        points_3[int(3)] = _S727[int(3)];
                        _S710 = _S709;
                    }
                    float3  _S731 = _S681 * points_3[int(2)];
                    float _S732 = _S731.x + _S731.y + _S731.z;
                    FixedArray<float3 , 4>  _S733 = points_3;
                    FixedArray<float3 , 4>  _S734 = points_3;
                    float4  _S735 = _S709;
                    *&((&_S735)->z) = _S732;
                    float4  _S736 = _S710 + _S735;
                    points_3[int(0)] = points_3[int(0)];
                    points_3[int(1)] = _S733[int(1)];
                    points_3[int(2)] = _S670;
                    points_3[int(3)] = _S734[int(3)];
                    _S710 = _S736;
                }
                else
                {
                    FixedArray<float3 , 4>  _S737 = points_3;
                    FixedArray<float3 , 4>  _S738 = points_3;
                    FixedArray<float3 , 4>  _S739 = points_3;
                    points_3[int(0)] = points_3[int(0)];
                    points_3[int(1)] = _S737[int(1)];
                    points_3[int(2)] = _S738[int(2)];
                    points_3[int(3)] = _S739[int(3)];
                    _S710 = _S709;
                }
            }
            else
            {
                FixedArray<float3 , 4>  _S740 = points_3;
                FixedArray<float3 , 4>  _S741 = points_3;
                FixedArray<float3 , 4>  _S742 = points_3;
                points_3[int(0)] = points_3[int(0)];
                points_3[int(1)] = _S740[int(1)];
                points_3[int(2)] = _S741[int(2)];
                points_3[int(3)] = _S742[int(3)];
                _S710 = _S709;
            }
            if(_S674)
            {
                FixedArray<float3 , 4>  _S743 = points_3;
                float3  _S744 = _S682 * points_3[int(1)];
                float _S745 = _S744.x + _S744.y + _S744.z;
                float4  _S746 = _S709;
                *&((&_S746)->y) = _S745;
                float4  _S747 = _S710 + _S746;
                points_3[int(0)] = _S670;
                points_3[int(1)] = _S670;
                points_3[int(2)] = _S670;
                points_3[int(3)] = _S670;
                _S675 = _S743[int(0)];
                _S710 = _S747;
            }
            else
            {
                FixedArray<float3 , 4>  _S748 = points_3;
                FixedArray<float3 , 4>  _S749 = points_3;
                FixedArray<float3 , 4>  _S750 = points_3;
                points_3[int(0)] = points_3[int(0)];
                points_3[int(1)] = _S748[int(1)];
                points_3[int(2)] = _S749[int(2)];
                points_3[int(3)] = _S750[int(3)];
                _S675 = _S670;
            }
            float3  _S751 = _S683 * (points_3[int(0)] + _S675);
            float _S752 = _S751.x + _S751.y + _S751.z;
            float4  _S753 = _S709;
            *&((&_S753)->x) = _S752;
            _S710 = _S710 + _S753;
        }
        else
        {
            _S710 = _S709;
        }
    }
    else
    {
        _S710 = _S709;
    }
    *v_depths_0 = _S710;
    return;
}

inline __device__ float ray_depth_to_linear_depth_factor_none(float2  pix_center_2, float4  intrins_5, FixedArray<float, 1>  dist_coeffs_9, int camera_model_7)
{
    float _S754;
    for(;;)
    {
        float2  uv_19 = (pix_center_2 - float2 {intrins_5.z, intrins_5.w}) / float2 {intrins_5.x, intrins_5.y};
        FixedArray<float, 1>  _S755 = dist_coeffs_9;
        float2  uv_u_6;
        bool _S756 = undistort_point_0(uv_19, &_S755, int(12), &uv_u_6);
        if(!_S756)
        {
            _S754 = 0.0f;
            break;
        }
        float3  raydir_2 = unproject_raydir_0(uv_u_6, camera_model_7, false);
        _S754 = float((F32_sign((raydir_2.z)))) / length_0(raydir_2);
        break;
    }
    return _S754;
}

inline __device__ float depth_normal_loss_none(float2  pix_center_3, float4  intrins_6, FixedArray<float, 1>  dist_coeffs_10, int camera_model_8, bool is_ray_depth_7, float4  depths_2, float3  gt_normal_0)
{
    float _S757;
    for(;;)
    {
        float3  _S758;
        float3  * _S759;
        float3  * _S760;
        float3  * _S761;
        float3  * _S762;
        int _S763;
        FixedArray<float3 , 5>  points_4;
        for(;;)
        {
            float2  _S764 = float2 {intrins_6.z, intrins_6.w};
            float2  _S765 = float2 {intrins_6.x, intrins_6.y};
            float2  uv_20 = (pix_center_3 + make_float2 (-1.0f, -0.0f) - _S764) / _S765;
            FixedArray<float, 1>  _S766 = dist_coeffs_10;
            float2  uv_u_7;
            bool _S767 = undistort_point_0(uv_20, &_S766, int(12), &uv_u_7);
            float3  _S768 = make_float3 (0.0f);
            if(!_S767)
            {
                _S763 = int(0);
                _S762 = nullptr;
                _S761 = nullptr;
                _S760 = nullptr;
                _S759 = nullptr;
                _S758 = _S768;
                break;
            }
            float3  raydir_3 = unproject_raydir_0(uv_u_7, camera_model_8, is_ray_depth_7);
            points_4[int(0)] = make_float3 (depths_2.x) * raydir_3;
            float2  uv_21 = (pix_center_3 + make_float2 (1.0f, -0.0f) - _S764) / _S765;
            FixedArray<float, 1>  _S769 = dist_coeffs_10;
            float2  uv_u_8;
            bool _S770 = undistort_point_0(uv_21, &_S769, int(12), &uv_u_8);
            if(!_S770)
            {
                _S763 = int(0);
                _S762 = nullptr;
                _S761 = &points_4[int(0)];
                _S760 = nullptr;
                _S759 = nullptr;
                _S758 = _S768;
                break;
            }
            float3  raydir_4 = unproject_raydir_0(uv_u_8, camera_model_8, is_ray_depth_7);
            points_4[int(1)] = make_float3 (depths_2.y) * raydir_4;
            float2  uv_22 = (pix_center_3 + make_float2 (0.0f, -1.0f) - _S764) / _S765;
            FixedArray<float, 1>  _S771 = dist_coeffs_10;
            float2  uv_u_9;
            bool _S772 = undistort_point_0(uv_22, &_S771, int(12), &uv_u_9);
            if(!_S772)
            {
                _S763 = int(0);
                _S762 = &points_4[int(1)];
                _S761 = &points_4[int(0)];
                _S760 = nullptr;
                _S759 = nullptr;
                _S758 = _S768;
                break;
            }
            float3  raydir_5 = unproject_raydir_0(uv_u_9, camera_model_8, is_ray_depth_7);
            points_4[int(2)] = make_float3 (depths_2.z) * raydir_5;
            float2  uv_23 = (pix_center_3 + make_float2 (0.0f, 1.0f) - _S764) / _S765;
            FixedArray<float, 1>  _S773 = dist_coeffs_10;
            float2  uv_u_10;
            bool _S774 = undistort_point_0(uv_23, &_S773, int(12), &uv_u_10);
            if(!_S774)
            {
                _S763 = int(0);
                _S762 = &points_4[int(1)];
                _S761 = &points_4[int(0)];
                _S760 = nullptr;
                _S759 = &points_4[int(2)];
                _S758 = _S768;
                break;
            }
            float3  raydir_6 = unproject_raydir_0(uv_u_10, camera_model_8, is_ray_depth_7);
            points_4[int(3)] = make_float3 (depths_2.w) * raydir_6;
            float2  uv_24 = (pix_center_3 + make_float2 (0.0f) * make_float2 (0.0f, 3.0f) - _S764) / _S765;
            FixedArray<float, 1>  _S775 = dist_coeffs_10;
            float2  uv_u_11;
            bool _S776 = undistort_point_0(uv_24, &_S775, int(12), &uv_u_11);
            if(!_S776)
            {
                _S763 = int(0);
                _S762 = &points_4[int(1)];
                _S761 = &points_4[int(0)];
                _S760 = &points_4[int(3)];
                _S759 = &points_4[int(2)];
                _S758 = _S768;
                break;
            }
            float3  raydir_7 = unproject_raydir_0(uv_u_11, camera_model_8, is_ray_depth_7);
            _S763 = int(1);
            _S762 = &points_4[int(1)];
            _S761 = &points_4[int(0)];
            _S760 = &points_4[int(3)];
            _S759 = &points_4[int(2)];
            _S758 = raydir_7;
            break;
        }
        if(_S763 != int(1))
        {
            _S757 = 0.0f;
            break;
        }
        float3  normal_4 = cross_0(*_S762 - *_S761, - (*_S760 - *_S759));
        float3  normal_5;
        if((dot_0(normal_4, normal_4)) != 0.0f)
        {
            normal_5 = normalize_0(normal_4);
        }
        else
        {
            normal_5 = normal_4;
        }
        float3  _S777;
        if((dot_0(gt_normal_0, gt_normal_0)) != 0.0f)
        {
            _S777 = normalize_0(gt_normal_0);
        }
        else
        {
            _S777 = gt_normal_0;
        }
        _S757 = (1.0f - dot_0(normal_5, _S777) + 0.00100000004749745f) / ((F32_max((dot_0(normal_5, - normalize_0(_S758))), (0.0f))) + 0.00100000004749745f);
        break;
    }
    return _S757;
}

struct s_bwd_prop_depth_normal_loss_Intermediates_0
{
    float2  _S778;
    bool _S779;
    float2  _S780;
    bool _S781;
    float2  _S782;
    bool _S783;
    float2  _S784;
    bool _S785;
    float2  _S786;
    bool _S787;
};

inline __device__ void s_bwd_prop_normalize_impl_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * dpx_18, float3  _s_dOut_9)
{
    float _S788 = length_0((*dpx_18).primal_0);
    float3  _S789 = (*dpx_18).primal_0 * _s_dOut_9;
    float3  _S790 = make_float3 (1.0f / _S788) * _s_dOut_9;
    float _S791 = - ((_S789.x + _S789.y + _S789.z) / (_S788 * _S788));
    float3  _S792 = make_float3 (0.0f);
    DiffPair_vectorx3Cfloatx2C3x3E_0 _S793;
    (&_S793)->primal_0 = (*dpx_18).primal_0;
    (&_S793)->differential_0 = _S792;
    s_bwd_length_impl_0(&_S793, _S791);
    float3  _S794 = _S790 + _S793.differential_0;
    dpx_18->primal_0 = (*dpx_18).primal_0;
    dpx_18->differential_0 = _S794;
    return;
}

inline __device__ void s_bwd_normalize_impl_0(DiffPair_vectorx3Cfloatx2C3x3E_0 * _S795, float3  _S796)
{
    s_bwd_prop_normalize_impl_0(_S795, _S796);
    return;
}

inline __device__ void depth_normal_loss_vjp_none(float2  pix_center_4, float4  intrins_7, FixedArray<float, 1>  dist_coeffs_11, int camera_model_9, bool is_ray_depth_8, float4  depths_3, float3  gt_normal_1, float v_loss_0, float4  * v_depths_1, float3  * v_gt_normal_0)
{
    float2  _S797 = make_float2 (0.0f);
    s_bwd_prop_depth_normal_loss_Intermediates_0 _S798;
    (&_S798)->_S778 = _S797;
    (&_S798)->_S779 = false;
    (&_S798)->_S780 = _S797;
    (&_S798)->_S781 = false;
    (&_S798)->_S782 = _S797;
    (&_S798)->_S783 = false;
    (&_S798)->_S784 = _S797;
    (&_S798)->_S785 = false;
    (&_S798)->_S786 = _S797;
    (&_S798)->_S787 = false;
    (&_S798)->_S780 = _S797;
    (&_S798)->_S781 = false;
    (&_S798)->_S782 = _S797;
    (&_S798)->_S783 = false;
    (&_S798)->_S784 = _S797;
    (&_S798)->_S785 = false;
    (&_S798)->_S786 = _S797;
    (&_S798)->_S787 = false;
    float2  _S799 = float2 {intrins_7.z, intrins_7.w};
    float2  _S800 = float2 {intrins_7.x, intrins_7.y};
    float2  uv_25 = (pix_center_4 + make_float2 (-1.0f, -0.0f) - _S799) / _S800;
    float2  _S801 = _S797;
    FixedArray<float, 1>  _S802 = dist_coeffs_11;
    bool _S803 = undistort_point_0(uv_25, &_S802, int(12), &_S801);
    (&_S798)->_S778 = _S801;
    (&_S798)->_S779 = _S803;
    bool _S804 = !!_S803;
    bool _runFlag_8;
    if(_S804)
    {
        float2  uv_26 = (pix_center_4 + make_float2 (1.0f, -0.0f) - _S799) / _S800;
        float2  _S805 = _S797;
        FixedArray<float, 1>  _S806 = dist_coeffs_11;
        bool _S807 = undistort_point_0(uv_26, &_S806, int(12), &_S805);
        (&_S798)->_S780 = _S805;
        (&_S798)->_S781 = _S807;
        if(!_S807)
        {
            _runFlag_8 = false;
        }
        else
        {
            _runFlag_8 = _S804;
        }
        if(_runFlag_8)
        {
            float2  uv_27 = (pix_center_4 + make_float2 (0.0f, -1.0f) - _S799) / _S800;
            float2  _S808 = _S797;
            FixedArray<float, 1>  _S809 = dist_coeffs_11;
            bool _S810 = undistort_point_0(uv_27, &_S809, int(12), &_S808);
            (&_S798)->_S782 = _S808;
            (&_S798)->_S783 = _S810;
            if(!_S810)
            {
                _runFlag_8 = false;
            }
            if(_runFlag_8)
            {
                float2  uv_28 = (pix_center_4 + make_float2 (0.0f, 1.0f) - _S799) / _S800;
                float2  _S811 = _S797;
                FixedArray<float, 1>  _S812 = dist_coeffs_11;
                bool _S813 = undistort_point_0(uv_28, &_S812, int(12), &_S811);
                (&_S798)->_S784 = _S811;
                (&_S798)->_S785 = _S813;
                if(!_S813)
                {
                    _runFlag_8 = false;
                }
                if(_runFlag_8)
                {
                    float2  uv_29 = (pix_center_4 - _S799) / _S800;
                    float2  _S814 = _S797;
                    FixedArray<float, 1>  _S815 = dist_coeffs_11;
                    bool _S816 = undistort_point_0(uv_29, &_S815, int(12), &_S814);
                    (&_S798)->_S786 = _S814;
                    (&_S798)->_S787 = _S816;
                }
            }
        }
    }
    s_bwd_prop_depth_normal_loss_Intermediates_0 _S817 = _S798;
    float3  _S818 = make_float3 (0.0f);
    bool _S819 = !!_S798._S779;
    bool _runFlag_9;
    bool _runFlag_10;
    bool _runFlag_11;
    int _S820;
    float3  raydir_8;
    float3  _S821;
    float3  _S822;
    float3  _S823;
    float3  _S824;
    FixedArray<float3 , 5>  points_5;
    if(_S819)
    {
        float3  _S825 = s_primal_ctx_unproject_raydir_0(_S817._S778, camera_model_9, is_ray_depth_8);
        float3  _S826 = make_float3 (depths_3.x) * _S825;
        if(!_S817._S781)
        {
            _runFlag_8 = false;
        }
        else
        {
            _runFlag_8 = _S819;
        }
        if(_runFlag_8)
        {
            float3  _S827 = s_primal_ctx_unproject_raydir_0(_S817._S780, camera_model_9, is_ray_depth_8);
            float3  _S828 = make_float3 (depths_3.y) * _S827;
            if(!_S817._S783)
            {
                _runFlag_9 = false;
            }
            else
            {
                _runFlag_9 = _runFlag_8;
            }
            if(_runFlag_9)
            {
                float3  _S829 = s_primal_ctx_unproject_raydir_0(_S817._S782, camera_model_9, is_ray_depth_8);
                float3  _S830 = make_float3 (depths_3.z) * _S829;
                if(!_S817._S785)
                {
                    _runFlag_10 = false;
                }
                else
                {
                    _runFlag_10 = _runFlag_9;
                }
                if(_runFlag_10)
                {
                    float3  _S831 = s_primal_ctx_unproject_raydir_0(_S817._S784, camera_model_9, is_ray_depth_8);
                    float3  _S832 = make_float3 (depths_3.w) * _S831;
                    if(!_S817._S787)
                    {
                        _runFlag_11 = false;
                    }
                    else
                    {
                        _runFlag_11 = _runFlag_10;
                    }
                    if(_runFlag_11)
                    {
                        float3  _S833 = s_primal_ctx_unproject_raydir_0(_S817._S786, camera_model_9, is_ray_depth_8);
                        _S820 = int(1);
                        raydir_8 = _S833;
                    }
                    else
                    {
                        _S820 = int(0);
                        raydir_8 = _S831;
                    }
                    points_5[int(0)] = _S826;
                    points_5[int(1)] = _S828;
                    points_5[int(2)] = _S830;
                    points_5[int(3)] = _S832;
                    points_5[int(4)] = _S818;
                    _S821 = _S831;
                }
                else
                {
                    _S820 = int(0);
                    raydir_8 = _S829;
                    points_5[int(0)] = _S826;
                    points_5[int(1)] = _S828;
                    points_5[int(2)] = _S830;
                    points_5[int(3)] = _S818;
                    points_5[int(4)] = _S818;
                    _S821 = _S818;
                }
                _S822 = _S829;
            }
            else
            {
                _S820 = int(0);
                raydir_8 = _S827;
                points_5[int(0)] = _S826;
                points_5[int(1)] = _S828;
                points_5[int(2)] = _S818;
                points_5[int(3)] = _S818;
                points_5[int(4)] = _S818;
                _runFlag_10 = false;
                _S821 = _S818;
                _S822 = _S818;
            }
            _S823 = _S827;
        }
        else
        {
            _S820 = int(0);
            raydir_8 = _S825;
            points_5[int(0)] = _S826;
            points_5[int(1)] = _S818;
            points_5[int(2)] = _S818;
            points_5[int(3)] = _S818;
            points_5[int(4)] = _S818;
            _runFlag_9 = false;
            _runFlag_10 = false;
            _S821 = _S818;
            _S822 = _S818;
            _S823 = _S818;
        }
        _S824 = _S825;
    }
    else
    {
        _S820 = int(0);
        points_5[int(0)] = _S818;
        points_5[int(1)] = _S818;
        points_5[int(2)] = _S818;
        points_5[int(3)] = _S818;
        points_5[int(4)] = _S818;
        _runFlag_8 = false;
        _runFlag_9 = false;
        _runFlag_10 = false;
        _S821 = _S818;
        _S822 = _S818;
        _S823 = _S818;
        _S824 = _S818;
    }
    bool _S834 = !(_S820 != int(1));
    bool _S835;
    float3  normal_6;
    float3  _S836;
    float3  _S837;
    float3  _S838;
    float3  _S839;
    float _S840;
    float _S841;
    float _S842;
    float _S843;
    if(_S834)
    {
        float3  dx_2 = points_5[int(1)] - points_5[int(0)];
        float3  _S844 = - (points_5[int(3)] - points_5[int(2)]);
        float3  _S845 = s_primal_ctx_cross_0(dx_2, _S844);
        bool _S846 = (s_primal_ctx_dot_0(_S845, _S845)) != 0.0f;
        if(_S846)
        {
            normal_6 = normalize_0(_S845);
        }
        else
        {
            normal_6 = _S845;
        }
        bool _S847 = (s_primal_ctx_dot_0(gt_normal_1, gt_normal_1)) != 0.0f;
        if(_S847)
        {
            _S836 = normalize_0(gt_normal_1);
        }
        else
        {
            _S836 = gt_normal_1;
        }
        float3  _S848 = - normalize_0(raydir_8);
        float _S849 = s_primal_ctx_dot_0(normal_6, _S848);
        float _S850 = 1.0f - s_primal_ctx_dot_0(normal_6, _S836) + 0.00100000004749745f;
        float _S851 = (F32_max((_S849), (0.0f))) + 0.00100000004749745f;
        _S840 = _S851 * _S851;
        _S841 = _S850;
        _S842 = _S851;
        _S843 = _S849;
        raydir_8 = normal_6;
        normal_6 = _S848;
        _runFlag_11 = _S847;
        _S835 = _S846;
        _S837 = _S845;
        _S838 = dx_2;
        _S839 = _S844;
    }
    else
    {
        _S840 = 0.0f;
        _S841 = 0.0f;
        _S842 = 0.0f;
        _S843 = 0.0f;
        raydir_8 = _S818;
        normal_6 = _S818;
        _S836 = _S818;
        _runFlag_11 = false;
        _S835 = false;
        _S837 = _S818;
        _S838 = _S818;
        _S839 = _S818;
    }
    float4  _S852 = make_float4 (0.0f);
    if(_S834)
    {
        float _S853 = v_loss_0 / _S840;
        float _S854 = _S841 * - _S853;
        float s_diff_num_T_0 = _S842 * _S853;
        DiffPair_float_0 _S855;
        (&_S855)->primal_0 = _S843;
        (&_S855)->differential_0 = 0.0f;
        DiffPair_float_0 _S856;
        (&_S856)->primal_0 = 0.0f;
        (&_S856)->differential_0 = 0.0f;
        _d_max_0(&_S855, &_S856, _S854);
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S857;
        (&_S857)->primal_0 = raydir_8;
        (&_S857)->differential_0 = _S818;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S858;
        (&_S858)->primal_0 = normal_6;
        (&_S858)->differential_0 = _S818;
        s_bwd_prop_dot_0(&_S857, &_S858, _S855.differential_0);
        float _S859 = - s_diff_num_T_0;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S860;
        (&_S860)->primal_0 = raydir_8;
        (&_S860)->differential_0 = _S818;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S861;
        (&_S861)->primal_0 = _S836;
        (&_S861)->differential_0 = _S818;
        s_bwd_prop_dot_0(&_S860, &_S861, _S859);
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S862 = _S861;
        float3  _S863 = _S857.differential_0 + _S860.differential_0;
        if(_runFlag_11)
        {
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S864;
            (&_S864)->primal_0 = gt_normal_1;
            (&_S864)->differential_0 = _S818;
            s_bwd_normalize_impl_0(&_S864, _S862.differential_0);
            raydir_8 = _S864.differential_0;
        }
        else
        {
            raydir_8 = _S862.differential_0;
        }
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S865;
        (&_S865)->primal_0 = gt_normal_1;
        (&_S865)->differential_0 = _S818;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S866;
        (&_S866)->primal_0 = gt_normal_1;
        (&_S866)->differential_0 = _S818;
        s_bwd_prop_dot_0(&_S865, &_S866, 0.0f);
        float3  _S867 = _S866.differential_0 + _S865.differential_0 + raydir_8;
        if(_S835)
        {
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S868;
            (&_S868)->primal_0 = _S837;
            (&_S868)->differential_0 = _S818;
            s_bwd_normalize_impl_0(&_S868, _S863);
            raydir_8 = _S868.differential_0;
        }
        else
        {
            raydir_8 = _S863;
        }
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S869;
        (&_S869)->primal_0 = _S837;
        (&_S869)->differential_0 = _S818;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S870;
        (&_S870)->primal_0 = _S837;
        (&_S870)->differential_0 = _S818;
        s_bwd_prop_dot_0(&_S869, &_S870, 0.0f);
        float3  _S871 = _S870.differential_0 + _S869.differential_0 + raydir_8;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S872;
        (&_S872)->primal_0 = _S838;
        (&_S872)->differential_0 = _S818;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S873;
        (&_S873)->primal_0 = _S839;
        (&_S873)->differential_0 = _S818;
        s_bwd_prop_cross_0(&_S872, &_S873, _S871);
        float3  s_diff_dy_T_2 = - _S873.differential_0;
        float3  _S874 = - s_diff_dy_T_2;
        float3  _S875 = - _S872.differential_0;
        FixedArray<float3 , 5>  _S876;
        _S876[int(0)] = _S818;
        _S876[int(1)] = _S818;
        _S876[int(2)] = _S818;
        _S876[int(3)] = _S818;
        _S876[int(4)] = _S818;
        _S876[int(2)] = _S874;
        _S876[int(3)] = s_diff_dy_T_2;
        _S876[int(0)] = _S875;
        _S876[int(1)] = _S872.differential_0;
        points_5[int(0)] = _S876[int(0)];
        points_5[int(1)] = _S876[int(1)];
        points_5[int(2)] = _S876[int(2)];
        points_5[int(3)] = _S876[int(3)];
        points_5[int(4)] = _S876[int(4)];
        raydir_8 = _S867;
    }
    else
    {
        points_5[int(0)] = _S818;
        points_5[int(1)] = _S818;
        points_5[int(2)] = _S818;
        points_5[int(3)] = _S818;
        points_5[int(4)] = _S818;
        raydir_8 = _S818;
    }
    float4  _S877;
    if(_S819)
    {
        if(_runFlag_8)
        {
            if(_runFlag_9)
            {
                if(_runFlag_10)
                {
                    FixedArray<float3 , 5>  _S878 = points_5;
                    FixedArray<float3 , 5>  _S879 = points_5;
                    FixedArray<float3 , 5>  _S880 = points_5;
                    float3  _S881 = _S821 * points_5[int(3)];
                    float _S882 = _S881.x + _S881.y + _S881.z;
                    float4  _S883 = _S852;
                    *&((&_S883)->w) = _S882;
                    points_5[int(0)] = _S818;
                    points_5[int(1)] = _S818;
                    points_5[int(2)] = _S818;
                    points_5[int(3)] = _S818;
                    points_5[int(4)] = _S818;
                    _S821 = _S880[int(2)];
                    normal_6 = _S878[int(0)];
                    _S836 = _S879[int(1)];
                    _S877 = _S883;
                }
                else
                {
                    FixedArray<float3 , 5>  _S884 = points_5;
                    FixedArray<float3 , 5>  _S885 = points_5;
                    FixedArray<float3 , 5>  _S886 = points_5;
                    FixedArray<float3 , 5>  _S887 = points_5;
                    points_5[int(0)] = points_5[int(0)];
                    points_5[int(1)] = _S884[int(1)];
                    points_5[int(2)] = _S885[int(2)];
                    points_5[int(3)] = _S886[int(3)];
                    points_5[int(4)] = _S887[int(4)];
                    _S821 = _S818;
                    normal_6 = _S818;
                    _S836 = _S818;
                    _S877 = _S852;
                }
                float3  _S888 = _S822 * (points_5[int(2)] + _S821);
                float _S889 = _S888.x + _S888.y + _S888.z;
                float3  _S890 = points_5[int(0)] + normal_6;
                float3  _S891 = points_5[int(1)] + _S836;
                float4  _S892 = _S852;
                *&((&_S892)->z) = _S889;
                float4  _S893 = _S877 + _S892;
                points_5[int(0)] = _S818;
                points_5[int(1)] = _S818;
                points_5[int(2)] = _S818;
                points_5[int(3)] = _S818;
                points_5[int(4)] = _S818;
                _S821 = _S891;
                _S822 = _S890;
                _S877 = _S893;
            }
            else
            {
                FixedArray<float3 , 5>  _S894 = points_5;
                FixedArray<float3 , 5>  _S895 = points_5;
                FixedArray<float3 , 5>  _S896 = points_5;
                FixedArray<float3 , 5>  _S897 = points_5;
                points_5[int(0)] = points_5[int(0)];
                points_5[int(1)] = _S894[int(1)];
                points_5[int(2)] = _S895[int(2)];
                points_5[int(3)] = _S896[int(3)];
                points_5[int(4)] = _S897[int(4)];
                _S821 = _S818;
                _S822 = _S818;
                _S877 = _S852;
            }
            float3  _S898 = _S823 * (points_5[int(1)] + _S821);
            float _S899 = _S898.x + _S898.y + _S898.z;
            float3  _S900 = points_5[int(0)] + _S822;
            float4  _S901 = _S852;
            *&((&_S901)->y) = _S899;
            float4  _S902 = _S877 + _S901;
            points_5[int(0)] = _S818;
            points_5[int(1)] = _S818;
            points_5[int(2)] = _S818;
            points_5[int(3)] = _S818;
            points_5[int(4)] = _S818;
            _S821 = _S900;
            _S877 = _S902;
        }
        else
        {
            FixedArray<float3 , 5>  _S903 = points_5;
            FixedArray<float3 , 5>  _S904 = points_5;
            FixedArray<float3 , 5>  _S905 = points_5;
            FixedArray<float3 , 5>  _S906 = points_5;
            points_5[int(0)] = points_5[int(0)];
            points_5[int(1)] = _S903[int(1)];
            points_5[int(2)] = _S904[int(2)];
            points_5[int(3)] = _S905[int(3)];
            points_5[int(4)] = _S906[int(4)];
            _S821 = _S818;
            _S877 = _S852;
        }
        float3  _S907 = _S824 * (points_5[int(0)] + _S821);
        float _S908 = _S907.x + _S907.y + _S907.z;
        float4  _S909 = _S852;
        *&((&_S909)->x) = _S908;
        _S877 = _S877 + _S909;
    }
    else
    {
        _S877 = _S852;
    }
    *v_depths_1 = _S877;
    *v_gt_normal_0 = raydir_8;
    return;
}

inline __device__ float3  generate_ray_d2n_opencv(float2  pix_pos_3, float4  intrins_8, FixedArray<float, 4>  dist_coeffs_12, int camera_model_10, bool is_ray_depth_9)
{
    float3  _S910;
    for(;;)
    {
        float2  uv_30 = (pix_pos_3 - float2 {intrins_8.z, intrins_8.w}) / float2 {intrins_8.x, intrins_8.y};
        FixedArray<float, 4>  _S911 = dist_coeffs_12;
        float2  uv_u_12;
        bool _S912 = undistort_point_1(uv_30, &_S911, int(12), &uv_u_12);
        if(!_S912)
        {
            int3  _S913 = make_int3 (int(0));
            float3  _S914 = make_float3 ((float)_S913.x, (float)_S913.y, (float)_S913.z);
            _S910 = _S914;
            break;
        }
        _S910 = unproject_raydir_0(uv_u_12, camera_model_10, is_ray_depth_9);
        break;
    }
    return _S910;
}

inline __device__ float3  depth_to_point_opencv(float2  pix_pos_4, float4  intrins_9, FixedArray<float, 4>  dist_coeffs_13, int camera_model_11, bool is_ray_depth_10, float depth_4)
{
    float3  _S915;
    for(;;)
    {
        float2  uv_31 = (pix_pos_4 - float2 {intrins_9.z, intrins_9.w}) / float2 {intrins_9.x, intrins_9.y};
        FixedArray<float, 4>  _S916 = dist_coeffs_13;
        float2  uv_u_13;
        bool _S917 = undistort_point_1(uv_31, &_S916, int(12), &uv_u_13);
        if(!_S917)
        {
            _S915 = make_float3 (0.0f);
            break;
        }
        if(camera_model_11 == int(4))
        {
            _S915 = make_float3 (uv_31.x, uv_31.y, depth_4);
            break;
        }
        _S915 = make_float3 (depth_4) * unproject_raydir_0(uv_u_13, camera_model_11, is_ray_depth_10);
        break;
    }
    return _S915;
}

struct s_bwd_prop_depth_to_point_Intermediates_1
{
    float2  _S918;
    bool _S919;
};

inline __device__ float depth_to_point_vjp_opencv(float2  pix_pos_5, float4  intrins_10, FixedArray<float, 4>  dist_coeffs_14, int camera_model_12, bool is_ray_depth_11, float depth_5, float3  v_point_1)
{
    float2  _S920 = make_float2 (0.0f);
    s_bwd_prop_depth_to_point_Intermediates_1 _S921;
    (&_S921)->_S918 = _S920;
    (&_S921)->_S919 = false;
    float2  uv_32 = (pix_pos_5 - float2 {intrins_10.z, intrins_10.w}) / float2 {intrins_10.x, intrins_10.y};
    float2  _S922 = _S920;
    FixedArray<float, 4>  _S923 = dist_coeffs_14;
    bool _S924 = undistort_point_1(uv_32, &_S923, int(12), &_S922);
    (&_S921)->_S918 = _S922;
    (&_S921)->_S919 = _S924;
    s_bwd_prop_depth_to_point_Intermediates_1 _S925 = _S921;
    float3  _S926 = make_float3 (0.0f);
    bool _S927 = !!_S921._S919;
    bool _runFlag_12;
    bool _S928;
    float3  _S929;
    if(_S927)
    {
        bool _S930 = camera_model_12 == int(4);
        if(_S930)
        {
            _runFlag_12 = false;
        }
        else
        {
            _runFlag_12 = _S927;
        }
        if(_runFlag_12)
        {
            _S929 = s_primal_ctx_unproject_raydir_0(_S925._S918, camera_model_12, is_ray_depth_11);
        }
        else
        {
            _S929 = _S926;
        }
        _S928 = _S930;
    }
    else
    {
        _runFlag_12 = false;
        _S929 = _S926;
        _S928 = false;
    }
    float _S931;
    if(_S927)
    {
        float3  _S932;
        if(_runFlag_12)
        {
            float3  _S933 = _S929 * v_point_1;
            _S929 = _S926;
            _S932 = _S933;
        }
        else
        {
            _S929 = v_point_1;
            _S932 = _S926;
        }
        if(_S928)
        {
            _S931 = _S929.z;
        }
        else
        {
            _S931 = 0.0f;
        }
        _S929 = _S932;
    }
    else
    {
        _S929 = _S926;
        _S931 = 0.0f;
    }
    return _S929.x + _S929.y + _S929.z + _S931;
}

inline __device__ float3  depth_to_normal_opencv(float2  pix_center_5, float4  intrins_11, FixedArray<float, 4>  dist_coeffs_15, int camera_model_13, bool is_ray_depth_12, float4  depths_4)
{
    float3  normal_7;
    for(;;)
    {
        bool _S934;
        if((depths_4.x) == 0.0f)
        {
            _S934 = true;
        }
        else
        {
            _S934 = (depths_4.y) == 0.0f;
        }
        if(_S934)
        {
            _S934 = true;
        }
        else
        {
            _S934 = (depths_4.z) == 0.0f;
        }
        if(_S934)
        {
            _S934 = true;
        }
        else
        {
            _S934 = (depths_4.w) == 0.0f;
        }
        if(_S934)
        {
            normal_7 = make_float3 (0.0f);
            break;
        }
        float3  * _S935;
        float3  * _S936;
        float3  * _S937;
        float3  * _S938;
        int _S939;
        FixedArray<float3 , 4>  points_6;
        for(;;)
        {
            float2  _S940 = float2 {intrins_11.z, intrins_11.w};
            float2  _S941 = float2 {intrins_11.x, intrins_11.y};
            float2  uv_33 = (pix_center_5 + make_float2 (-1.0f, -0.0f) - _S940) / _S941;
            FixedArray<float, 4>  _S942 = dist_coeffs_15;
            float2  uv_u_14;
            bool _S943 = undistort_point_1(uv_33, &_S942, int(12), &uv_u_14);
            if(!_S943)
            {
                float3  _S944 = make_float3 (0.0f);
                _S939 = int(0);
                _S938 = nullptr;
                _S937 = nullptr;
                _S936 = nullptr;
                _S935 = nullptr;
                normal_7 = _S944;
                break;
            }
            points_6[int(0)] = make_float3 (depths_4.x) * unproject_raydir_0(uv_u_14, camera_model_13, is_ray_depth_12);
            for(;;)
            {
                float2  uv_34 = (pix_center_5 + make_float2 (1.0f, -0.0f) - _S940) / _S941;
                FixedArray<float, 4>  _S945 = dist_coeffs_15;
                float2  uv_u_15;
                bool _S946 = undistort_point_1(uv_34, &_S945, int(12), &uv_u_15);
                if(!_S946)
                {
                    float3  _S947 = make_float3 (0.0f);
                    _S939 = int(0);
                    _S938 = nullptr;
                    normal_7 = _S947;
                    break;
                }
                points_6[int(1)] = make_float3 (depths_4.y) * unproject_raydir_0(uv_u_15, camera_model_13, is_ray_depth_12);
                _S939 = int(2);
                _S938 = &points_6[int(1)];
                break;
            }
            if(_S939 != int(2))
            {
                _S937 = &points_6[int(0)];
                _S936 = nullptr;
                _S935 = nullptr;
                break;
            }
            float2  uv_35 = (pix_center_5 + make_float2 (0.0f, -1.0f) - _S940) / _S941;
            FixedArray<float, 4>  _S948 = dist_coeffs_15;
            float2  uv_u_16;
            bool _S949 = undistort_point_1(uv_35, &_S948, int(12), &uv_u_16);
            if(!_S949)
            {
                float3  _S950 = make_float3 (0.0f);
                _S939 = int(0);
                _S937 = &points_6[int(0)];
                _S936 = nullptr;
                _S935 = nullptr;
                normal_7 = _S950;
                break;
            }
            points_6[int(2)] = make_float3 (depths_4.z) * unproject_raydir_0(uv_u_16, camera_model_13, is_ray_depth_12);
            for(;;)
            {
                float2  uv_36 = (pix_center_5 + make_float2 (0.0f, 1.0f) - _S940) / _S941;
                FixedArray<float, 4>  _S951 = dist_coeffs_15;
                float2  uv_u_17;
                bool _S952 = undistort_point_1(uv_36, &_S951, int(12), &uv_u_17);
                if(!_S952)
                {
                    float3  _S953 = make_float3 (0.0f);
                    _S939 = int(0);
                    _S937 = nullptr;
                    normal_7 = _S953;
                    break;
                }
                points_6[int(3)] = make_float3 (depths_4.w) * unproject_raydir_0(uv_u_17, camera_model_13, is_ray_depth_12);
                _S939 = int(2);
                _S937 = &points_6[int(3)];
                break;
            }
            if(_S939 != int(2))
            {
                float3  * _S954 = _S937;
                _S937 = &points_6[int(0)];
                _S936 = _S954;
                _S935 = &points_6[int(2)];
                break;
            }
            float3  * _S955 = _S937;
            _S939 = int(1);
            _S937 = &points_6[int(0)];
            _S936 = _S955;
            _S935 = &points_6[int(2)];
            break;
        }
        if(_S939 != int(1))
        {
            break;
        }
        float3  normal_8 = cross_0(*_S938 - *_S937, - (*_S936 - *_S935));
        if((dot_0(normal_8, normal_8)) != 0.0f)
        {
            normal_7 = normal_8 / make_float3 (length_0(normal_8));
        }
        else
        {
            normal_7 = normal_8;
        }
        break;
    }
    return normal_7;
}

struct s_bwd_prop_depth_to_normal_Intermediates_1
{
    float2  _S956;
    bool _S957;
    float2  _S958;
    bool _S959;
    float2  _S960;
    bool _S961;
    float2  _S962;
    bool _S963;
};

inline __device__ void depth_to_normal_vjp_opencv(float2  pix_center_6, float4  intrins_12, FixedArray<float, 4>  dist_coeffs_16, int camera_model_14, bool is_ray_depth_13, float4  depths_5, float3  v_normal_2, float4  * v_depths_2)
{
    float2  _S964 = make_float2 (0.0f);
    s_bwd_prop_depth_to_normal_Intermediates_1 _S965;
    (&_S965)->_S956 = _S964;
    (&_S965)->_S957 = false;
    (&_S965)->_S958 = _S964;
    (&_S965)->_S959 = false;
    (&_S965)->_S960 = _S964;
    (&_S965)->_S961 = false;
    (&_S965)->_S962 = _S964;
    (&_S965)->_S963 = false;
    (&_S965)->_S956 = _S964;
    (&_S965)->_S957 = false;
    (&_S965)->_S958 = _S964;
    (&_S965)->_S959 = false;
    (&_S965)->_S960 = _S964;
    (&_S965)->_S961 = false;
    (&_S965)->_S962 = _S964;
    (&_S965)->_S963 = false;
    bool _S966 = (depths_5.x) == 0.0f;
    bool _runFlag_13;
    if(_S966)
    {
        _runFlag_13 = true;
    }
    else
    {
        _runFlag_13 = (depths_5.y) == 0.0f;
    }
    if(_runFlag_13)
    {
        _runFlag_13 = true;
    }
    else
    {
        _runFlag_13 = (depths_5.z) == 0.0f;
    }
    if(_runFlag_13)
    {
        _runFlag_13 = true;
    }
    else
    {
        _runFlag_13 = (depths_5.w) == 0.0f;
    }
    int _S967;
    if(!_runFlag_13)
    {
        float2  _S968 = float2 {intrins_12.z, intrins_12.w};
        float2  _S969 = float2 {intrins_12.x, intrins_12.y};
        float2  uv_37 = (pix_center_6 + make_float2 (-1.0f, -0.0f) - _S968) / _S969;
        float2  _S970 = _S964;
        FixedArray<float, 4>  _S971 = dist_coeffs_16;
        bool _S972 = undistort_point_1(uv_37, &_S971, int(12), &_S970);
        (&_S965)->_S956 = _S970;
        (&_S965)->_S957 = _S972;
        bool _S973 = !!_S972;
        if(_S973)
        {
            float2  uv_38 = (pix_center_6 + make_float2 (1.0f, -0.0f) - _S968) / _S969;
            float2  _S974 = _S964;
            FixedArray<float, 4>  _S975 = dist_coeffs_16;
            bool _S976 = undistort_point_1(uv_38, &_S975, int(12), &_S974);
            (&_S965)->_S958 = _S974;
            (&_S965)->_S959 = _S976;
            if(!!_S976)
            {
                _S967 = int(2);
            }
            else
            {
                _S967 = int(0);
            }
            if(_S967 != int(2))
            {
                _runFlag_13 = false;
            }
            else
            {
                _runFlag_13 = _S973;
            }
            if(_runFlag_13)
            {
                float2  uv_39 = (pix_center_6 + make_float2 (0.0f, -1.0f) - _S968) / _S969;
                float2  _S977 = _S964;
                FixedArray<float, 4>  _S978 = dist_coeffs_16;
                bool _S979 = undistort_point_1(uv_39, &_S978, int(12), &_S977);
                (&_S965)->_S960 = _S977;
                (&_S965)->_S961 = _S979;
                if(!_S979)
                {
                    _runFlag_13 = false;
                }
                if(_runFlag_13)
                {
                    float2  uv_40 = (pix_center_6 + make_float2 (0.0f, 1.0f) - _S968) / _S969;
                    float2  _S980 = _S964;
                    FixedArray<float, 4>  _S981 = dist_coeffs_16;
                    bool _S982 = undistort_point_1(uv_40, &_S981, int(12), &_S980);
                    (&_S965)->_S962 = _S980;
                    (&_S965)->_S963 = _S982;
                }
            }
        }
    }
    s_bwd_prop_depth_to_normal_Intermediates_1 _S983 = _S965;
    float3  _S984 = make_float3 (0.0f);
    if(_S966)
    {
        _runFlag_13 = true;
    }
    else
    {
        _runFlag_13 = (depths_5.y) == 0.0f;
    }
    if(_runFlag_13)
    {
        _runFlag_13 = true;
    }
    else
    {
        _runFlag_13 = (depths_5.z) == 0.0f;
    }
    if(_runFlag_13)
    {
        _runFlag_13 = true;
    }
    else
    {
        _runFlag_13 = (depths_5.w) == 0.0f;
    }
    bool _S985 = !_runFlag_13;
    bool _runFlag_14;
    bool _runFlag_15;
    bool _S986;
    bool _runFlag_16;
    bool _S987;
    bool _S988;
    FixedArray<float3 , 4>  points_7;
    float3  _S989;
    float3  _S990;
    float3  _S991;
    float3  _S992;
    float3  _S993;
    float3  _S994;
    float3  _S995;
    float3  _S996;
    float3  _S997;
    if(_S985)
    {
        bool _S998 = !!_S983._S957;
        if(_S998)
        {
            float3  _S999 = s_primal_ctx_unproject_raydir_0(_S983._S956, camera_model_14, is_ray_depth_13);
            float3  _S1000 = make_float3 (depths_5.x) * _S999;
            bool _S1001 = !!_S983._S959;
            if(_S1001)
            {
                float3  _S1002 = s_primal_ctx_unproject_raydir_0(_S983._S958, camera_model_14, is_ray_depth_13);
                float3  _S1003 = make_float3 (depths_5.y) * _S1002;
                _S967 = int(2);
                points_7[int(0)] = _S1000;
                points_7[int(1)] = _S1003;
                points_7[int(2)] = _S984;
                points_7[int(3)] = _S984;
                _S989 = _S1002;
            }
            else
            {
                _S967 = int(0);
                points_7[int(0)] = _S1000;
                points_7[int(1)] = _S984;
                points_7[int(2)] = _S984;
                points_7[int(3)] = _S984;
                _S989 = _S984;
            }
            if(_S967 != int(2))
            {
                _runFlag_13 = false;
            }
            else
            {
                _runFlag_13 = _S998;
                _S967 = int(0);
            }
            if(_runFlag_13)
            {
                if(!_S983._S961)
                {
                    _runFlag_14 = false;
                    _S967 = int(0);
                }
                else
                {
                    _runFlag_14 = _runFlag_13;
                }
                if(_runFlag_14)
                {
                    float3  _S1004 = s_primal_ctx_unproject_raydir_0(_S983._S960, camera_model_14, is_ray_depth_13);
                    points_7[int(2)] = make_float3 (depths_5.z) * _S1004;
                    bool _S1005 = !!_S983._S963;
                    int _S1006;
                    if(_S1005)
                    {
                        float3  _S1007 = s_primal_ctx_unproject_raydir_0(_S983._S962, camera_model_14, is_ray_depth_13);
                        points_7[int(3)] = make_float3 (depths_5.w) * _S1007;
                        _S1006 = int(2);
                        _S990 = _S1007;
                    }
                    else
                    {
                        _S1006 = int(0);
                        _S990 = _S984;
                    }
                    if(_S1006 != int(2))
                    {
                        _runFlag_15 = false;
                        _S967 = _S1006;
                    }
                    else
                    {
                        _runFlag_15 = _runFlag_14;
                    }
                    if(_runFlag_15)
                    {
                        _S967 = int(1);
                    }
                    _runFlag_15 = _S1005;
                    _S991 = _S1004;
                }
                else
                {
                    _runFlag_15 = false;
                    _S990 = _S984;
                    _S991 = _S984;
                }
            }
            else
            {
                _runFlag_14 = false;
                _runFlag_15 = false;
                _S990 = _S984;
                _S991 = _S984;
            }
            float3  _S1008 = _S989;
            _S989 = _S990;
            _S990 = _S991;
            _S986 = _S1001;
            _S991 = _S1008;
            _S992 = _S999;
        }
        else
        {
            _S967 = int(0);
            points_7[int(0)] = _S984;
            points_7[int(1)] = _S984;
            points_7[int(2)] = _S984;
            points_7[int(3)] = _S984;
            _runFlag_13 = false;
            _runFlag_14 = false;
            _runFlag_15 = false;
            _S989 = _S984;
            _S990 = _S984;
            _S986 = false;
            _S991 = _S984;
            _S992 = _S984;
        }
        if(_S967 != int(1))
        {
            _runFlag_16 = false;
        }
        else
        {
            _runFlag_16 = _S985;
        }
        if(_runFlag_16)
        {
            float3  dx_3 = points_7[int(1)] - points_7[int(0)];
            float3  _S1009 = - (points_7[int(3)] - points_7[int(2)]);
            float3  _S1010 = s_primal_ctx_cross_0(dx_3, _S1009);
            bool _S1011 = (s_primal_ctx_dot_0(_S1010, _S1010)) != 0.0f;
            if(_S1011)
            {
                float _S1012 = length_0(_S1010);
                float3  _S1013 = make_float3 (_S1012);
                _S993 = make_float3 (_S1012 * _S1012);
                _S994 = _S1013;
            }
            else
            {
                _S993 = _S984;
                _S994 = _S984;
            }
            float3  _S1014 = _S994;
            _S987 = _S1011;
            _S994 = _S1010;
            _S995 = _S1014;
            _S996 = dx_3;
            _S997 = _S1009;
        }
        else
        {
            _S987 = false;
            _S993 = _S984;
            _S994 = _S984;
            _S995 = _S984;
            _S996 = _S984;
            _S997 = _S984;
        }
        bool _S1015 = _runFlag_13;
        bool _S1016 = _runFlag_14;
        bool _S1017 = _runFlag_15;
        float3  _S1018 = _S989;
        float3  _S1019 = _S990;
        bool _S1020 = _S986;
        float3  _S1021 = _S991;
        float3  _S1022 = _S992;
        _runFlag_13 = _runFlag_16;
        _runFlag_14 = _S987;
        _S989 = _S993;
        _S990 = _S994;
        _S991 = _S995;
        _S992 = _S996;
        _S993 = _S997;
        _runFlag_15 = _S998;
        _S986 = _S1015;
        _runFlag_16 = _S1016;
        _S987 = _S1017;
        _S994 = _S1018;
        _S995 = _S1019;
        _S988 = _S1020;
        _S996 = _S1021;
        _S997 = _S1022;
    }
    else
    {
        _runFlag_13 = false;
        _runFlag_14 = false;
        _S989 = _S984;
        _S990 = _S984;
        _S991 = _S984;
        _S992 = _S984;
        _S993 = _S984;
        _runFlag_15 = false;
        _S986 = false;
        _runFlag_16 = false;
        _S987 = false;
        _S994 = _S984;
        _S995 = _S984;
        _S988 = false;
        _S996 = _S984;
        _S997 = _S984;
    }
    float4  _S1023 = make_float4 (0.0f);
    float4  _S1024;
    if(_S985)
    {
        if(_runFlag_13)
        {
            if(_runFlag_14)
            {
                float3  _S1025 = v_normal_2 / _S989;
                float3  _S1026 = _S990 * - _S1025;
                float3  _S1027 = _S991 * _S1025;
                float _S1028 = _S1026.x + _S1026.y + _S1026.z;
                DiffPair_vectorx3Cfloatx2C3x3E_0 _S1029;
                (&_S1029)->primal_0 = _S990;
                (&_S1029)->differential_0 = _S984;
                s_bwd_length_impl_0(&_S1029, _S1028);
                _S989 = _S1027 + _S1029.differential_0;
            }
            else
            {
                _S989 = v_normal_2;
            }
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1030;
            (&_S1030)->primal_0 = _S990;
            (&_S1030)->differential_0 = _S984;
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1031;
            (&_S1031)->primal_0 = _S990;
            (&_S1031)->differential_0 = _S984;
            s_bwd_prop_dot_0(&_S1030, &_S1031, 0.0f);
            float3  _S1032 = _S1031.differential_0 + _S1030.differential_0 + _S989;
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1033;
            (&_S1033)->primal_0 = _S992;
            (&_S1033)->differential_0 = _S984;
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1034;
            (&_S1034)->primal_0 = _S993;
            (&_S1034)->differential_0 = _S984;
            s_bwd_prop_cross_0(&_S1033, &_S1034, _S1032);
            float3  s_diff_dy_T_3 = - _S1034.differential_0;
            float3  _S1035 = - s_diff_dy_T_3;
            float3  _S1036 = - _S1033.differential_0;
            FixedArray<float3 , 4>  _S1037;
            _S1037[int(0)] = _S984;
            _S1037[int(1)] = _S984;
            _S1037[int(2)] = _S984;
            _S1037[int(3)] = _S984;
            _S1037[int(2)] = _S1035;
            _S1037[int(3)] = s_diff_dy_T_3;
            _S1037[int(0)] = _S1036;
            _S1037[int(1)] = _S1033.differential_0;
            points_7[int(0)] = _S1037[int(0)];
            points_7[int(1)] = _S1037[int(1)];
            points_7[int(2)] = _S1037[int(2)];
            points_7[int(3)] = _S1037[int(3)];
        }
        else
        {
            points_7[int(0)] = _S984;
            points_7[int(1)] = _S984;
            points_7[int(2)] = _S984;
            points_7[int(3)] = _S984;
        }
        if(_runFlag_15)
        {
            if(_S986)
            {
                if(_runFlag_16)
                {
                    FixedArray<float3 , 4>  _S1038 = points_7;
                    FixedArray<float3 , 4>  _S1039 = points_7;
                    FixedArray<float3 , 4>  _S1040 = points_7;
                    FixedArray<float3 , 4>  _S1041 = points_7;
                    if(_S987)
                    {
                        float3  _S1042 = _S994 * _S1041[int(3)];
                        float _S1043 = _S1042.x + _S1042.y + _S1042.z;
                        float4  _S1044 = _S1023;
                        *&((&_S1044)->w) = _S1043;
                        points_7[int(0)] = _S1038[int(0)];
                        points_7[int(1)] = _S1039[int(1)];
                        points_7[int(2)] = _S1040[int(2)];
                        points_7[int(3)] = _S984;
                        _S1024 = _S1044;
                    }
                    else
                    {
                        points_7[int(0)] = _S1038[int(0)];
                        points_7[int(1)] = _S1039[int(1)];
                        points_7[int(2)] = _S1040[int(2)];
                        points_7[int(3)] = _S1041[int(3)];
                        _S1024 = _S1023;
                    }
                    float3  _S1045 = _S995 * points_7[int(2)];
                    float _S1046 = _S1045.x + _S1045.y + _S1045.z;
                    FixedArray<float3 , 4>  _S1047 = points_7;
                    FixedArray<float3 , 4>  _S1048 = points_7;
                    float4  _S1049 = _S1023;
                    *&((&_S1049)->z) = _S1046;
                    float4  _S1050 = _S1024 + _S1049;
                    points_7[int(0)] = points_7[int(0)];
                    points_7[int(1)] = _S1047[int(1)];
                    points_7[int(2)] = _S984;
                    points_7[int(3)] = _S1048[int(3)];
                    _S1024 = _S1050;
                }
                else
                {
                    FixedArray<float3 , 4>  _S1051 = points_7;
                    FixedArray<float3 , 4>  _S1052 = points_7;
                    FixedArray<float3 , 4>  _S1053 = points_7;
                    points_7[int(0)] = points_7[int(0)];
                    points_7[int(1)] = _S1051[int(1)];
                    points_7[int(2)] = _S1052[int(2)];
                    points_7[int(3)] = _S1053[int(3)];
                    _S1024 = _S1023;
                }
            }
            else
            {
                FixedArray<float3 , 4>  _S1054 = points_7;
                FixedArray<float3 , 4>  _S1055 = points_7;
                FixedArray<float3 , 4>  _S1056 = points_7;
                points_7[int(0)] = points_7[int(0)];
                points_7[int(1)] = _S1054[int(1)];
                points_7[int(2)] = _S1055[int(2)];
                points_7[int(3)] = _S1056[int(3)];
                _S1024 = _S1023;
            }
            if(_S988)
            {
                FixedArray<float3 , 4>  _S1057 = points_7;
                float3  _S1058 = _S996 * points_7[int(1)];
                float _S1059 = _S1058.x + _S1058.y + _S1058.z;
                float4  _S1060 = _S1023;
                *&((&_S1060)->y) = _S1059;
                float4  _S1061 = _S1024 + _S1060;
                points_7[int(0)] = _S984;
                points_7[int(1)] = _S984;
                points_7[int(2)] = _S984;
                points_7[int(3)] = _S984;
                _S989 = _S1057[int(0)];
                _S1024 = _S1061;
            }
            else
            {
                FixedArray<float3 , 4>  _S1062 = points_7;
                FixedArray<float3 , 4>  _S1063 = points_7;
                FixedArray<float3 , 4>  _S1064 = points_7;
                points_7[int(0)] = points_7[int(0)];
                points_7[int(1)] = _S1062[int(1)];
                points_7[int(2)] = _S1063[int(2)];
                points_7[int(3)] = _S1064[int(3)];
                _S989 = _S984;
            }
            float3  _S1065 = _S997 * (points_7[int(0)] + _S989);
            float _S1066 = _S1065.x + _S1065.y + _S1065.z;
            float4  _S1067 = _S1023;
            *&((&_S1067)->x) = _S1066;
            _S1024 = _S1024 + _S1067;
        }
        else
        {
            _S1024 = _S1023;
        }
    }
    else
    {
        _S1024 = _S1023;
    }
    *v_depths_2 = _S1024;
    return;
}

inline __device__ float ray_depth_to_linear_depth_factor_opencv(float2  pix_center_7, float4  intrins_13, FixedArray<float, 4>  dist_coeffs_17, int camera_model_15)
{
    float _S1068;
    for(;;)
    {
        float2  uv_41 = (pix_center_7 - float2 {intrins_13.z, intrins_13.w}) / float2 {intrins_13.x, intrins_13.y};
        FixedArray<float, 4>  _S1069 = dist_coeffs_17;
        float2  uv_u_18;
        bool _S1070 = undistort_point_1(uv_41, &_S1069, int(12), &uv_u_18);
        if(!_S1070)
        {
            _S1068 = 0.0f;
            break;
        }
        float3  raydir_9 = unproject_raydir_0(uv_u_18, camera_model_15, false);
        _S1068 = float((F32_sign((raydir_9.z)))) / length_0(raydir_9);
        break;
    }
    return _S1068;
}

inline __device__ float depth_normal_loss_opencv(float2  pix_center_8, float4  intrins_14, FixedArray<float, 4>  dist_coeffs_18, int camera_model_16, bool is_ray_depth_14, float4  depths_6, float3  gt_normal_2)
{
    float _S1071;
    for(;;)
    {
        float3  _S1072;
        float3  * _S1073;
        float3  * _S1074;
        float3  * _S1075;
        float3  * _S1076;
        int _S1077;
        FixedArray<float3 , 5>  points_8;
        for(;;)
        {
            float2  _S1078 = float2 {intrins_14.z, intrins_14.w};
            float2  _S1079 = float2 {intrins_14.x, intrins_14.y};
            float2  uv_42 = (pix_center_8 + make_float2 (-1.0f, -0.0f) - _S1078) / _S1079;
            FixedArray<float, 4>  _S1080 = dist_coeffs_18;
            float2  uv_u_19;
            bool _S1081 = undistort_point_1(uv_42, &_S1080, int(12), &uv_u_19);
            float3  _S1082 = make_float3 (0.0f);
            if(!_S1081)
            {
                _S1077 = int(0);
                _S1076 = nullptr;
                _S1075 = nullptr;
                _S1074 = nullptr;
                _S1073 = nullptr;
                _S1072 = _S1082;
                break;
            }
            float3  raydir_10 = unproject_raydir_0(uv_u_19, camera_model_16, is_ray_depth_14);
            points_8[int(0)] = make_float3 (depths_6.x) * raydir_10;
            float2  uv_43 = (pix_center_8 + make_float2 (1.0f, -0.0f) - _S1078) / _S1079;
            FixedArray<float, 4>  _S1083 = dist_coeffs_18;
            float2  uv_u_20;
            bool _S1084 = undistort_point_1(uv_43, &_S1083, int(12), &uv_u_20);
            if(!_S1084)
            {
                _S1077 = int(0);
                _S1076 = nullptr;
                _S1075 = &points_8[int(0)];
                _S1074 = nullptr;
                _S1073 = nullptr;
                _S1072 = _S1082;
                break;
            }
            float3  raydir_11 = unproject_raydir_0(uv_u_20, camera_model_16, is_ray_depth_14);
            points_8[int(1)] = make_float3 (depths_6.y) * raydir_11;
            float2  uv_44 = (pix_center_8 + make_float2 (0.0f, -1.0f) - _S1078) / _S1079;
            FixedArray<float, 4>  _S1085 = dist_coeffs_18;
            float2  uv_u_21;
            bool _S1086 = undistort_point_1(uv_44, &_S1085, int(12), &uv_u_21);
            if(!_S1086)
            {
                _S1077 = int(0);
                _S1076 = &points_8[int(1)];
                _S1075 = &points_8[int(0)];
                _S1074 = nullptr;
                _S1073 = nullptr;
                _S1072 = _S1082;
                break;
            }
            float3  raydir_12 = unproject_raydir_0(uv_u_21, camera_model_16, is_ray_depth_14);
            points_8[int(2)] = make_float3 (depths_6.z) * raydir_12;
            float2  uv_45 = (pix_center_8 + make_float2 (0.0f, 1.0f) - _S1078) / _S1079;
            FixedArray<float, 4>  _S1087 = dist_coeffs_18;
            float2  uv_u_22;
            bool _S1088 = undistort_point_1(uv_45, &_S1087, int(12), &uv_u_22);
            if(!_S1088)
            {
                _S1077 = int(0);
                _S1076 = &points_8[int(1)];
                _S1075 = &points_8[int(0)];
                _S1074 = nullptr;
                _S1073 = &points_8[int(2)];
                _S1072 = _S1082;
                break;
            }
            float3  raydir_13 = unproject_raydir_0(uv_u_22, camera_model_16, is_ray_depth_14);
            points_8[int(3)] = make_float3 (depths_6.w) * raydir_13;
            float2  uv_46 = (pix_center_8 + make_float2 (0.0f) * make_float2 (0.0f, 3.0f) - _S1078) / _S1079;
            FixedArray<float, 4>  _S1089 = dist_coeffs_18;
            float2  uv_u_23;
            bool _S1090 = undistort_point_1(uv_46, &_S1089, int(12), &uv_u_23);
            if(!_S1090)
            {
                _S1077 = int(0);
                _S1076 = &points_8[int(1)];
                _S1075 = &points_8[int(0)];
                _S1074 = &points_8[int(3)];
                _S1073 = &points_8[int(2)];
                _S1072 = _S1082;
                break;
            }
            float3  raydir_14 = unproject_raydir_0(uv_u_23, camera_model_16, is_ray_depth_14);
            _S1077 = int(1);
            _S1076 = &points_8[int(1)];
            _S1075 = &points_8[int(0)];
            _S1074 = &points_8[int(3)];
            _S1073 = &points_8[int(2)];
            _S1072 = raydir_14;
            break;
        }
        if(_S1077 != int(1))
        {
            _S1071 = 0.0f;
            break;
        }
        float3  normal_9 = cross_0(*_S1076 - *_S1075, - (*_S1074 - *_S1073));
        float3  normal_10;
        if((dot_0(normal_9, normal_9)) != 0.0f)
        {
            normal_10 = normalize_0(normal_9);
        }
        else
        {
            normal_10 = normal_9;
        }
        float3  _S1091;
        if((dot_0(gt_normal_2, gt_normal_2)) != 0.0f)
        {
            _S1091 = normalize_0(gt_normal_2);
        }
        else
        {
            _S1091 = gt_normal_2;
        }
        _S1071 = (1.0f - dot_0(normal_10, _S1091) + 0.00100000004749745f) / ((F32_max((dot_0(normal_10, - normalize_0(_S1072))), (0.0f))) + 0.00100000004749745f);
        break;
    }
    return _S1071;
}

struct s_bwd_prop_depth_normal_loss_Intermediates_1
{
    float2  _S1092;
    bool _S1093;
    float2  _S1094;
    bool _S1095;
    float2  _S1096;
    bool _S1097;
    float2  _S1098;
    bool _S1099;
    float2  _S1100;
    bool _S1101;
};

inline __device__ void depth_normal_loss_vjp_opencv(float2  pix_center_9, float4  intrins_15, FixedArray<float, 4>  dist_coeffs_19, int camera_model_17, bool is_ray_depth_15, float4  depths_7, float3  gt_normal_3, float v_loss_1, float4  * v_depths_3, float3  * v_gt_normal_1)
{
    float2  _S1102 = make_float2 (0.0f);
    s_bwd_prop_depth_normal_loss_Intermediates_1 _S1103;
    (&_S1103)->_S1092 = _S1102;
    (&_S1103)->_S1093 = false;
    (&_S1103)->_S1094 = _S1102;
    (&_S1103)->_S1095 = false;
    (&_S1103)->_S1096 = _S1102;
    (&_S1103)->_S1097 = false;
    (&_S1103)->_S1098 = _S1102;
    (&_S1103)->_S1099 = false;
    (&_S1103)->_S1100 = _S1102;
    (&_S1103)->_S1101 = false;
    (&_S1103)->_S1094 = _S1102;
    (&_S1103)->_S1095 = false;
    (&_S1103)->_S1096 = _S1102;
    (&_S1103)->_S1097 = false;
    (&_S1103)->_S1098 = _S1102;
    (&_S1103)->_S1099 = false;
    (&_S1103)->_S1100 = _S1102;
    (&_S1103)->_S1101 = false;
    float2  _S1104 = float2 {intrins_15.z, intrins_15.w};
    float2  _S1105 = float2 {intrins_15.x, intrins_15.y};
    float2  uv_47 = (pix_center_9 + make_float2 (-1.0f, -0.0f) - _S1104) / _S1105;
    float2  _S1106 = _S1102;
    FixedArray<float, 4>  _S1107 = dist_coeffs_19;
    bool _S1108 = undistort_point_1(uv_47, &_S1107, int(12), &_S1106);
    (&_S1103)->_S1092 = _S1106;
    (&_S1103)->_S1093 = _S1108;
    bool _S1109 = !!_S1108;
    bool _runFlag_17;
    if(_S1109)
    {
        float2  uv_48 = (pix_center_9 + make_float2 (1.0f, -0.0f) - _S1104) / _S1105;
        float2  _S1110 = _S1102;
        FixedArray<float, 4>  _S1111 = dist_coeffs_19;
        bool _S1112 = undistort_point_1(uv_48, &_S1111, int(12), &_S1110);
        (&_S1103)->_S1094 = _S1110;
        (&_S1103)->_S1095 = _S1112;
        if(!_S1112)
        {
            _runFlag_17 = false;
        }
        else
        {
            _runFlag_17 = _S1109;
        }
        if(_runFlag_17)
        {
            float2  uv_49 = (pix_center_9 + make_float2 (0.0f, -1.0f) - _S1104) / _S1105;
            float2  _S1113 = _S1102;
            FixedArray<float, 4>  _S1114 = dist_coeffs_19;
            bool _S1115 = undistort_point_1(uv_49, &_S1114, int(12), &_S1113);
            (&_S1103)->_S1096 = _S1113;
            (&_S1103)->_S1097 = _S1115;
            if(!_S1115)
            {
                _runFlag_17 = false;
            }
            if(_runFlag_17)
            {
                float2  uv_50 = (pix_center_9 + make_float2 (0.0f, 1.0f) - _S1104) / _S1105;
                float2  _S1116 = _S1102;
                FixedArray<float, 4>  _S1117 = dist_coeffs_19;
                bool _S1118 = undistort_point_1(uv_50, &_S1117, int(12), &_S1116);
                (&_S1103)->_S1098 = _S1116;
                (&_S1103)->_S1099 = _S1118;
                if(!_S1118)
                {
                    _runFlag_17 = false;
                }
                if(_runFlag_17)
                {
                    float2  uv_51 = (pix_center_9 - _S1104) / _S1105;
                    float2  _S1119 = _S1102;
                    FixedArray<float, 4>  _S1120 = dist_coeffs_19;
                    bool _S1121 = undistort_point_1(uv_51, &_S1120, int(12), &_S1119);
                    (&_S1103)->_S1100 = _S1119;
                    (&_S1103)->_S1101 = _S1121;
                }
            }
        }
    }
    s_bwd_prop_depth_normal_loss_Intermediates_1 _S1122 = _S1103;
    float3  _S1123 = make_float3 (0.0f);
    bool _S1124 = !!_S1103._S1093;
    bool _runFlag_18;
    bool _runFlag_19;
    bool _runFlag_20;
    int _S1125;
    float3  raydir_15;
    float3  _S1126;
    float3  _S1127;
    float3  _S1128;
    float3  _S1129;
    FixedArray<float3 , 5>  points_9;
    if(_S1124)
    {
        float3  _S1130 = s_primal_ctx_unproject_raydir_0(_S1122._S1092, camera_model_17, is_ray_depth_15);
        float3  _S1131 = make_float3 (depths_7.x) * _S1130;
        if(!_S1122._S1095)
        {
            _runFlag_17 = false;
        }
        else
        {
            _runFlag_17 = _S1124;
        }
        if(_runFlag_17)
        {
            float3  _S1132 = s_primal_ctx_unproject_raydir_0(_S1122._S1094, camera_model_17, is_ray_depth_15);
            float3  _S1133 = make_float3 (depths_7.y) * _S1132;
            if(!_S1122._S1097)
            {
                _runFlag_18 = false;
            }
            else
            {
                _runFlag_18 = _runFlag_17;
            }
            if(_runFlag_18)
            {
                float3  _S1134 = s_primal_ctx_unproject_raydir_0(_S1122._S1096, camera_model_17, is_ray_depth_15);
                float3  _S1135 = make_float3 (depths_7.z) * _S1134;
                if(!_S1122._S1099)
                {
                    _runFlag_19 = false;
                }
                else
                {
                    _runFlag_19 = _runFlag_18;
                }
                if(_runFlag_19)
                {
                    float3  _S1136 = s_primal_ctx_unproject_raydir_0(_S1122._S1098, camera_model_17, is_ray_depth_15);
                    float3  _S1137 = make_float3 (depths_7.w) * _S1136;
                    if(!_S1122._S1101)
                    {
                        _runFlag_20 = false;
                    }
                    else
                    {
                        _runFlag_20 = _runFlag_19;
                    }
                    if(_runFlag_20)
                    {
                        float3  _S1138 = s_primal_ctx_unproject_raydir_0(_S1122._S1100, camera_model_17, is_ray_depth_15);
                        _S1125 = int(1);
                        raydir_15 = _S1138;
                    }
                    else
                    {
                        _S1125 = int(0);
                        raydir_15 = _S1136;
                    }
                    points_9[int(0)] = _S1131;
                    points_9[int(1)] = _S1133;
                    points_9[int(2)] = _S1135;
                    points_9[int(3)] = _S1137;
                    points_9[int(4)] = _S1123;
                    _S1126 = _S1136;
                }
                else
                {
                    _S1125 = int(0);
                    raydir_15 = _S1134;
                    points_9[int(0)] = _S1131;
                    points_9[int(1)] = _S1133;
                    points_9[int(2)] = _S1135;
                    points_9[int(3)] = _S1123;
                    points_9[int(4)] = _S1123;
                    _S1126 = _S1123;
                }
                _S1127 = _S1134;
            }
            else
            {
                _S1125 = int(0);
                raydir_15 = _S1132;
                points_9[int(0)] = _S1131;
                points_9[int(1)] = _S1133;
                points_9[int(2)] = _S1123;
                points_9[int(3)] = _S1123;
                points_9[int(4)] = _S1123;
                _runFlag_19 = false;
                _S1126 = _S1123;
                _S1127 = _S1123;
            }
            _S1128 = _S1132;
        }
        else
        {
            _S1125 = int(0);
            raydir_15 = _S1130;
            points_9[int(0)] = _S1131;
            points_9[int(1)] = _S1123;
            points_9[int(2)] = _S1123;
            points_9[int(3)] = _S1123;
            points_9[int(4)] = _S1123;
            _runFlag_18 = false;
            _runFlag_19 = false;
            _S1126 = _S1123;
            _S1127 = _S1123;
            _S1128 = _S1123;
        }
        _S1129 = _S1130;
    }
    else
    {
        _S1125 = int(0);
        points_9[int(0)] = _S1123;
        points_9[int(1)] = _S1123;
        points_9[int(2)] = _S1123;
        points_9[int(3)] = _S1123;
        points_9[int(4)] = _S1123;
        _runFlag_17 = false;
        _runFlag_18 = false;
        _runFlag_19 = false;
        _S1126 = _S1123;
        _S1127 = _S1123;
        _S1128 = _S1123;
        _S1129 = _S1123;
    }
    bool _S1139 = !(_S1125 != int(1));
    bool _S1140;
    float3  normal_11;
    float3  _S1141;
    float3  _S1142;
    float3  _S1143;
    float3  _S1144;
    float _S1145;
    float _S1146;
    float _S1147;
    float _S1148;
    if(_S1139)
    {
        float3  dx_4 = points_9[int(1)] - points_9[int(0)];
        float3  _S1149 = - (points_9[int(3)] - points_9[int(2)]);
        float3  _S1150 = s_primal_ctx_cross_0(dx_4, _S1149);
        bool _S1151 = (s_primal_ctx_dot_0(_S1150, _S1150)) != 0.0f;
        if(_S1151)
        {
            normal_11 = normalize_0(_S1150);
        }
        else
        {
            normal_11 = _S1150;
        }
        bool _S1152 = (s_primal_ctx_dot_0(gt_normal_3, gt_normal_3)) != 0.0f;
        if(_S1152)
        {
            _S1141 = normalize_0(gt_normal_3);
        }
        else
        {
            _S1141 = gt_normal_3;
        }
        float3  _S1153 = - normalize_0(raydir_15);
        float _S1154 = s_primal_ctx_dot_0(normal_11, _S1153);
        float _S1155 = 1.0f - s_primal_ctx_dot_0(normal_11, _S1141) + 0.00100000004749745f;
        float _S1156 = (F32_max((_S1154), (0.0f))) + 0.00100000004749745f;
        _S1145 = _S1156 * _S1156;
        _S1146 = _S1155;
        _S1147 = _S1156;
        _S1148 = _S1154;
        raydir_15 = normal_11;
        normal_11 = _S1153;
        _runFlag_20 = _S1152;
        _S1140 = _S1151;
        _S1142 = _S1150;
        _S1143 = dx_4;
        _S1144 = _S1149;
    }
    else
    {
        _S1145 = 0.0f;
        _S1146 = 0.0f;
        _S1147 = 0.0f;
        _S1148 = 0.0f;
        raydir_15 = _S1123;
        normal_11 = _S1123;
        _S1141 = _S1123;
        _runFlag_20 = false;
        _S1140 = false;
        _S1142 = _S1123;
        _S1143 = _S1123;
        _S1144 = _S1123;
    }
    float4  _S1157 = make_float4 (0.0f);
    if(_S1139)
    {
        float _S1158 = v_loss_1 / _S1145;
        float _S1159 = _S1146 * - _S1158;
        float s_diff_num_T_1 = _S1147 * _S1158;
        DiffPair_float_0 _S1160;
        (&_S1160)->primal_0 = _S1148;
        (&_S1160)->differential_0 = 0.0f;
        DiffPair_float_0 _S1161;
        (&_S1161)->primal_0 = 0.0f;
        (&_S1161)->differential_0 = 0.0f;
        _d_max_0(&_S1160, &_S1161, _S1159);
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1162;
        (&_S1162)->primal_0 = raydir_15;
        (&_S1162)->differential_0 = _S1123;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1163;
        (&_S1163)->primal_0 = normal_11;
        (&_S1163)->differential_0 = _S1123;
        s_bwd_prop_dot_0(&_S1162, &_S1163, _S1160.differential_0);
        float _S1164 = - s_diff_num_T_1;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1165;
        (&_S1165)->primal_0 = raydir_15;
        (&_S1165)->differential_0 = _S1123;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1166;
        (&_S1166)->primal_0 = _S1141;
        (&_S1166)->differential_0 = _S1123;
        s_bwd_prop_dot_0(&_S1165, &_S1166, _S1164);
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1167 = _S1166;
        float3  _S1168 = _S1162.differential_0 + _S1165.differential_0;
        if(_runFlag_20)
        {
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1169;
            (&_S1169)->primal_0 = gt_normal_3;
            (&_S1169)->differential_0 = _S1123;
            s_bwd_normalize_impl_0(&_S1169, _S1167.differential_0);
            raydir_15 = _S1169.differential_0;
        }
        else
        {
            raydir_15 = _S1167.differential_0;
        }
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1170;
        (&_S1170)->primal_0 = gt_normal_3;
        (&_S1170)->differential_0 = _S1123;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1171;
        (&_S1171)->primal_0 = gt_normal_3;
        (&_S1171)->differential_0 = _S1123;
        s_bwd_prop_dot_0(&_S1170, &_S1171, 0.0f);
        float3  _S1172 = _S1171.differential_0 + _S1170.differential_0 + raydir_15;
        if(_S1140)
        {
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1173;
            (&_S1173)->primal_0 = _S1142;
            (&_S1173)->differential_0 = _S1123;
            s_bwd_normalize_impl_0(&_S1173, _S1168);
            raydir_15 = _S1173.differential_0;
        }
        else
        {
            raydir_15 = _S1168;
        }
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1174;
        (&_S1174)->primal_0 = _S1142;
        (&_S1174)->differential_0 = _S1123;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1175;
        (&_S1175)->primal_0 = _S1142;
        (&_S1175)->differential_0 = _S1123;
        s_bwd_prop_dot_0(&_S1174, &_S1175, 0.0f);
        float3  _S1176 = _S1175.differential_0 + _S1174.differential_0 + raydir_15;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1177;
        (&_S1177)->primal_0 = _S1143;
        (&_S1177)->differential_0 = _S1123;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1178;
        (&_S1178)->primal_0 = _S1144;
        (&_S1178)->differential_0 = _S1123;
        s_bwd_prop_cross_0(&_S1177, &_S1178, _S1176);
        float3  s_diff_dy_T_4 = - _S1178.differential_0;
        float3  _S1179 = - s_diff_dy_T_4;
        float3  _S1180 = - _S1177.differential_0;
        FixedArray<float3 , 5>  _S1181;
        _S1181[int(0)] = _S1123;
        _S1181[int(1)] = _S1123;
        _S1181[int(2)] = _S1123;
        _S1181[int(3)] = _S1123;
        _S1181[int(4)] = _S1123;
        _S1181[int(2)] = _S1179;
        _S1181[int(3)] = s_diff_dy_T_4;
        _S1181[int(0)] = _S1180;
        _S1181[int(1)] = _S1177.differential_0;
        points_9[int(0)] = _S1181[int(0)];
        points_9[int(1)] = _S1181[int(1)];
        points_9[int(2)] = _S1181[int(2)];
        points_9[int(3)] = _S1181[int(3)];
        points_9[int(4)] = _S1181[int(4)];
        raydir_15 = _S1172;
    }
    else
    {
        points_9[int(0)] = _S1123;
        points_9[int(1)] = _S1123;
        points_9[int(2)] = _S1123;
        points_9[int(3)] = _S1123;
        points_9[int(4)] = _S1123;
        raydir_15 = _S1123;
    }
    float4  _S1182;
    if(_S1124)
    {
        if(_runFlag_17)
        {
            if(_runFlag_18)
            {
                if(_runFlag_19)
                {
                    FixedArray<float3 , 5>  _S1183 = points_9;
                    FixedArray<float3 , 5>  _S1184 = points_9;
                    FixedArray<float3 , 5>  _S1185 = points_9;
                    float3  _S1186 = _S1126 * points_9[int(3)];
                    float _S1187 = _S1186.x + _S1186.y + _S1186.z;
                    float4  _S1188 = _S1157;
                    *&((&_S1188)->w) = _S1187;
                    points_9[int(0)] = _S1123;
                    points_9[int(1)] = _S1123;
                    points_9[int(2)] = _S1123;
                    points_9[int(3)] = _S1123;
                    points_9[int(4)] = _S1123;
                    _S1126 = _S1185[int(2)];
                    normal_11 = _S1183[int(0)];
                    _S1141 = _S1184[int(1)];
                    _S1182 = _S1188;
                }
                else
                {
                    FixedArray<float3 , 5>  _S1189 = points_9;
                    FixedArray<float3 , 5>  _S1190 = points_9;
                    FixedArray<float3 , 5>  _S1191 = points_9;
                    FixedArray<float3 , 5>  _S1192 = points_9;
                    points_9[int(0)] = points_9[int(0)];
                    points_9[int(1)] = _S1189[int(1)];
                    points_9[int(2)] = _S1190[int(2)];
                    points_9[int(3)] = _S1191[int(3)];
                    points_9[int(4)] = _S1192[int(4)];
                    _S1126 = _S1123;
                    normal_11 = _S1123;
                    _S1141 = _S1123;
                    _S1182 = _S1157;
                }
                float3  _S1193 = _S1127 * (points_9[int(2)] + _S1126);
                float _S1194 = _S1193.x + _S1193.y + _S1193.z;
                float3  _S1195 = points_9[int(0)] + normal_11;
                float3  _S1196 = points_9[int(1)] + _S1141;
                float4  _S1197 = _S1157;
                *&((&_S1197)->z) = _S1194;
                float4  _S1198 = _S1182 + _S1197;
                points_9[int(0)] = _S1123;
                points_9[int(1)] = _S1123;
                points_9[int(2)] = _S1123;
                points_9[int(3)] = _S1123;
                points_9[int(4)] = _S1123;
                _S1126 = _S1196;
                _S1127 = _S1195;
                _S1182 = _S1198;
            }
            else
            {
                FixedArray<float3 , 5>  _S1199 = points_9;
                FixedArray<float3 , 5>  _S1200 = points_9;
                FixedArray<float3 , 5>  _S1201 = points_9;
                FixedArray<float3 , 5>  _S1202 = points_9;
                points_9[int(0)] = points_9[int(0)];
                points_9[int(1)] = _S1199[int(1)];
                points_9[int(2)] = _S1200[int(2)];
                points_9[int(3)] = _S1201[int(3)];
                points_9[int(4)] = _S1202[int(4)];
                _S1126 = _S1123;
                _S1127 = _S1123;
                _S1182 = _S1157;
            }
            float3  _S1203 = _S1128 * (points_9[int(1)] + _S1126);
            float _S1204 = _S1203.x + _S1203.y + _S1203.z;
            float3  _S1205 = points_9[int(0)] + _S1127;
            float4  _S1206 = _S1157;
            *&((&_S1206)->y) = _S1204;
            float4  _S1207 = _S1182 + _S1206;
            points_9[int(0)] = _S1123;
            points_9[int(1)] = _S1123;
            points_9[int(2)] = _S1123;
            points_9[int(3)] = _S1123;
            points_9[int(4)] = _S1123;
            _S1126 = _S1205;
            _S1182 = _S1207;
        }
        else
        {
            FixedArray<float3 , 5>  _S1208 = points_9;
            FixedArray<float3 , 5>  _S1209 = points_9;
            FixedArray<float3 , 5>  _S1210 = points_9;
            FixedArray<float3 , 5>  _S1211 = points_9;
            points_9[int(0)] = points_9[int(0)];
            points_9[int(1)] = _S1208[int(1)];
            points_9[int(2)] = _S1209[int(2)];
            points_9[int(3)] = _S1210[int(3)];
            points_9[int(4)] = _S1211[int(4)];
            _S1126 = _S1123;
            _S1182 = _S1157;
        }
        float3  _S1212 = _S1129 * (points_9[int(0)] + _S1126);
        float _S1213 = _S1212.x + _S1212.y + _S1212.z;
        float4  _S1214 = _S1157;
        *&((&_S1214)->x) = _S1213;
        _S1182 = _S1182 + _S1214;
    }
    else
    {
        _S1182 = _S1157;
    }
    *v_depths_3 = _S1182;
    *v_gt_normal_1 = raydir_15;
    return;
}

inline __device__ float3  generate_ray_d2n_prism(float2  pix_pos_6, float4  intrins_16, FixedArray<float, 8>  dist_coeffs_20, int camera_model_18, bool is_ray_depth_16)
{
    float3  _S1215;
    for(;;)
    {
        float2  uv_52 = (pix_pos_6 - float2 {intrins_16.z, intrins_16.w}) / float2 {intrins_16.x, intrins_16.y};
        FixedArray<float, 8>  _S1216 = dist_coeffs_20;
        float2  uv_u_24;
        bool _S1217 = undistort_point_2(uv_52, &_S1216, int(12), &uv_u_24);
        if(!_S1217)
        {
            int3  _S1218 = make_int3 (int(0));
            float3  _S1219 = make_float3 ((float)_S1218.x, (float)_S1218.y, (float)_S1218.z);
            _S1215 = _S1219;
            break;
        }
        _S1215 = unproject_raydir_0(uv_u_24, camera_model_18, is_ray_depth_16);
        break;
    }
    return _S1215;
}

inline __device__ float3  depth_to_point_prism(float2  pix_pos_7, float4  intrins_17, FixedArray<float, 8>  dist_coeffs_21, int camera_model_19, bool is_ray_depth_17, float depth_6)
{
    float3  _S1220;
    for(;;)
    {
        float2  uv_53 = (pix_pos_7 - float2 {intrins_17.z, intrins_17.w}) / float2 {intrins_17.x, intrins_17.y};
        FixedArray<float, 8>  _S1221 = dist_coeffs_21;
        float2  uv_u_25;
        bool _S1222 = undistort_point_2(uv_53, &_S1221, int(12), &uv_u_25);
        if(!_S1222)
        {
            _S1220 = make_float3 (0.0f);
            break;
        }
        if(camera_model_19 == int(4))
        {
            _S1220 = make_float3 (uv_53.x, uv_53.y, depth_6);
            break;
        }
        _S1220 = make_float3 (depth_6) * unproject_raydir_0(uv_u_25, camera_model_19, is_ray_depth_17);
        break;
    }
    return _S1220;
}

struct s_bwd_prop_depth_to_point_Intermediates_2
{
    float2  _S1223;
    bool _S1224;
};

inline __device__ float depth_to_point_vjp_prism(float2  pix_pos_8, float4  intrins_18, FixedArray<float, 8>  dist_coeffs_22, int camera_model_20, bool is_ray_depth_18, float depth_7, float3  v_point_2)
{
    float2  _S1225 = make_float2 (0.0f);
    s_bwd_prop_depth_to_point_Intermediates_2 _S1226;
    (&_S1226)->_S1223 = _S1225;
    (&_S1226)->_S1224 = false;
    float2  uv_54 = (pix_pos_8 - float2 {intrins_18.z, intrins_18.w}) / float2 {intrins_18.x, intrins_18.y};
    float2  _S1227 = _S1225;
    FixedArray<float, 8>  _S1228 = dist_coeffs_22;
    bool _S1229 = undistort_point_2(uv_54, &_S1228, int(12), &_S1227);
    (&_S1226)->_S1223 = _S1227;
    (&_S1226)->_S1224 = _S1229;
    s_bwd_prop_depth_to_point_Intermediates_2 _S1230 = _S1226;
    float3  _S1231 = make_float3 (0.0f);
    bool _S1232 = !!_S1226._S1224;
    bool _runFlag_21;
    bool _S1233;
    float3  _S1234;
    if(_S1232)
    {
        bool _S1235 = camera_model_20 == int(4);
        if(_S1235)
        {
            _runFlag_21 = false;
        }
        else
        {
            _runFlag_21 = _S1232;
        }
        if(_runFlag_21)
        {
            _S1234 = s_primal_ctx_unproject_raydir_0(_S1230._S1223, camera_model_20, is_ray_depth_18);
        }
        else
        {
            _S1234 = _S1231;
        }
        _S1233 = _S1235;
    }
    else
    {
        _runFlag_21 = false;
        _S1234 = _S1231;
        _S1233 = false;
    }
    float _S1236;
    if(_S1232)
    {
        float3  _S1237;
        if(_runFlag_21)
        {
            float3  _S1238 = _S1234 * v_point_2;
            _S1234 = _S1231;
            _S1237 = _S1238;
        }
        else
        {
            _S1234 = v_point_2;
            _S1237 = _S1231;
        }
        if(_S1233)
        {
            _S1236 = _S1234.z;
        }
        else
        {
            _S1236 = 0.0f;
        }
        _S1234 = _S1237;
    }
    else
    {
        _S1234 = _S1231;
        _S1236 = 0.0f;
    }
    return _S1234.x + _S1234.y + _S1234.z + _S1236;
}

inline __device__ float3  depth_to_normal_prism(float2  pix_center_10, float4  intrins_19, FixedArray<float, 8>  dist_coeffs_23, int camera_model_21, bool is_ray_depth_19, float4  depths_8)
{
    float3  normal_12;
    for(;;)
    {
        bool _S1239;
        if((depths_8.x) == 0.0f)
        {
            _S1239 = true;
        }
        else
        {
            _S1239 = (depths_8.y) == 0.0f;
        }
        if(_S1239)
        {
            _S1239 = true;
        }
        else
        {
            _S1239 = (depths_8.z) == 0.0f;
        }
        if(_S1239)
        {
            _S1239 = true;
        }
        else
        {
            _S1239 = (depths_8.w) == 0.0f;
        }
        if(_S1239)
        {
            normal_12 = make_float3 (0.0f);
            break;
        }
        float3  * _S1240;
        float3  * _S1241;
        float3  * _S1242;
        float3  * _S1243;
        int _S1244;
        FixedArray<float3 , 4>  points_10;
        for(;;)
        {
            float2  _S1245 = float2 {intrins_19.z, intrins_19.w};
            float2  _S1246 = float2 {intrins_19.x, intrins_19.y};
            float2  uv_55 = (pix_center_10 + make_float2 (-1.0f, -0.0f) - _S1245) / _S1246;
            FixedArray<float, 8>  _S1247 = dist_coeffs_23;
            float2  uv_u_26;
            bool _S1248 = undistort_point_2(uv_55, &_S1247, int(12), &uv_u_26);
            if(!_S1248)
            {
                float3  _S1249 = make_float3 (0.0f);
                _S1244 = int(0);
                _S1243 = nullptr;
                _S1242 = nullptr;
                _S1241 = nullptr;
                _S1240 = nullptr;
                normal_12 = _S1249;
                break;
            }
            points_10[int(0)] = make_float3 (depths_8.x) * unproject_raydir_0(uv_u_26, camera_model_21, is_ray_depth_19);
            for(;;)
            {
                float2  uv_56 = (pix_center_10 + make_float2 (1.0f, -0.0f) - _S1245) / _S1246;
                FixedArray<float, 8>  _S1250 = dist_coeffs_23;
                float2  uv_u_27;
                bool _S1251 = undistort_point_2(uv_56, &_S1250, int(12), &uv_u_27);
                if(!_S1251)
                {
                    float3  _S1252 = make_float3 (0.0f);
                    _S1244 = int(0);
                    _S1243 = nullptr;
                    normal_12 = _S1252;
                    break;
                }
                points_10[int(1)] = make_float3 (depths_8.y) * unproject_raydir_0(uv_u_27, camera_model_21, is_ray_depth_19);
                _S1244 = int(2);
                _S1243 = &points_10[int(1)];
                break;
            }
            if(_S1244 != int(2))
            {
                _S1242 = &points_10[int(0)];
                _S1241 = nullptr;
                _S1240 = nullptr;
                break;
            }
            float2  uv_57 = (pix_center_10 + make_float2 (0.0f, -1.0f) - _S1245) / _S1246;
            FixedArray<float, 8>  _S1253 = dist_coeffs_23;
            float2  uv_u_28;
            bool _S1254 = undistort_point_2(uv_57, &_S1253, int(12), &uv_u_28);
            if(!_S1254)
            {
                float3  _S1255 = make_float3 (0.0f);
                _S1244 = int(0);
                _S1242 = &points_10[int(0)];
                _S1241 = nullptr;
                _S1240 = nullptr;
                normal_12 = _S1255;
                break;
            }
            points_10[int(2)] = make_float3 (depths_8.z) * unproject_raydir_0(uv_u_28, camera_model_21, is_ray_depth_19);
            for(;;)
            {
                float2  uv_58 = (pix_center_10 + make_float2 (0.0f, 1.0f) - _S1245) / _S1246;
                FixedArray<float, 8>  _S1256 = dist_coeffs_23;
                float2  uv_u_29;
                bool _S1257 = undistort_point_2(uv_58, &_S1256, int(12), &uv_u_29);
                if(!_S1257)
                {
                    float3  _S1258 = make_float3 (0.0f);
                    _S1244 = int(0);
                    _S1242 = nullptr;
                    normal_12 = _S1258;
                    break;
                }
                points_10[int(3)] = make_float3 (depths_8.w) * unproject_raydir_0(uv_u_29, camera_model_21, is_ray_depth_19);
                _S1244 = int(2);
                _S1242 = &points_10[int(3)];
                break;
            }
            if(_S1244 != int(2))
            {
                float3  * _S1259 = _S1242;
                _S1242 = &points_10[int(0)];
                _S1241 = _S1259;
                _S1240 = &points_10[int(2)];
                break;
            }
            float3  * _S1260 = _S1242;
            _S1244 = int(1);
            _S1242 = &points_10[int(0)];
            _S1241 = _S1260;
            _S1240 = &points_10[int(2)];
            break;
        }
        if(_S1244 != int(1))
        {
            break;
        }
        float3  normal_13 = cross_0(*_S1243 - *_S1242, - (*_S1241 - *_S1240));
        if((dot_0(normal_13, normal_13)) != 0.0f)
        {
            normal_12 = normal_13 / make_float3 (length_0(normal_13));
        }
        else
        {
            normal_12 = normal_13;
        }
        break;
    }
    return normal_12;
}

struct s_bwd_prop_depth_to_normal_Intermediates_2
{
    float2  _S1261;
    bool _S1262;
    float2  _S1263;
    bool _S1264;
    float2  _S1265;
    bool _S1266;
    float2  _S1267;
    bool _S1268;
};

inline __device__ void depth_to_normal_vjp_prism(float2  pix_center_11, float4  intrins_20, FixedArray<float, 8>  dist_coeffs_24, int camera_model_22, bool is_ray_depth_20, float4  depths_9, float3  v_normal_3, float4  * v_depths_4)
{
    float2  _S1269 = make_float2 (0.0f);
    s_bwd_prop_depth_to_normal_Intermediates_2 _S1270;
    (&_S1270)->_S1261 = _S1269;
    (&_S1270)->_S1262 = false;
    (&_S1270)->_S1263 = _S1269;
    (&_S1270)->_S1264 = false;
    (&_S1270)->_S1265 = _S1269;
    (&_S1270)->_S1266 = false;
    (&_S1270)->_S1267 = _S1269;
    (&_S1270)->_S1268 = false;
    (&_S1270)->_S1261 = _S1269;
    (&_S1270)->_S1262 = false;
    (&_S1270)->_S1263 = _S1269;
    (&_S1270)->_S1264 = false;
    (&_S1270)->_S1265 = _S1269;
    (&_S1270)->_S1266 = false;
    (&_S1270)->_S1267 = _S1269;
    (&_S1270)->_S1268 = false;
    bool _S1271 = (depths_9.x) == 0.0f;
    bool _runFlag_22;
    if(_S1271)
    {
        _runFlag_22 = true;
    }
    else
    {
        _runFlag_22 = (depths_9.y) == 0.0f;
    }
    if(_runFlag_22)
    {
        _runFlag_22 = true;
    }
    else
    {
        _runFlag_22 = (depths_9.z) == 0.0f;
    }
    if(_runFlag_22)
    {
        _runFlag_22 = true;
    }
    else
    {
        _runFlag_22 = (depths_9.w) == 0.0f;
    }
    int _S1272;
    if(!_runFlag_22)
    {
        float2  _S1273 = float2 {intrins_20.z, intrins_20.w};
        float2  _S1274 = float2 {intrins_20.x, intrins_20.y};
        float2  uv_59 = (pix_center_11 + make_float2 (-1.0f, -0.0f) - _S1273) / _S1274;
        float2  _S1275 = _S1269;
        FixedArray<float, 8>  _S1276 = dist_coeffs_24;
        bool _S1277 = undistort_point_2(uv_59, &_S1276, int(12), &_S1275);
        (&_S1270)->_S1261 = _S1275;
        (&_S1270)->_S1262 = _S1277;
        bool _S1278 = !!_S1277;
        if(_S1278)
        {
            float2  uv_60 = (pix_center_11 + make_float2 (1.0f, -0.0f) - _S1273) / _S1274;
            float2  _S1279 = _S1269;
            FixedArray<float, 8>  _S1280 = dist_coeffs_24;
            bool _S1281 = undistort_point_2(uv_60, &_S1280, int(12), &_S1279);
            (&_S1270)->_S1263 = _S1279;
            (&_S1270)->_S1264 = _S1281;
            if(!!_S1281)
            {
                _S1272 = int(2);
            }
            else
            {
                _S1272 = int(0);
            }
            if(_S1272 != int(2))
            {
                _runFlag_22 = false;
            }
            else
            {
                _runFlag_22 = _S1278;
            }
            if(_runFlag_22)
            {
                float2  uv_61 = (pix_center_11 + make_float2 (0.0f, -1.0f) - _S1273) / _S1274;
                float2  _S1282 = _S1269;
                FixedArray<float, 8>  _S1283 = dist_coeffs_24;
                bool _S1284 = undistort_point_2(uv_61, &_S1283, int(12), &_S1282);
                (&_S1270)->_S1265 = _S1282;
                (&_S1270)->_S1266 = _S1284;
                if(!_S1284)
                {
                    _runFlag_22 = false;
                }
                if(_runFlag_22)
                {
                    float2  uv_62 = (pix_center_11 + make_float2 (0.0f, 1.0f) - _S1273) / _S1274;
                    float2  _S1285 = _S1269;
                    FixedArray<float, 8>  _S1286 = dist_coeffs_24;
                    bool _S1287 = undistort_point_2(uv_62, &_S1286, int(12), &_S1285);
                    (&_S1270)->_S1267 = _S1285;
                    (&_S1270)->_S1268 = _S1287;
                }
            }
        }
    }
    s_bwd_prop_depth_to_normal_Intermediates_2 _S1288 = _S1270;
    float3  _S1289 = make_float3 (0.0f);
    if(_S1271)
    {
        _runFlag_22 = true;
    }
    else
    {
        _runFlag_22 = (depths_9.y) == 0.0f;
    }
    if(_runFlag_22)
    {
        _runFlag_22 = true;
    }
    else
    {
        _runFlag_22 = (depths_9.z) == 0.0f;
    }
    if(_runFlag_22)
    {
        _runFlag_22 = true;
    }
    else
    {
        _runFlag_22 = (depths_9.w) == 0.0f;
    }
    bool _S1290 = !_runFlag_22;
    bool _runFlag_23;
    bool _runFlag_24;
    bool _S1291;
    bool _runFlag_25;
    bool _S1292;
    bool _S1293;
    FixedArray<float3 , 4>  points_11;
    float3  _S1294;
    float3  _S1295;
    float3  _S1296;
    float3  _S1297;
    float3  _S1298;
    float3  _S1299;
    float3  _S1300;
    float3  _S1301;
    float3  _S1302;
    if(_S1290)
    {
        bool _S1303 = !!_S1288._S1262;
        if(_S1303)
        {
            float3  _S1304 = s_primal_ctx_unproject_raydir_0(_S1288._S1261, camera_model_22, is_ray_depth_20);
            float3  _S1305 = make_float3 (depths_9.x) * _S1304;
            bool _S1306 = !!_S1288._S1264;
            if(_S1306)
            {
                float3  _S1307 = s_primal_ctx_unproject_raydir_0(_S1288._S1263, camera_model_22, is_ray_depth_20);
                float3  _S1308 = make_float3 (depths_9.y) * _S1307;
                _S1272 = int(2);
                points_11[int(0)] = _S1305;
                points_11[int(1)] = _S1308;
                points_11[int(2)] = _S1289;
                points_11[int(3)] = _S1289;
                _S1294 = _S1307;
            }
            else
            {
                _S1272 = int(0);
                points_11[int(0)] = _S1305;
                points_11[int(1)] = _S1289;
                points_11[int(2)] = _S1289;
                points_11[int(3)] = _S1289;
                _S1294 = _S1289;
            }
            if(_S1272 != int(2))
            {
                _runFlag_22 = false;
            }
            else
            {
                _runFlag_22 = _S1303;
                _S1272 = int(0);
            }
            if(_runFlag_22)
            {
                if(!_S1288._S1266)
                {
                    _runFlag_23 = false;
                    _S1272 = int(0);
                }
                else
                {
                    _runFlag_23 = _runFlag_22;
                }
                if(_runFlag_23)
                {
                    float3  _S1309 = s_primal_ctx_unproject_raydir_0(_S1288._S1265, camera_model_22, is_ray_depth_20);
                    points_11[int(2)] = make_float3 (depths_9.z) * _S1309;
                    bool _S1310 = !!_S1288._S1268;
                    int _S1311;
                    if(_S1310)
                    {
                        float3  _S1312 = s_primal_ctx_unproject_raydir_0(_S1288._S1267, camera_model_22, is_ray_depth_20);
                        points_11[int(3)] = make_float3 (depths_9.w) * _S1312;
                        _S1311 = int(2);
                        _S1295 = _S1312;
                    }
                    else
                    {
                        _S1311 = int(0);
                        _S1295 = _S1289;
                    }
                    if(_S1311 != int(2))
                    {
                        _runFlag_24 = false;
                        _S1272 = _S1311;
                    }
                    else
                    {
                        _runFlag_24 = _runFlag_23;
                    }
                    if(_runFlag_24)
                    {
                        _S1272 = int(1);
                    }
                    _runFlag_24 = _S1310;
                    _S1296 = _S1309;
                }
                else
                {
                    _runFlag_24 = false;
                    _S1295 = _S1289;
                    _S1296 = _S1289;
                }
            }
            else
            {
                _runFlag_23 = false;
                _runFlag_24 = false;
                _S1295 = _S1289;
                _S1296 = _S1289;
            }
            float3  _S1313 = _S1294;
            _S1294 = _S1295;
            _S1295 = _S1296;
            _S1291 = _S1306;
            _S1296 = _S1313;
            _S1297 = _S1304;
        }
        else
        {
            _S1272 = int(0);
            points_11[int(0)] = _S1289;
            points_11[int(1)] = _S1289;
            points_11[int(2)] = _S1289;
            points_11[int(3)] = _S1289;
            _runFlag_22 = false;
            _runFlag_23 = false;
            _runFlag_24 = false;
            _S1294 = _S1289;
            _S1295 = _S1289;
            _S1291 = false;
            _S1296 = _S1289;
            _S1297 = _S1289;
        }
        if(_S1272 != int(1))
        {
            _runFlag_25 = false;
        }
        else
        {
            _runFlag_25 = _S1290;
        }
        if(_runFlag_25)
        {
            float3  dx_5 = points_11[int(1)] - points_11[int(0)];
            float3  _S1314 = - (points_11[int(3)] - points_11[int(2)]);
            float3  _S1315 = s_primal_ctx_cross_0(dx_5, _S1314);
            bool _S1316 = (s_primal_ctx_dot_0(_S1315, _S1315)) != 0.0f;
            if(_S1316)
            {
                float _S1317 = length_0(_S1315);
                float3  _S1318 = make_float3 (_S1317);
                _S1298 = make_float3 (_S1317 * _S1317);
                _S1299 = _S1318;
            }
            else
            {
                _S1298 = _S1289;
                _S1299 = _S1289;
            }
            float3  _S1319 = _S1299;
            _S1292 = _S1316;
            _S1299 = _S1315;
            _S1300 = _S1319;
            _S1301 = dx_5;
            _S1302 = _S1314;
        }
        else
        {
            _S1292 = false;
            _S1298 = _S1289;
            _S1299 = _S1289;
            _S1300 = _S1289;
            _S1301 = _S1289;
            _S1302 = _S1289;
        }
        bool _S1320 = _runFlag_22;
        bool _S1321 = _runFlag_23;
        bool _S1322 = _runFlag_24;
        float3  _S1323 = _S1294;
        float3  _S1324 = _S1295;
        bool _S1325 = _S1291;
        float3  _S1326 = _S1296;
        float3  _S1327 = _S1297;
        _runFlag_22 = _runFlag_25;
        _runFlag_23 = _S1292;
        _S1294 = _S1298;
        _S1295 = _S1299;
        _S1296 = _S1300;
        _S1297 = _S1301;
        _S1298 = _S1302;
        _runFlag_24 = _S1303;
        _S1291 = _S1320;
        _runFlag_25 = _S1321;
        _S1292 = _S1322;
        _S1299 = _S1323;
        _S1300 = _S1324;
        _S1293 = _S1325;
        _S1301 = _S1326;
        _S1302 = _S1327;
    }
    else
    {
        _runFlag_22 = false;
        _runFlag_23 = false;
        _S1294 = _S1289;
        _S1295 = _S1289;
        _S1296 = _S1289;
        _S1297 = _S1289;
        _S1298 = _S1289;
        _runFlag_24 = false;
        _S1291 = false;
        _runFlag_25 = false;
        _S1292 = false;
        _S1299 = _S1289;
        _S1300 = _S1289;
        _S1293 = false;
        _S1301 = _S1289;
        _S1302 = _S1289;
    }
    float4  _S1328 = make_float4 (0.0f);
    float4  _S1329;
    if(_S1290)
    {
        if(_runFlag_22)
        {
            if(_runFlag_23)
            {
                float3  _S1330 = v_normal_3 / _S1294;
                float3  _S1331 = _S1295 * - _S1330;
                float3  _S1332 = _S1296 * _S1330;
                float _S1333 = _S1331.x + _S1331.y + _S1331.z;
                DiffPair_vectorx3Cfloatx2C3x3E_0 _S1334;
                (&_S1334)->primal_0 = _S1295;
                (&_S1334)->differential_0 = _S1289;
                s_bwd_length_impl_0(&_S1334, _S1333);
                _S1294 = _S1332 + _S1334.differential_0;
            }
            else
            {
                _S1294 = v_normal_3;
            }
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1335;
            (&_S1335)->primal_0 = _S1295;
            (&_S1335)->differential_0 = _S1289;
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1336;
            (&_S1336)->primal_0 = _S1295;
            (&_S1336)->differential_0 = _S1289;
            s_bwd_prop_dot_0(&_S1335, &_S1336, 0.0f);
            float3  _S1337 = _S1336.differential_0 + _S1335.differential_0 + _S1294;
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1338;
            (&_S1338)->primal_0 = _S1297;
            (&_S1338)->differential_0 = _S1289;
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1339;
            (&_S1339)->primal_0 = _S1298;
            (&_S1339)->differential_0 = _S1289;
            s_bwd_prop_cross_0(&_S1338, &_S1339, _S1337);
            float3  s_diff_dy_T_5 = - _S1339.differential_0;
            float3  _S1340 = - s_diff_dy_T_5;
            float3  _S1341 = - _S1338.differential_0;
            FixedArray<float3 , 4>  _S1342;
            _S1342[int(0)] = _S1289;
            _S1342[int(1)] = _S1289;
            _S1342[int(2)] = _S1289;
            _S1342[int(3)] = _S1289;
            _S1342[int(2)] = _S1340;
            _S1342[int(3)] = s_diff_dy_T_5;
            _S1342[int(0)] = _S1341;
            _S1342[int(1)] = _S1338.differential_0;
            points_11[int(0)] = _S1342[int(0)];
            points_11[int(1)] = _S1342[int(1)];
            points_11[int(2)] = _S1342[int(2)];
            points_11[int(3)] = _S1342[int(3)];
        }
        else
        {
            points_11[int(0)] = _S1289;
            points_11[int(1)] = _S1289;
            points_11[int(2)] = _S1289;
            points_11[int(3)] = _S1289;
        }
        if(_runFlag_24)
        {
            if(_S1291)
            {
                if(_runFlag_25)
                {
                    FixedArray<float3 , 4>  _S1343 = points_11;
                    FixedArray<float3 , 4>  _S1344 = points_11;
                    FixedArray<float3 , 4>  _S1345 = points_11;
                    FixedArray<float3 , 4>  _S1346 = points_11;
                    if(_S1292)
                    {
                        float3  _S1347 = _S1299 * _S1346[int(3)];
                        float _S1348 = _S1347.x + _S1347.y + _S1347.z;
                        float4  _S1349 = _S1328;
                        *&((&_S1349)->w) = _S1348;
                        points_11[int(0)] = _S1343[int(0)];
                        points_11[int(1)] = _S1344[int(1)];
                        points_11[int(2)] = _S1345[int(2)];
                        points_11[int(3)] = _S1289;
                        _S1329 = _S1349;
                    }
                    else
                    {
                        points_11[int(0)] = _S1343[int(0)];
                        points_11[int(1)] = _S1344[int(1)];
                        points_11[int(2)] = _S1345[int(2)];
                        points_11[int(3)] = _S1346[int(3)];
                        _S1329 = _S1328;
                    }
                    float3  _S1350 = _S1300 * points_11[int(2)];
                    float _S1351 = _S1350.x + _S1350.y + _S1350.z;
                    FixedArray<float3 , 4>  _S1352 = points_11;
                    FixedArray<float3 , 4>  _S1353 = points_11;
                    float4  _S1354 = _S1328;
                    *&((&_S1354)->z) = _S1351;
                    float4  _S1355 = _S1329 + _S1354;
                    points_11[int(0)] = points_11[int(0)];
                    points_11[int(1)] = _S1352[int(1)];
                    points_11[int(2)] = _S1289;
                    points_11[int(3)] = _S1353[int(3)];
                    _S1329 = _S1355;
                }
                else
                {
                    FixedArray<float3 , 4>  _S1356 = points_11;
                    FixedArray<float3 , 4>  _S1357 = points_11;
                    FixedArray<float3 , 4>  _S1358 = points_11;
                    points_11[int(0)] = points_11[int(0)];
                    points_11[int(1)] = _S1356[int(1)];
                    points_11[int(2)] = _S1357[int(2)];
                    points_11[int(3)] = _S1358[int(3)];
                    _S1329 = _S1328;
                }
            }
            else
            {
                FixedArray<float3 , 4>  _S1359 = points_11;
                FixedArray<float3 , 4>  _S1360 = points_11;
                FixedArray<float3 , 4>  _S1361 = points_11;
                points_11[int(0)] = points_11[int(0)];
                points_11[int(1)] = _S1359[int(1)];
                points_11[int(2)] = _S1360[int(2)];
                points_11[int(3)] = _S1361[int(3)];
                _S1329 = _S1328;
            }
            if(_S1293)
            {
                FixedArray<float3 , 4>  _S1362 = points_11;
                float3  _S1363 = _S1301 * points_11[int(1)];
                float _S1364 = _S1363.x + _S1363.y + _S1363.z;
                float4  _S1365 = _S1328;
                *&((&_S1365)->y) = _S1364;
                float4  _S1366 = _S1329 + _S1365;
                points_11[int(0)] = _S1289;
                points_11[int(1)] = _S1289;
                points_11[int(2)] = _S1289;
                points_11[int(3)] = _S1289;
                _S1294 = _S1362[int(0)];
                _S1329 = _S1366;
            }
            else
            {
                FixedArray<float3 , 4>  _S1367 = points_11;
                FixedArray<float3 , 4>  _S1368 = points_11;
                FixedArray<float3 , 4>  _S1369 = points_11;
                points_11[int(0)] = points_11[int(0)];
                points_11[int(1)] = _S1367[int(1)];
                points_11[int(2)] = _S1368[int(2)];
                points_11[int(3)] = _S1369[int(3)];
                _S1294 = _S1289;
            }
            float3  _S1370 = _S1302 * (points_11[int(0)] + _S1294);
            float _S1371 = _S1370.x + _S1370.y + _S1370.z;
            float4  _S1372 = _S1328;
            *&((&_S1372)->x) = _S1371;
            _S1329 = _S1329 + _S1372;
        }
        else
        {
            _S1329 = _S1328;
        }
    }
    else
    {
        _S1329 = _S1328;
    }
    *v_depths_4 = _S1329;
    return;
}

inline __device__ float ray_depth_to_linear_depth_factor_prism(float2  pix_center_12, float4  intrins_21, FixedArray<float, 8>  dist_coeffs_25, int camera_model_23)
{
    float _S1373;
    for(;;)
    {
        float2  uv_63 = (pix_center_12 - float2 {intrins_21.z, intrins_21.w}) / float2 {intrins_21.x, intrins_21.y};
        FixedArray<float, 8>  _S1374 = dist_coeffs_25;
        float2  uv_u_30;
        bool _S1375 = undistort_point_2(uv_63, &_S1374, int(12), &uv_u_30);
        if(!_S1375)
        {
            _S1373 = 0.0f;
            break;
        }
        float3  raydir_16 = unproject_raydir_0(uv_u_30, camera_model_23, false);
        _S1373 = float((F32_sign((raydir_16.z)))) / length_0(raydir_16);
        break;
    }
    return _S1373;
}

inline __device__ float depth_normal_loss_prism(float2  pix_center_13, float4  intrins_22, FixedArray<float, 8>  dist_coeffs_26, int camera_model_24, bool is_ray_depth_21, float4  depths_10, float3  gt_normal_4)
{
    float _S1376;
    for(;;)
    {
        float3  _S1377;
        float3  * _S1378;
        float3  * _S1379;
        float3  * _S1380;
        float3  * _S1381;
        int _S1382;
        FixedArray<float3 , 5>  points_12;
        for(;;)
        {
            float2  _S1383 = float2 {intrins_22.z, intrins_22.w};
            float2  _S1384 = float2 {intrins_22.x, intrins_22.y};
            float2  uv_64 = (pix_center_13 + make_float2 (-1.0f, -0.0f) - _S1383) / _S1384;
            FixedArray<float, 8>  _S1385 = dist_coeffs_26;
            float2  uv_u_31;
            bool _S1386 = undistort_point_2(uv_64, &_S1385, int(12), &uv_u_31);
            float3  _S1387 = make_float3 (0.0f);
            if(!_S1386)
            {
                _S1382 = int(0);
                _S1381 = nullptr;
                _S1380 = nullptr;
                _S1379 = nullptr;
                _S1378 = nullptr;
                _S1377 = _S1387;
                break;
            }
            float3  raydir_17 = unproject_raydir_0(uv_u_31, camera_model_24, is_ray_depth_21);
            points_12[int(0)] = make_float3 (depths_10.x) * raydir_17;
            float2  uv_65 = (pix_center_13 + make_float2 (1.0f, -0.0f) - _S1383) / _S1384;
            FixedArray<float, 8>  _S1388 = dist_coeffs_26;
            float2  uv_u_32;
            bool _S1389 = undistort_point_2(uv_65, &_S1388, int(12), &uv_u_32);
            if(!_S1389)
            {
                _S1382 = int(0);
                _S1381 = nullptr;
                _S1380 = &points_12[int(0)];
                _S1379 = nullptr;
                _S1378 = nullptr;
                _S1377 = _S1387;
                break;
            }
            float3  raydir_18 = unproject_raydir_0(uv_u_32, camera_model_24, is_ray_depth_21);
            points_12[int(1)] = make_float3 (depths_10.y) * raydir_18;
            float2  uv_66 = (pix_center_13 + make_float2 (0.0f, -1.0f) - _S1383) / _S1384;
            FixedArray<float, 8>  _S1390 = dist_coeffs_26;
            float2  uv_u_33;
            bool _S1391 = undistort_point_2(uv_66, &_S1390, int(12), &uv_u_33);
            if(!_S1391)
            {
                _S1382 = int(0);
                _S1381 = &points_12[int(1)];
                _S1380 = &points_12[int(0)];
                _S1379 = nullptr;
                _S1378 = nullptr;
                _S1377 = _S1387;
                break;
            }
            float3  raydir_19 = unproject_raydir_0(uv_u_33, camera_model_24, is_ray_depth_21);
            points_12[int(2)] = make_float3 (depths_10.z) * raydir_19;
            float2  uv_67 = (pix_center_13 + make_float2 (0.0f, 1.0f) - _S1383) / _S1384;
            FixedArray<float, 8>  _S1392 = dist_coeffs_26;
            float2  uv_u_34;
            bool _S1393 = undistort_point_2(uv_67, &_S1392, int(12), &uv_u_34);
            if(!_S1393)
            {
                _S1382 = int(0);
                _S1381 = &points_12[int(1)];
                _S1380 = &points_12[int(0)];
                _S1379 = nullptr;
                _S1378 = &points_12[int(2)];
                _S1377 = _S1387;
                break;
            }
            float3  raydir_20 = unproject_raydir_0(uv_u_34, camera_model_24, is_ray_depth_21);
            points_12[int(3)] = make_float3 (depths_10.w) * raydir_20;
            float2  uv_68 = (pix_center_13 + make_float2 (0.0f) * make_float2 (0.0f, 3.0f) - _S1383) / _S1384;
            FixedArray<float, 8>  _S1394 = dist_coeffs_26;
            float2  uv_u_35;
            bool _S1395 = undistort_point_2(uv_68, &_S1394, int(12), &uv_u_35);
            if(!_S1395)
            {
                _S1382 = int(0);
                _S1381 = &points_12[int(1)];
                _S1380 = &points_12[int(0)];
                _S1379 = &points_12[int(3)];
                _S1378 = &points_12[int(2)];
                _S1377 = _S1387;
                break;
            }
            float3  raydir_21 = unproject_raydir_0(uv_u_35, camera_model_24, is_ray_depth_21);
            _S1382 = int(1);
            _S1381 = &points_12[int(1)];
            _S1380 = &points_12[int(0)];
            _S1379 = &points_12[int(3)];
            _S1378 = &points_12[int(2)];
            _S1377 = raydir_21;
            break;
        }
        if(_S1382 != int(1))
        {
            _S1376 = 0.0f;
            break;
        }
        float3  normal_14 = cross_0(*_S1381 - *_S1380, - (*_S1379 - *_S1378));
        float3  normal_15;
        if((dot_0(normal_14, normal_14)) != 0.0f)
        {
            normal_15 = normalize_0(normal_14);
        }
        else
        {
            normal_15 = normal_14;
        }
        float3  _S1396;
        if((dot_0(gt_normal_4, gt_normal_4)) != 0.0f)
        {
            _S1396 = normalize_0(gt_normal_4);
        }
        else
        {
            _S1396 = gt_normal_4;
        }
        _S1376 = (1.0f - dot_0(normal_15, _S1396) + 0.00100000004749745f) / ((F32_max((dot_0(normal_15, - normalize_0(_S1377))), (0.0f))) + 0.00100000004749745f);
        break;
    }
    return _S1376;
}

struct s_bwd_prop_depth_normal_loss_Intermediates_2
{
    float2  _S1397;
    bool _S1398;
    float2  _S1399;
    bool _S1400;
    float2  _S1401;
    bool _S1402;
    float2  _S1403;
    bool _S1404;
    float2  _S1405;
    bool _S1406;
};

inline __device__ void depth_normal_loss_vjp_prism(float2  pix_center_14, float4  intrins_23, FixedArray<float, 8>  dist_coeffs_27, int camera_model_25, bool is_ray_depth_22, float4  depths_11, float3  gt_normal_5, float v_loss_2, float4  * v_depths_5, float3  * v_gt_normal_2)
{
    float2  _S1407 = make_float2 (0.0f);
    s_bwd_prop_depth_normal_loss_Intermediates_2 _S1408;
    (&_S1408)->_S1397 = _S1407;
    (&_S1408)->_S1398 = false;
    (&_S1408)->_S1399 = _S1407;
    (&_S1408)->_S1400 = false;
    (&_S1408)->_S1401 = _S1407;
    (&_S1408)->_S1402 = false;
    (&_S1408)->_S1403 = _S1407;
    (&_S1408)->_S1404 = false;
    (&_S1408)->_S1405 = _S1407;
    (&_S1408)->_S1406 = false;
    (&_S1408)->_S1399 = _S1407;
    (&_S1408)->_S1400 = false;
    (&_S1408)->_S1401 = _S1407;
    (&_S1408)->_S1402 = false;
    (&_S1408)->_S1403 = _S1407;
    (&_S1408)->_S1404 = false;
    (&_S1408)->_S1405 = _S1407;
    (&_S1408)->_S1406 = false;
    float2  _S1409 = float2 {intrins_23.z, intrins_23.w};
    float2  _S1410 = float2 {intrins_23.x, intrins_23.y};
    float2  uv_69 = (pix_center_14 + make_float2 (-1.0f, -0.0f) - _S1409) / _S1410;
    float2  _S1411 = _S1407;
    FixedArray<float, 8>  _S1412 = dist_coeffs_27;
    bool _S1413 = undistort_point_2(uv_69, &_S1412, int(12), &_S1411);
    (&_S1408)->_S1397 = _S1411;
    (&_S1408)->_S1398 = _S1413;
    bool _S1414 = !!_S1413;
    bool _runFlag_26;
    if(_S1414)
    {
        float2  uv_70 = (pix_center_14 + make_float2 (1.0f, -0.0f) - _S1409) / _S1410;
        float2  _S1415 = _S1407;
        FixedArray<float, 8>  _S1416 = dist_coeffs_27;
        bool _S1417 = undistort_point_2(uv_70, &_S1416, int(12), &_S1415);
        (&_S1408)->_S1399 = _S1415;
        (&_S1408)->_S1400 = _S1417;
        if(!_S1417)
        {
            _runFlag_26 = false;
        }
        else
        {
            _runFlag_26 = _S1414;
        }
        if(_runFlag_26)
        {
            float2  uv_71 = (pix_center_14 + make_float2 (0.0f, -1.0f) - _S1409) / _S1410;
            float2  _S1418 = _S1407;
            FixedArray<float, 8>  _S1419 = dist_coeffs_27;
            bool _S1420 = undistort_point_2(uv_71, &_S1419, int(12), &_S1418);
            (&_S1408)->_S1401 = _S1418;
            (&_S1408)->_S1402 = _S1420;
            if(!_S1420)
            {
                _runFlag_26 = false;
            }
            if(_runFlag_26)
            {
                float2  uv_72 = (pix_center_14 + make_float2 (0.0f, 1.0f) - _S1409) / _S1410;
                float2  _S1421 = _S1407;
                FixedArray<float, 8>  _S1422 = dist_coeffs_27;
                bool _S1423 = undistort_point_2(uv_72, &_S1422, int(12), &_S1421);
                (&_S1408)->_S1403 = _S1421;
                (&_S1408)->_S1404 = _S1423;
                if(!_S1423)
                {
                    _runFlag_26 = false;
                }
                if(_runFlag_26)
                {
                    float2  uv_73 = (pix_center_14 - _S1409) / _S1410;
                    float2  _S1424 = _S1407;
                    FixedArray<float, 8>  _S1425 = dist_coeffs_27;
                    bool _S1426 = undistort_point_2(uv_73, &_S1425, int(12), &_S1424);
                    (&_S1408)->_S1405 = _S1424;
                    (&_S1408)->_S1406 = _S1426;
                }
            }
        }
    }
    s_bwd_prop_depth_normal_loss_Intermediates_2 _S1427 = _S1408;
    float3  _S1428 = make_float3 (0.0f);
    bool _S1429 = !!_S1408._S1398;
    bool _runFlag_27;
    bool _runFlag_28;
    bool _runFlag_29;
    int _S1430;
    float3  raydir_22;
    float3  _S1431;
    float3  _S1432;
    float3  _S1433;
    float3  _S1434;
    FixedArray<float3 , 5>  points_13;
    if(_S1429)
    {
        float3  _S1435 = s_primal_ctx_unproject_raydir_0(_S1427._S1397, camera_model_25, is_ray_depth_22);
        float3  _S1436 = make_float3 (depths_11.x) * _S1435;
        if(!_S1427._S1400)
        {
            _runFlag_26 = false;
        }
        else
        {
            _runFlag_26 = _S1429;
        }
        if(_runFlag_26)
        {
            float3  _S1437 = s_primal_ctx_unproject_raydir_0(_S1427._S1399, camera_model_25, is_ray_depth_22);
            float3  _S1438 = make_float3 (depths_11.y) * _S1437;
            if(!_S1427._S1402)
            {
                _runFlag_27 = false;
            }
            else
            {
                _runFlag_27 = _runFlag_26;
            }
            if(_runFlag_27)
            {
                float3  _S1439 = s_primal_ctx_unproject_raydir_0(_S1427._S1401, camera_model_25, is_ray_depth_22);
                float3  _S1440 = make_float3 (depths_11.z) * _S1439;
                if(!_S1427._S1404)
                {
                    _runFlag_28 = false;
                }
                else
                {
                    _runFlag_28 = _runFlag_27;
                }
                if(_runFlag_28)
                {
                    float3  _S1441 = s_primal_ctx_unproject_raydir_0(_S1427._S1403, camera_model_25, is_ray_depth_22);
                    float3  _S1442 = make_float3 (depths_11.w) * _S1441;
                    if(!_S1427._S1406)
                    {
                        _runFlag_29 = false;
                    }
                    else
                    {
                        _runFlag_29 = _runFlag_28;
                    }
                    if(_runFlag_29)
                    {
                        float3  _S1443 = s_primal_ctx_unproject_raydir_0(_S1427._S1405, camera_model_25, is_ray_depth_22);
                        _S1430 = int(1);
                        raydir_22 = _S1443;
                    }
                    else
                    {
                        _S1430 = int(0);
                        raydir_22 = _S1441;
                    }
                    points_13[int(0)] = _S1436;
                    points_13[int(1)] = _S1438;
                    points_13[int(2)] = _S1440;
                    points_13[int(3)] = _S1442;
                    points_13[int(4)] = _S1428;
                    _S1431 = _S1441;
                }
                else
                {
                    _S1430 = int(0);
                    raydir_22 = _S1439;
                    points_13[int(0)] = _S1436;
                    points_13[int(1)] = _S1438;
                    points_13[int(2)] = _S1440;
                    points_13[int(3)] = _S1428;
                    points_13[int(4)] = _S1428;
                    _S1431 = _S1428;
                }
                _S1432 = _S1439;
            }
            else
            {
                _S1430 = int(0);
                raydir_22 = _S1437;
                points_13[int(0)] = _S1436;
                points_13[int(1)] = _S1438;
                points_13[int(2)] = _S1428;
                points_13[int(3)] = _S1428;
                points_13[int(4)] = _S1428;
                _runFlag_28 = false;
                _S1431 = _S1428;
                _S1432 = _S1428;
            }
            _S1433 = _S1437;
        }
        else
        {
            _S1430 = int(0);
            raydir_22 = _S1435;
            points_13[int(0)] = _S1436;
            points_13[int(1)] = _S1428;
            points_13[int(2)] = _S1428;
            points_13[int(3)] = _S1428;
            points_13[int(4)] = _S1428;
            _runFlag_27 = false;
            _runFlag_28 = false;
            _S1431 = _S1428;
            _S1432 = _S1428;
            _S1433 = _S1428;
        }
        _S1434 = _S1435;
    }
    else
    {
        _S1430 = int(0);
        points_13[int(0)] = _S1428;
        points_13[int(1)] = _S1428;
        points_13[int(2)] = _S1428;
        points_13[int(3)] = _S1428;
        points_13[int(4)] = _S1428;
        _runFlag_26 = false;
        _runFlag_27 = false;
        _runFlag_28 = false;
        _S1431 = _S1428;
        _S1432 = _S1428;
        _S1433 = _S1428;
        _S1434 = _S1428;
    }
    bool _S1444 = !(_S1430 != int(1));
    bool _S1445;
    float3  normal_16;
    float3  _S1446;
    float3  _S1447;
    float3  _S1448;
    float3  _S1449;
    float _S1450;
    float _S1451;
    float _S1452;
    float _S1453;
    if(_S1444)
    {
        float3  dx_6 = points_13[int(1)] - points_13[int(0)];
        float3  _S1454 = - (points_13[int(3)] - points_13[int(2)]);
        float3  _S1455 = s_primal_ctx_cross_0(dx_6, _S1454);
        bool _S1456 = (s_primal_ctx_dot_0(_S1455, _S1455)) != 0.0f;
        if(_S1456)
        {
            normal_16 = normalize_0(_S1455);
        }
        else
        {
            normal_16 = _S1455;
        }
        bool _S1457 = (s_primal_ctx_dot_0(gt_normal_5, gt_normal_5)) != 0.0f;
        if(_S1457)
        {
            _S1446 = normalize_0(gt_normal_5);
        }
        else
        {
            _S1446 = gt_normal_5;
        }
        float3  _S1458 = - normalize_0(raydir_22);
        float _S1459 = s_primal_ctx_dot_0(normal_16, _S1458);
        float _S1460 = 1.0f - s_primal_ctx_dot_0(normal_16, _S1446) + 0.00100000004749745f;
        float _S1461 = (F32_max((_S1459), (0.0f))) + 0.00100000004749745f;
        _S1450 = _S1461 * _S1461;
        _S1451 = _S1460;
        _S1452 = _S1461;
        _S1453 = _S1459;
        raydir_22 = normal_16;
        normal_16 = _S1458;
        _runFlag_29 = _S1457;
        _S1445 = _S1456;
        _S1447 = _S1455;
        _S1448 = dx_6;
        _S1449 = _S1454;
    }
    else
    {
        _S1450 = 0.0f;
        _S1451 = 0.0f;
        _S1452 = 0.0f;
        _S1453 = 0.0f;
        raydir_22 = _S1428;
        normal_16 = _S1428;
        _S1446 = _S1428;
        _runFlag_29 = false;
        _S1445 = false;
        _S1447 = _S1428;
        _S1448 = _S1428;
        _S1449 = _S1428;
    }
    float4  _S1462 = make_float4 (0.0f);
    if(_S1444)
    {
        float _S1463 = v_loss_2 / _S1450;
        float _S1464 = _S1451 * - _S1463;
        float s_diff_num_T_2 = _S1452 * _S1463;
        DiffPair_float_0 _S1465;
        (&_S1465)->primal_0 = _S1453;
        (&_S1465)->differential_0 = 0.0f;
        DiffPair_float_0 _S1466;
        (&_S1466)->primal_0 = 0.0f;
        (&_S1466)->differential_0 = 0.0f;
        _d_max_0(&_S1465, &_S1466, _S1464);
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1467;
        (&_S1467)->primal_0 = raydir_22;
        (&_S1467)->differential_0 = _S1428;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1468;
        (&_S1468)->primal_0 = normal_16;
        (&_S1468)->differential_0 = _S1428;
        s_bwd_prop_dot_0(&_S1467, &_S1468, _S1465.differential_0);
        float _S1469 = - s_diff_num_T_2;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1470;
        (&_S1470)->primal_0 = raydir_22;
        (&_S1470)->differential_0 = _S1428;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1471;
        (&_S1471)->primal_0 = _S1446;
        (&_S1471)->differential_0 = _S1428;
        s_bwd_prop_dot_0(&_S1470, &_S1471, _S1469);
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1472 = _S1471;
        float3  _S1473 = _S1467.differential_0 + _S1470.differential_0;
        if(_runFlag_29)
        {
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1474;
            (&_S1474)->primal_0 = gt_normal_5;
            (&_S1474)->differential_0 = _S1428;
            s_bwd_normalize_impl_0(&_S1474, _S1472.differential_0);
            raydir_22 = _S1474.differential_0;
        }
        else
        {
            raydir_22 = _S1472.differential_0;
        }
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1475;
        (&_S1475)->primal_0 = gt_normal_5;
        (&_S1475)->differential_0 = _S1428;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1476;
        (&_S1476)->primal_0 = gt_normal_5;
        (&_S1476)->differential_0 = _S1428;
        s_bwd_prop_dot_0(&_S1475, &_S1476, 0.0f);
        float3  _S1477 = _S1476.differential_0 + _S1475.differential_0 + raydir_22;
        if(_S1445)
        {
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1478;
            (&_S1478)->primal_0 = _S1447;
            (&_S1478)->differential_0 = _S1428;
            s_bwd_normalize_impl_0(&_S1478, _S1473);
            raydir_22 = _S1478.differential_0;
        }
        else
        {
            raydir_22 = _S1473;
        }
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1479;
        (&_S1479)->primal_0 = _S1447;
        (&_S1479)->differential_0 = _S1428;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1480;
        (&_S1480)->primal_0 = _S1447;
        (&_S1480)->differential_0 = _S1428;
        s_bwd_prop_dot_0(&_S1479, &_S1480, 0.0f);
        float3  _S1481 = _S1480.differential_0 + _S1479.differential_0 + raydir_22;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1482;
        (&_S1482)->primal_0 = _S1448;
        (&_S1482)->differential_0 = _S1428;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1483;
        (&_S1483)->primal_0 = _S1449;
        (&_S1483)->differential_0 = _S1428;
        s_bwd_prop_cross_0(&_S1482, &_S1483, _S1481);
        float3  s_diff_dy_T_6 = - _S1483.differential_0;
        float3  _S1484 = - s_diff_dy_T_6;
        float3  _S1485 = - _S1482.differential_0;
        FixedArray<float3 , 5>  _S1486;
        _S1486[int(0)] = _S1428;
        _S1486[int(1)] = _S1428;
        _S1486[int(2)] = _S1428;
        _S1486[int(3)] = _S1428;
        _S1486[int(4)] = _S1428;
        _S1486[int(2)] = _S1484;
        _S1486[int(3)] = s_diff_dy_T_6;
        _S1486[int(0)] = _S1485;
        _S1486[int(1)] = _S1482.differential_0;
        points_13[int(0)] = _S1486[int(0)];
        points_13[int(1)] = _S1486[int(1)];
        points_13[int(2)] = _S1486[int(2)];
        points_13[int(3)] = _S1486[int(3)];
        points_13[int(4)] = _S1486[int(4)];
        raydir_22 = _S1477;
    }
    else
    {
        points_13[int(0)] = _S1428;
        points_13[int(1)] = _S1428;
        points_13[int(2)] = _S1428;
        points_13[int(3)] = _S1428;
        points_13[int(4)] = _S1428;
        raydir_22 = _S1428;
    }
    float4  _S1487;
    if(_S1429)
    {
        if(_runFlag_26)
        {
            if(_runFlag_27)
            {
                if(_runFlag_28)
                {
                    FixedArray<float3 , 5>  _S1488 = points_13;
                    FixedArray<float3 , 5>  _S1489 = points_13;
                    FixedArray<float3 , 5>  _S1490 = points_13;
                    float3  _S1491 = _S1431 * points_13[int(3)];
                    float _S1492 = _S1491.x + _S1491.y + _S1491.z;
                    float4  _S1493 = _S1462;
                    *&((&_S1493)->w) = _S1492;
                    points_13[int(0)] = _S1428;
                    points_13[int(1)] = _S1428;
                    points_13[int(2)] = _S1428;
                    points_13[int(3)] = _S1428;
                    points_13[int(4)] = _S1428;
                    _S1431 = _S1490[int(2)];
                    normal_16 = _S1488[int(0)];
                    _S1446 = _S1489[int(1)];
                    _S1487 = _S1493;
                }
                else
                {
                    FixedArray<float3 , 5>  _S1494 = points_13;
                    FixedArray<float3 , 5>  _S1495 = points_13;
                    FixedArray<float3 , 5>  _S1496 = points_13;
                    FixedArray<float3 , 5>  _S1497 = points_13;
                    points_13[int(0)] = points_13[int(0)];
                    points_13[int(1)] = _S1494[int(1)];
                    points_13[int(2)] = _S1495[int(2)];
                    points_13[int(3)] = _S1496[int(3)];
                    points_13[int(4)] = _S1497[int(4)];
                    _S1431 = _S1428;
                    normal_16 = _S1428;
                    _S1446 = _S1428;
                    _S1487 = _S1462;
                }
                float3  _S1498 = _S1432 * (points_13[int(2)] + _S1431);
                float _S1499 = _S1498.x + _S1498.y + _S1498.z;
                float3  _S1500 = points_13[int(0)] + normal_16;
                float3  _S1501 = points_13[int(1)] + _S1446;
                float4  _S1502 = _S1462;
                *&((&_S1502)->z) = _S1499;
                float4  _S1503 = _S1487 + _S1502;
                points_13[int(0)] = _S1428;
                points_13[int(1)] = _S1428;
                points_13[int(2)] = _S1428;
                points_13[int(3)] = _S1428;
                points_13[int(4)] = _S1428;
                _S1431 = _S1501;
                _S1432 = _S1500;
                _S1487 = _S1503;
            }
            else
            {
                FixedArray<float3 , 5>  _S1504 = points_13;
                FixedArray<float3 , 5>  _S1505 = points_13;
                FixedArray<float3 , 5>  _S1506 = points_13;
                FixedArray<float3 , 5>  _S1507 = points_13;
                points_13[int(0)] = points_13[int(0)];
                points_13[int(1)] = _S1504[int(1)];
                points_13[int(2)] = _S1505[int(2)];
                points_13[int(3)] = _S1506[int(3)];
                points_13[int(4)] = _S1507[int(4)];
                _S1431 = _S1428;
                _S1432 = _S1428;
                _S1487 = _S1462;
            }
            float3  _S1508 = _S1433 * (points_13[int(1)] + _S1431);
            float _S1509 = _S1508.x + _S1508.y + _S1508.z;
            float3  _S1510 = points_13[int(0)] + _S1432;
            float4  _S1511 = _S1462;
            *&((&_S1511)->y) = _S1509;
            float4  _S1512 = _S1487 + _S1511;
            points_13[int(0)] = _S1428;
            points_13[int(1)] = _S1428;
            points_13[int(2)] = _S1428;
            points_13[int(3)] = _S1428;
            points_13[int(4)] = _S1428;
            _S1431 = _S1510;
            _S1487 = _S1512;
        }
        else
        {
            FixedArray<float3 , 5>  _S1513 = points_13;
            FixedArray<float3 , 5>  _S1514 = points_13;
            FixedArray<float3 , 5>  _S1515 = points_13;
            FixedArray<float3 , 5>  _S1516 = points_13;
            points_13[int(0)] = points_13[int(0)];
            points_13[int(1)] = _S1513[int(1)];
            points_13[int(2)] = _S1514[int(2)];
            points_13[int(3)] = _S1515[int(3)];
            points_13[int(4)] = _S1516[int(4)];
            _S1431 = _S1428;
            _S1487 = _S1462;
        }
        float3  _S1517 = _S1434 * (points_13[int(0)] + _S1431);
        float _S1518 = _S1517.x + _S1517.y + _S1517.z;
        float4  _S1519 = _S1462;
        *&((&_S1519)->x) = _S1518;
        _S1487 = _S1487 + _S1519;
    }
    else
    {
        _S1487 = _S1462;
    }
    *v_depths_5 = _S1487;
    *v_gt_normal_2 = raydir_22;
    return;
}

inline __device__ float3  generate_ray_d2n_polar(float2  pix_pos_9, float4  intrins_24, FixedArray<float, 58>  dist_coeffs_28, int camera_model_26, bool is_ray_depth_23)
{
    float3  _S1520;
    for(;;)
    {
        float2  uv_74 = (pix_pos_9 - float2 {intrins_24.z, intrins_24.w}) / float2 {intrins_24.x, intrins_24.y};
        FixedArray<float, 58>  _S1521 = dist_coeffs_28;
        float2  uv_u_36;
        bool _S1522 = undistort_point_3(uv_74, &_S1521, int(12), &uv_u_36);
        if(!_S1522)
        {
            int3  _S1523 = make_int3 (int(0));
            float3  _S1524 = make_float3 ((float)_S1523.x, (float)_S1523.y, (float)_S1523.z);
            _S1520 = _S1524;
            break;
        }
        _S1520 = unproject_raydir_0(uv_u_36, camera_model_26, is_ray_depth_23);
        break;
    }
    return _S1520;
}

inline __device__ float3  depth_to_point_polar(float2  pix_pos_10, float4  intrins_25, FixedArray<float, 58>  dist_coeffs_29, int camera_model_27, bool is_ray_depth_24, float depth_8)
{
    float3  _S1525;
    for(;;)
    {
        float2  uv_75 = (pix_pos_10 - float2 {intrins_25.z, intrins_25.w}) / float2 {intrins_25.x, intrins_25.y};
        FixedArray<float, 58>  _S1526 = dist_coeffs_29;
        float2  uv_u_37;
        bool _S1527 = undistort_point_3(uv_75, &_S1526, int(12), &uv_u_37);
        if(!_S1527)
        {
            _S1525 = make_float3 (0.0f);
            break;
        }
        if(camera_model_27 == int(4))
        {
            _S1525 = make_float3 (uv_75.x, uv_75.y, depth_8);
            break;
        }
        _S1525 = make_float3 (depth_8) * unproject_raydir_0(uv_u_37, camera_model_27, is_ray_depth_24);
        break;
    }
    return _S1525;
}

struct s_bwd_prop_depth_to_point_Intermediates_3
{
    float2  _S1528;
    bool _S1529;
};

inline __device__ float depth_to_point_vjp_polar(float2  pix_pos_11, float4  intrins_26, FixedArray<float, 58>  dist_coeffs_30, int camera_model_28, bool is_ray_depth_25, float depth_9, float3  v_point_3)
{
    float2  _S1530 = make_float2 (0.0f);
    s_bwd_prop_depth_to_point_Intermediates_3 _S1531;
    (&_S1531)->_S1528 = _S1530;
    (&_S1531)->_S1529 = false;
    float2  uv_76 = (pix_pos_11 - float2 {intrins_26.z, intrins_26.w}) / float2 {intrins_26.x, intrins_26.y};
    float2  _S1532 = _S1530;
    FixedArray<float, 58>  _S1533 = dist_coeffs_30;
    bool _S1534 = undistort_point_3(uv_76, &_S1533, int(12), &_S1532);
    (&_S1531)->_S1528 = _S1532;
    (&_S1531)->_S1529 = _S1534;
    s_bwd_prop_depth_to_point_Intermediates_3 _S1535 = _S1531;
    float3  _S1536 = make_float3 (0.0f);
    bool _S1537 = !!_S1531._S1529;
    bool _runFlag_30;
    bool _S1538;
    float3  _S1539;
    if(_S1537)
    {
        bool _S1540 = camera_model_28 == int(4);
        if(_S1540)
        {
            _runFlag_30 = false;
        }
        else
        {
            _runFlag_30 = _S1537;
        }
        if(_runFlag_30)
        {
            _S1539 = s_primal_ctx_unproject_raydir_0(_S1535._S1528, camera_model_28, is_ray_depth_25);
        }
        else
        {
            _S1539 = _S1536;
        }
        _S1538 = _S1540;
    }
    else
    {
        _runFlag_30 = false;
        _S1539 = _S1536;
        _S1538 = false;
    }
    float _S1541;
    if(_S1537)
    {
        float3  _S1542;
        if(_runFlag_30)
        {
            float3  _S1543 = _S1539 * v_point_3;
            _S1539 = _S1536;
            _S1542 = _S1543;
        }
        else
        {
            _S1539 = v_point_3;
            _S1542 = _S1536;
        }
        if(_S1538)
        {
            _S1541 = _S1539.z;
        }
        else
        {
            _S1541 = 0.0f;
        }
        _S1539 = _S1542;
    }
    else
    {
        _S1539 = _S1536;
        _S1541 = 0.0f;
    }
    return _S1539.x + _S1539.y + _S1539.z + _S1541;
}

inline __device__ float3  depth_to_normal_polar(float2  pix_center_15, float4  intrins_27, FixedArray<float, 58>  dist_coeffs_31, int camera_model_29, bool is_ray_depth_26, float4  depths_12)
{
    float3  normal_17;
    for(;;)
    {
        bool _S1544;
        if((depths_12.x) == 0.0f)
        {
            _S1544 = true;
        }
        else
        {
            _S1544 = (depths_12.y) == 0.0f;
        }
        if(_S1544)
        {
            _S1544 = true;
        }
        else
        {
            _S1544 = (depths_12.z) == 0.0f;
        }
        if(_S1544)
        {
            _S1544 = true;
        }
        else
        {
            _S1544 = (depths_12.w) == 0.0f;
        }
        if(_S1544)
        {
            normal_17 = make_float3 (0.0f);
            break;
        }
        float3  * _S1545;
        float3  * _S1546;
        float3  * _S1547;
        float3  * _S1548;
        int _S1549;
        FixedArray<float3 , 4>  points_14;
        for(;;)
        {
            float2  _S1550 = float2 {intrins_27.z, intrins_27.w};
            float2  _S1551 = float2 {intrins_27.x, intrins_27.y};
            float2  uv_77 = (pix_center_15 + make_float2 (-1.0f, -0.0f) - _S1550) / _S1551;
            FixedArray<float, 58>  _S1552 = dist_coeffs_31;
            float2  uv_u_38;
            bool _S1553 = undistort_point_3(uv_77, &_S1552, int(12), &uv_u_38);
            if(!_S1553)
            {
                float3  _S1554 = make_float3 (0.0f);
                _S1549 = int(0);
                _S1548 = nullptr;
                _S1547 = nullptr;
                _S1546 = nullptr;
                _S1545 = nullptr;
                normal_17 = _S1554;
                break;
            }
            points_14[int(0)] = make_float3 (depths_12.x) * unproject_raydir_0(uv_u_38, camera_model_29, is_ray_depth_26);
            for(;;)
            {
                float2  uv_78 = (pix_center_15 + make_float2 (1.0f, -0.0f) - _S1550) / _S1551;
                FixedArray<float, 58>  _S1555 = dist_coeffs_31;
                float2  uv_u_39;
                bool _S1556 = undistort_point_3(uv_78, &_S1555, int(12), &uv_u_39);
                if(!_S1556)
                {
                    float3  _S1557 = make_float3 (0.0f);
                    _S1549 = int(0);
                    _S1548 = nullptr;
                    normal_17 = _S1557;
                    break;
                }
                points_14[int(1)] = make_float3 (depths_12.y) * unproject_raydir_0(uv_u_39, camera_model_29, is_ray_depth_26);
                _S1549 = int(2);
                _S1548 = &points_14[int(1)];
                break;
            }
            if(_S1549 != int(2))
            {
                _S1547 = &points_14[int(0)];
                _S1546 = nullptr;
                _S1545 = nullptr;
                break;
            }
            float2  uv_79 = (pix_center_15 + make_float2 (0.0f, -1.0f) - _S1550) / _S1551;
            FixedArray<float, 58>  _S1558 = dist_coeffs_31;
            float2  uv_u_40;
            bool _S1559 = undistort_point_3(uv_79, &_S1558, int(12), &uv_u_40);
            if(!_S1559)
            {
                float3  _S1560 = make_float3 (0.0f);
                _S1549 = int(0);
                _S1547 = &points_14[int(0)];
                _S1546 = nullptr;
                _S1545 = nullptr;
                normal_17 = _S1560;
                break;
            }
            points_14[int(2)] = make_float3 (depths_12.z) * unproject_raydir_0(uv_u_40, camera_model_29, is_ray_depth_26);
            for(;;)
            {
                float2  uv_80 = (pix_center_15 + make_float2 (0.0f, 1.0f) - _S1550) / _S1551;
                FixedArray<float, 58>  _S1561 = dist_coeffs_31;
                float2  uv_u_41;
                bool _S1562 = undistort_point_3(uv_80, &_S1561, int(12), &uv_u_41);
                if(!_S1562)
                {
                    float3  _S1563 = make_float3 (0.0f);
                    _S1549 = int(0);
                    _S1547 = nullptr;
                    normal_17 = _S1563;
                    break;
                }
                points_14[int(3)] = make_float3 (depths_12.w) * unproject_raydir_0(uv_u_41, camera_model_29, is_ray_depth_26);
                _S1549 = int(2);
                _S1547 = &points_14[int(3)];
                break;
            }
            if(_S1549 != int(2))
            {
                float3  * _S1564 = _S1547;
                _S1547 = &points_14[int(0)];
                _S1546 = _S1564;
                _S1545 = &points_14[int(2)];
                break;
            }
            float3  * _S1565 = _S1547;
            _S1549 = int(1);
            _S1547 = &points_14[int(0)];
            _S1546 = _S1565;
            _S1545 = &points_14[int(2)];
            break;
        }
        if(_S1549 != int(1))
        {
            break;
        }
        float3  normal_18 = cross_0(*_S1548 - *_S1547, - (*_S1546 - *_S1545));
        if((dot_0(normal_18, normal_18)) != 0.0f)
        {
            normal_17 = normal_18 / make_float3 (length_0(normal_18));
        }
        else
        {
            normal_17 = normal_18;
        }
        break;
    }
    return normal_17;
}

struct s_bwd_prop_depth_to_normal_Intermediates_3
{
    float2  _S1566;
    bool _S1567;
    float2  _S1568;
    bool _S1569;
    float2  _S1570;
    bool _S1571;
    float2  _S1572;
    bool _S1573;
};

inline __device__ void depth_to_normal_vjp_polar(float2  pix_center_16, float4  intrins_28, FixedArray<float, 58>  dist_coeffs_32, int camera_model_30, bool is_ray_depth_27, float4  depths_13, float3  v_normal_4, float4  * v_depths_6)
{
    float2  _S1574 = make_float2 (0.0f);
    s_bwd_prop_depth_to_normal_Intermediates_3 _S1575;
    (&_S1575)->_S1566 = _S1574;
    (&_S1575)->_S1567 = false;
    (&_S1575)->_S1568 = _S1574;
    (&_S1575)->_S1569 = false;
    (&_S1575)->_S1570 = _S1574;
    (&_S1575)->_S1571 = false;
    (&_S1575)->_S1572 = _S1574;
    (&_S1575)->_S1573 = false;
    (&_S1575)->_S1566 = _S1574;
    (&_S1575)->_S1567 = false;
    (&_S1575)->_S1568 = _S1574;
    (&_S1575)->_S1569 = false;
    (&_S1575)->_S1570 = _S1574;
    (&_S1575)->_S1571 = false;
    (&_S1575)->_S1572 = _S1574;
    (&_S1575)->_S1573 = false;
    bool _S1576 = (depths_13.x) == 0.0f;
    bool _runFlag_31;
    if(_S1576)
    {
        _runFlag_31 = true;
    }
    else
    {
        _runFlag_31 = (depths_13.y) == 0.0f;
    }
    if(_runFlag_31)
    {
        _runFlag_31 = true;
    }
    else
    {
        _runFlag_31 = (depths_13.z) == 0.0f;
    }
    if(_runFlag_31)
    {
        _runFlag_31 = true;
    }
    else
    {
        _runFlag_31 = (depths_13.w) == 0.0f;
    }
    int _S1577;
    if(!_runFlag_31)
    {
        float2  _S1578 = float2 {intrins_28.z, intrins_28.w};
        float2  _S1579 = float2 {intrins_28.x, intrins_28.y};
        float2  uv_81 = (pix_center_16 + make_float2 (-1.0f, -0.0f) - _S1578) / _S1579;
        float2  _S1580 = _S1574;
        FixedArray<float, 58>  _S1581 = dist_coeffs_32;
        bool _S1582 = undistort_point_3(uv_81, &_S1581, int(12), &_S1580);
        (&_S1575)->_S1566 = _S1580;
        (&_S1575)->_S1567 = _S1582;
        bool _S1583 = !!_S1582;
        if(_S1583)
        {
            float2  uv_82 = (pix_center_16 + make_float2 (1.0f, -0.0f) - _S1578) / _S1579;
            float2  _S1584 = _S1574;
            FixedArray<float, 58>  _S1585 = dist_coeffs_32;
            bool _S1586 = undistort_point_3(uv_82, &_S1585, int(12), &_S1584);
            (&_S1575)->_S1568 = _S1584;
            (&_S1575)->_S1569 = _S1586;
            if(!!_S1586)
            {
                _S1577 = int(2);
            }
            else
            {
                _S1577 = int(0);
            }
            if(_S1577 != int(2))
            {
                _runFlag_31 = false;
            }
            else
            {
                _runFlag_31 = _S1583;
            }
            if(_runFlag_31)
            {
                float2  uv_83 = (pix_center_16 + make_float2 (0.0f, -1.0f) - _S1578) / _S1579;
                float2  _S1587 = _S1574;
                FixedArray<float, 58>  _S1588 = dist_coeffs_32;
                bool _S1589 = undistort_point_3(uv_83, &_S1588, int(12), &_S1587);
                (&_S1575)->_S1570 = _S1587;
                (&_S1575)->_S1571 = _S1589;
                if(!_S1589)
                {
                    _runFlag_31 = false;
                }
                if(_runFlag_31)
                {
                    float2  uv_84 = (pix_center_16 + make_float2 (0.0f, 1.0f) - _S1578) / _S1579;
                    float2  _S1590 = _S1574;
                    FixedArray<float, 58>  _S1591 = dist_coeffs_32;
                    bool _S1592 = undistort_point_3(uv_84, &_S1591, int(12), &_S1590);
                    (&_S1575)->_S1572 = _S1590;
                    (&_S1575)->_S1573 = _S1592;
                }
            }
        }
    }
    s_bwd_prop_depth_to_normal_Intermediates_3 _S1593 = _S1575;
    float3  _S1594 = make_float3 (0.0f);
    if(_S1576)
    {
        _runFlag_31 = true;
    }
    else
    {
        _runFlag_31 = (depths_13.y) == 0.0f;
    }
    if(_runFlag_31)
    {
        _runFlag_31 = true;
    }
    else
    {
        _runFlag_31 = (depths_13.z) == 0.0f;
    }
    if(_runFlag_31)
    {
        _runFlag_31 = true;
    }
    else
    {
        _runFlag_31 = (depths_13.w) == 0.0f;
    }
    bool _S1595 = !_runFlag_31;
    bool _runFlag_32;
    bool _runFlag_33;
    bool _S1596;
    bool _runFlag_34;
    bool _S1597;
    bool _S1598;
    FixedArray<float3 , 4>  points_15;
    float3  _S1599;
    float3  _S1600;
    float3  _S1601;
    float3  _S1602;
    float3  _S1603;
    float3  _S1604;
    float3  _S1605;
    float3  _S1606;
    float3  _S1607;
    if(_S1595)
    {
        bool _S1608 = !!_S1593._S1567;
        if(_S1608)
        {
            float3  _S1609 = s_primal_ctx_unproject_raydir_0(_S1593._S1566, camera_model_30, is_ray_depth_27);
            float3  _S1610 = make_float3 (depths_13.x) * _S1609;
            bool _S1611 = !!_S1593._S1569;
            if(_S1611)
            {
                float3  _S1612 = s_primal_ctx_unproject_raydir_0(_S1593._S1568, camera_model_30, is_ray_depth_27);
                float3  _S1613 = make_float3 (depths_13.y) * _S1612;
                _S1577 = int(2);
                points_15[int(0)] = _S1610;
                points_15[int(1)] = _S1613;
                points_15[int(2)] = _S1594;
                points_15[int(3)] = _S1594;
                _S1599 = _S1612;
            }
            else
            {
                _S1577 = int(0);
                points_15[int(0)] = _S1610;
                points_15[int(1)] = _S1594;
                points_15[int(2)] = _S1594;
                points_15[int(3)] = _S1594;
                _S1599 = _S1594;
            }
            if(_S1577 != int(2))
            {
                _runFlag_31 = false;
            }
            else
            {
                _runFlag_31 = _S1608;
                _S1577 = int(0);
            }
            if(_runFlag_31)
            {
                if(!_S1593._S1571)
                {
                    _runFlag_32 = false;
                    _S1577 = int(0);
                }
                else
                {
                    _runFlag_32 = _runFlag_31;
                }
                if(_runFlag_32)
                {
                    float3  _S1614 = s_primal_ctx_unproject_raydir_0(_S1593._S1570, camera_model_30, is_ray_depth_27);
                    points_15[int(2)] = make_float3 (depths_13.z) * _S1614;
                    bool _S1615 = !!_S1593._S1573;
                    int _S1616;
                    if(_S1615)
                    {
                        float3  _S1617 = s_primal_ctx_unproject_raydir_0(_S1593._S1572, camera_model_30, is_ray_depth_27);
                        points_15[int(3)] = make_float3 (depths_13.w) * _S1617;
                        _S1616 = int(2);
                        _S1600 = _S1617;
                    }
                    else
                    {
                        _S1616 = int(0);
                        _S1600 = _S1594;
                    }
                    if(_S1616 != int(2))
                    {
                        _runFlag_33 = false;
                        _S1577 = _S1616;
                    }
                    else
                    {
                        _runFlag_33 = _runFlag_32;
                    }
                    if(_runFlag_33)
                    {
                        _S1577 = int(1);
                    }
                    _runFlag_33 = _S1615;
                    _S1601 = _S1614;
                }
                else
                {
                    _runFlag_33 = false;
                    _S1600 = _S1594;
                    _S1601 = _S1594;
                }
            }
            else
            {
                _runFlag_32 = false;
                _runFlag_33 = false;
                _S1600 = _S1594;
                _S1601 = _S1594;
            }
            float3  _S1618 = _S1599;
            _S1599 = _S1600;
            _S1600 = _S1601;
            _S1596 = _S1611;
            _S1601 = _S1618;
            _S1602 = _S1609;
        }
        else
        {
            _S1577 = int(0);
            points_15[int(0)] = _S1594;
            points_15[int(1)] = _S1594;
            points_15[int(2)] = _S1594;
            points_15[int(3)] = _S1594;
            _runFlag_31 = false;
            _runFlag_32 = false;
            _runFlag_33 = false;
            _S1599 = _S1594;
            _S1600 = _S1594;
            _S1596 = false;
            _S1601 = _S1594;
            _S1602 = _S1594;
        }
        if(_S1577 != int(1))
        {
            _runFlag_34 = false;
        }
        else
        {
            _runFlag_34 = _S1595;
        }
        if(_runFlag_34)
        {
            float3  dx_7 = points_15[int(1)] - points_15[int(0)];
            float3  _S1619 = - (points_15[int(3)] - points_15[int(2)]);
            float3  _S1620 = s_primal_ctx_cross_0(dx_7, _S1619);
            bool _S1621 = (s_primal_ctx_dot_0(_S1620, _S1620)) != 0.0f;
            if(_S1621)
            {
                float _S1622 = length_0(_S1620);
                float3  _S1623 = make_float3 (_S1622);
                _S1603 = make_float3 (_S1622 * _S1622);
                _S1604 = _S1623;
            }
            else
            {
                _S1603 = _S1594;
                _S1604 = _S1594;
            }
            float3  _S1624 = _S1604;
            _S1597 = _S1621;
            _S1604 = _S1620;
            _S1605 = _S1624;
            _S1606 = dx_7;
            _S1607 = _S1619;
        }
        else
        {
            _S1597 = false;
            _S1603 = _S1594;
            _S1604 = _S1594;
            _S1605 = _S1594;
            _S1606 = _S1594;
            _S1607 = _S1594;
        }
        bool _S1625 = _runFlag_31;
        bool _S1626 = _runFlag_32;
        bool _S1627 = _runFlag_33;
        float3  _S1628 = _S1599;
        float3  _S1629 = _S1600;
        bool _S1630 = _S1596;
        float3  _S1631 = _S1601;
        float3  _S1632 = _S1602;
        _runFlag_31 = _runFlag_34;
        _runFlag_32 = _S1597;
        _S1599 = _S1603;
        _S1600 = _S1604;
        _S1601 = _S1605;
        _S1602 = _S1606;
        _S1603 = _S1607;
        _runFlag_33 = _S1608;
        _S1596 = _S1625;
        _runFlag_34 = _S1626;
        _S1597 = _S1627;
        _S1604 = _S1628;
        _S1605 = _S1629;
        _S1598 = _S1630;
        _S1606 = _S1631;
        _S1607 = _S1632;
    }
    else
    {
        _runFlag_31 = false;
        _runFlag_32 = false;
        _S1599 = _S1594;
        _S1600 = _S1594;
        _S1601 = _S1594;
        _S1602 = _S1594;
        _S1603 = _S1594;
        _runFlag_33 = false;
        _S1596 = false;
        _runFlag_34 = false;
        _S1597 = false;
        _S1604 = _S1594;
        _S1605 = _S1594;
        _S1598 = false;
        _S1606 = _S1594;
        _S1607 = _S1594;
    }
    float4  _S1633 = make_float4 (0.0f);
    float4  _S1634;
    if(_S1595)
    {
        if(_runFlag_31)
        {
            if(_runFlag_32)
            {
                float3  _S1635 = v_normal_4 / _S1599;
                float3  _S1636 = _S1600 * - _S1635;
                float3  _S1637 = _S1601 * _S1635;
                float _S1638 = _S1636.x + _S1636.y + _S1636.z;
                DiffPair_vectorx3Cfloatx2C3x3E_0 _S1639;
                (&_S1639)->primal_0 = _S1600;
                (&_S1639)->differential_0 = _S1594;
                s_bwd_length_impl_0(&_S1639, _S1638);
                _S1599 = _S1637 + _S1639.differential_0;
            }
            else
            {
                _S1599 = v_normal_4;
            }
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1640;
            (&_S1640)->primal_0 = _S1600;
            (&_S1640)->differential_0 = _S1594;
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1641;
            (&_S1641)->primal_0 = _S1600;
            (&_S1641)->differential_0 = _S1594;
            s_bwd_prop_dot_0(&_S1640, &_S1641, 0.0f);
            float3  _S1642 = _S1641.differential_0 + _S1640.differential_0 + _S1599;
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1643;
            (&_S1643)->primal_0 = _S1602;
            (&_S1643)->differential_0 = _S1594;
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1644;
            (&_S1644)->primal_0 = _S1603;
            (&_S1644)->differential_0 = _S1594;
            s_bwd_prop_cross_0(&_S1643, &_S1644, _S1642);
            float3  s_diff_dy_T_7 = - _S1644.differential_0;
            float3  _S1645 = - s_diff_dy_T_7;
            float3  _S1646 = - _S1643.differential_0;
            FixedArray<float3 , 4>  _S1647;
            _S1647[int(0)] = _S1594;
            _S1647[int(1)] = _S1594;
            _S1647[int(2)] = _S1594;
            _S1647[int(3)] = _S1594;
            _S1647[int(2)] = _S1645;
            _S1647[int(3)] = s_diff_dy_T_7;
            _S1647[int(0)] = _S1646;
            _S1647[int(1)] = _S1643.differential_0;
            points_15[int(0)] = _S1647[int(0)];
            points_15[int(1)] = _S1647[int(1)];
            points_15[int(2)] = _S1647[int(2)];
            points_15[int(3)] = _S1647[int(3)];
        }
        else
        {
            points_15[int(0)] = _S1594;
            points_15[int(1)] = _S1594;
            points_15[int(2)] = _S1594;
            points_15[int(3)] = _S1594;
        }
        if(_runFlag_33)
        {
            if(_S1596)
            {
                if(_runFlag_34)
                {
                    FixedArray<float3 , 4>  _S1648 = points_15;
                    FixedArray<float3 , 4>  _S1649 = points_15;
                    FixedArray<float3 , 4>  _S1650 = points_15;
                    FixedArray<float3 , 4>  _S1651 = points_15;
                    if(_S1597)
                    {
                        float3  _S1652 = _S1604 * _S1651[int(3)];
                        float _S1653 = _S1652.x + _S1652.y + _S1652.z;
                        float4  _S1654 = _S1633;
                        *&((&_S1654)->w) = _S1653;
                        points_15[int(0)] = _S1648[int(0)];
                        points_15[int(1)] = _S1649[int(1)];
                        points_15[int(2)] = _S1650[int(2)];
                        points_15[int(3)] = _S1594;
                        _S1634 = _S1654;
                    }
                    else
                    {
                        points_15[int(0)] = _S1648[int(0)];
                        points_15[int(1)] = _S1649[int(1)];
                        points_15[int(2)] = _S1650[int(2)];
                        points_15[int(3)] = _S1651[int(3)];
                        _S1634 = _S1633;
                    }
                    float3  _S1655 = _S1605 * points_15[int(2)];
                    float _S1656 = _S1655.x + _S1655.y + _S1655.z;
                    FixedArray<float3 , 4>  _S1657 = points_15;
                    FixedArray<float3 , 4>  _S1658 = points_15;
                    float4  _S1659 = _S1633;
                    *&((&_S1659)->z) = _S1656;
                    float4  _S1660 = _S1634 + _S1659;
                    points_15[int(0)] = points_15[int(0)];
                    points_15[int(1)] = _S1657[int(1)];
                    points_15[int(2)] = _S1594;
                    points_15[int(3)] = _S1658[int(3)];
                    _S1634 = _S1660;
                }
                else
                {
                    FixedArray<float3 , 4>  _S1661 = points_15;
                    FixedArray<float3 , 4>  _S1662 = points_15;
                    FixedArray<float3 , 4>  _S1663 = points_15;
                    points_15[int(0)] = points_15[int(0)];
                    points_15[int(1)] = _S1661[int(1)];
                    points_15[int(2)] = _S1662[int(2)];
                    points_15[int(3)] = _S1663[int(3)];
                    _S1634 = _S1633;
                }
            }
            else
            {
                FixedArray<float3 , 4>  _S1664 = points_15;
                FixedArray<float3 , 4>  _S1665 = points_15;
                FixedArray<float3 , 4>  _S1666 = points_15;
                points_15[int(0)] = points_15[int(0)];
                points_15[int(1)] = _S1664[int(1)];
                points_15[int(2)] = _S1665[int(2)];
                points_15[int(3)] = _S1666[int(3)];
                _S1634 = _S1633;
            }
            if(_S1598)
            {
                FixedArray<float3 , 4>  _S1667 = points_15;
                float3  _S1668 = _S1606 * points_15[int(1)];
                float _S1669 = _S1668.x + _S1668.y + _S1668.z;
                float4  _S1670 = _S1633;
                *&((&_S1670)->y) = _S1669;
                float4  _S1671 = _S1634 + _S1670;
                points_15[int(0)] = _S1594;
                points_15[int(1)] = _S1594;
                points_15[int(2)] = _S1594;
                points_15[int(3)] = _S1594;
                _S1599 = _S1667[int(0)];
                _S1634 = _S1671;
            }
            else
            {
                FixedArray<float3 , 4>  _S1672 = points_15;
                FixedArray<float3 , 4>  _S1673 = points_15;
                FixedArray<float3 , 4>  _S1674 = points_15;
                points_15[int(0)] = points_15[int(0)];
                points_15[int(1)] = _S1672[int(1)];
                points_15[int(2)] = _S1673[int(2)];
                points_15[int(3)] = _S1674[int(3)];
                _S1599 = _S1594;
            }
            float3  _S1675 = _S1607 * (points_15[int(0)] + _S1599);
            float _S1676 = _S1675.x + _S1675.y + _S1675.z;
            float4  _S1677 = _S1633;
            *&((&_S1677)->x) = _S1676;
            _S1634 = _S1634 + _S1677;
        }
        else
        {
            _S1634 = _S1633;
        }
    }
    else
    {
        _S1634 = _S1633;
    }
    *v_depths_6 = _S1634;
    return;
}

inline __device__ float ray_depth_to_linear_depth_factor_polar(float2  pix_center_17, float4  intrins_29, FixedArray<float, 58>  dist_coeffs_33, int camera_model_31)
{
    float _S1678;
    for(;;)
    {
        float2  uv_85 = (pix_center_17 - float2 {intrins_29.z, intrins_29.w}) / float2 {intrins_29.x, intrins_29.y};
        FixedArray<float, 58>  _S1679 = dist_coeffs_33;
        float2  uv_u_42;
        bool _S1680 = undistort_point_3(uv_85, &_S1679, int(12), &uv_u_42);
        if(!_S1680)
        {
            _S1678 = 0.0f;
            break;
        }
        float3  raydir_23 = unproject_raydir_0(uv_u_42, camera_model_31, false);
        _S1678 = float((F32_sign((raydir_23.z)))) / length_0(raydir_23);
        break;
    }
    return _S1678;
}

inline __device__ float depth_normal_loss_polar(float2  pix_center_18, float4  intrins_30, FixedArray<float, 58>  dist_coeffs_34, int camera_model_32, bool is_ray_depth_28, float4  depths_14, float3  gt_normal_6)
{
    float _S1681;
    for(;;)
    {
        float3  _S1682;
        float3  * _S1683;
        float3  * _S1684;
        float3  * _S1685;
        float3  * _S1686;
        int _S1687;
        FixedArray<float3 , 5>  points_16;
        for(;;)
        {
            float2  _S1688 = float2 {intrins_30.z, intrins_30.w};
            float2  _S1689 = float2 {intrins_30.x, intrins_30.y};
            float2  uv_86 = (pix_center_18 + make_float2 (-1.0f, -0.0f) - _S1688) / _S1689;
            FixedArray<float, 58>  _S1690 = dist_coeffs_34;
            float2  uv_u_43;
            bool _S1691 = undistort_point_3(uv_86, &_S1690, int(12), &uv_u_43);
            float3  _S1692 = make_float3 (0.0f);
            if(!_S1691)
            {
                _S1687 = int(0);
                _S1686 = nullptr;
                _S1685 = nullptr;
                _S1684 = nullptr;
                _S1683 = nullptr;
                _S1682 = _S1692;
                break;
            }
            float3  raydir_24 = unproject_raydir_0(uv_u_43, camera_model_32, is_ray_depth_28);
            points_16[int(0)] = make_float3 (depths_14.x) * raydir_24;
            float2  uv_87 = (pix_center_18 + make_float2 (1.0f, -0.0f) - _S1688) / _S1689;
            FixedArray<float, 58>  _S1693 = dist_coeffs_34;
            float2  uv_u_44;
            bool _S1694 = undistort_point_3(uv_87, &_S1693, int(12), &uv_u_44);
            if(!_S1694)
            {
                _S1687 = int(0);
                _S1686 = nullptr;
                _S1685 = &points_16[int(0)];
                _S1684 = nullptr;
                _S1683 = nullptr;
                _S1682 = _S1692;
                break;
            }
            float3  raydir_25 = unproject_raydir_0(uv_u_44, camera_model_32, is_ray_depth_28);
            points_16[int(1)] = make_float3 (depths_14.y) * raydir_25;
            float2  uv_88 = (pix_center_18 + make_float2 (0.0f, -1.0f) - _S1688) / _S1689;
            FixedArray<float, 58>  _S1695 = dist_coeffs_34;
            float2  uv_u_45;
            bool _S1696 = undistort_point_3(uv_88, &_S1695, int(12), &uv_u_45);
            if(!_S1696)
            {
                _S1687 = int(0);
                _S1686 = &points_16[int(1)];
                _S1685 = &points_16[int(0)];
                _S1684 = nullptr;
                _S1683 = nullptr;
                _S1682 = _S1692;
                break;
            }
            float3  raydir_26 = unproject_raydir_0(uv_u_45, camera_model_32, is_ray_depth_28);
            points_16[int(2)] = make_float3 (depths_14.z) * raydir_26;
            float2  uv_89 = (pix_center_18 + make_float2 (0.0f, 1.0f) - _S1688) / _S1689;
            FixedArray<float, 58>  _S1697 = dist_coeffs_34;
            float2  uv_u_46;
            bool _S1698 = undistort_point_3(uv_89, &_S1697, int(12), &uv_u_46);
            if(!_S1698)
            {
                _S1687 = int(0);
                _S1686 = &points_16[int(1)];
                _S1685 = &points_16[int(0)];
                _S1684 = nullptr;
                _S1683 = &points_16[int(2)];
                _S1682 = _S1692;
                break;
            }
            float3  raydir_27 = unproject_raydir_0(uv_u_46, camera_model_32, is_ray_depth_28);
            points_16[int(3)] = make_float3 (depths_14.w) * raydir_27;
            float2  uv_90 = (pix_center_18 + make_float2 (0.0f) * make_float2 (0.0f, 3.0f) - _S1688) / _S1689;
            FixedArray<float, 58>  _S1699 = dist_coeffs_34;
            float2  uv_u_47;
            bool _S1700 = undistort_point_3(uv_90, &_S1699, int(12), &uv_u_47);
            if(!_S1700)
            {
                _S1687 = int(0);
                _S1686 = &points_16[int(1)];
                _S1685 = &points_16[int(0)];
                _S1684 = &points_16[int(3)];
                _S1683 = &points_16[int(2)];
                _S1682 = _S1692;
                break;
            }
            float3  raydir_28 = unproject_raydir_0(uv_u_47, camera_model_32, is_ray_depth_28);
            _S1687 = int(1);
            _S1686 = &points_16[int(1)];
            _S1685 = &points_16[int(0)];
            _S1684 = &points_16[int(3)];
            _S1683 = &points_16[int(2)];
            _S1682 = raydir_28;
            break;
        }
        if(_S1687 != int(1))
        {
            _S1681 = 0.0f;
            break;
        }
        float3  normal_19 = cross_0(*_S1686 - *_S1685, - (*_S1684 - *_S1683));
        float3  normal_20;
        if((dot_0(normal_19, normal_19)) != 0.0f)
        {
            normal_20 = normalize_0(normal_19);
        }
        else
        {
            normal_20 = normal_19;
        }
        float3  _S1701;
        if((dot_0(gt_normal_6, gt_normal_6)) != 0.0f)
        {
            _S1701 = normalize_0(gt_normal_6);
        }
        else
        {
            _S1701 = gt_normal_6;
        }
        _S1681 = (1.0f - dot_0(normal_20, _S1701) + 0.00100000004749745f) / ((F32_max((dot_0(normal_20, - normalize_0(_S1682))), (0.0f))) + 0.00100000004749745f);
        break;
    }
    return _S1681;
}

struct s_bwd_prop_depth_normal_loss_Intermediates_3
{
    float2  _S1702;
    bool _S1703;
    float2  _S1704;
    bool _S1705;
    float2  _S1706;
    bool _S1707;
    float2  _S1708;
    bool _S1709;
    float2  _S1710;
    bool _S1711;
};

inline __device__ void depth_normal_loss_vjp_polar(float2  pix_center_19, float4  intrins_31, FixedArray<float, 58>  dist_coeffs_35, int camera_model_33, bool is_ray_depth_29, float4  depths_15, float3  gt_normal_7, float v_loss_3, float4  * v_depths_7, float3  * v_gt_normal_3)
{
    float2  _S1712 = make_float2 (0.0f);
    s_bwd_prop_depth_normal_loss_Intermediates_3 _S1713;
    (&_S1713)->_S1702 = _S1712;
    (&_S1713)->_S1703 = false;
    (&_S1713)->_S1704 = _S1712;
    (&_S1713)->_S1705 = false;
    (&_S1713)->_S1706 = _S1712;
    (&_S1713)->_S1707 = false;
    (&_S1713)->_S1708 = _S1712;
    (&_S1713)->_S1709 = false;
    (&_S1713)->_S1710 = _S1712;
    (&_S1713)->_S1711 = false;
    (&_S1713)->_S1704 = _S1712;
    (&_S1713)->_S1705 = false;
    (&_S1713)->_S1706 = _S1712;
    (&_S1713)->_S1707 = false;
    (&_S1713)->_S1708 = _S1712;
    (&_S1713)->_S1709 = false;
    (&_S1713)->_S1710 = _S1712;
    (&_S1713)->_S1711 = false;
    float2  _S1714 = float2 {intrins_31.z, intrins_31.w};
    float2  _S1715 = float2 {intrins_31.x, intrins_31.y};
    float2  uv_91 = (pix_center_19 + make_float2 (-1.0f, -0.0f) - _S1714) / _S1715;
    float2  _S1716 = _S1712;
    FixedArray<float, 58>  _S1717 = dist_coeffs_35;
    bool _S1718 = undistort_point_3(uv_91, &_S1717, int(12), &_S1716);
    (&_S1713)->_S1702 = _S1716;
    (&_S1713)->_S1703 = _S1718;
    bool _S1719 = !!_S1718;
    bool _runFlag_35;
    if(_S1719)
    {
        float2  uv_92 = (pix_center_19 + make_float2 (1.0f, -0.0f) - _S1714) / _S1715;
        float2  _S1720 = _S1712;
        FixedArray<float, 58>  _S1721 = dist_coeffs_35;
        bool _S1722 = undistort_point_3(uv_92, &_S1721, int(12), &_S1720);
        (&_S1713)->_S1704 = _S1720;
        (&_S1713)->_S1705 = _S1722;
        if(!_S1722)
        {
            _runFlag_35 = false;
        }
        else
        {
            _runFlag_35 = _S1719;
        }
        if(_runFlag_35)
        {
            float2  uv_93 = (pix_center_19 + make_float2 (0.0f, -1.0f) - _S1714) / _S1715;
            float2  _S1723 = _S1712;
            FixedArray<float, 58>  _S1724 = dist_coeffs_35;
            bool _S1725 = undistort_point_3(uv_93, &_S1724, int(12), &_S1723);
            (&_S1713)->_S1706 = _S1723;
            (&_S1713)->_S1707 = _S1725;
            if(!_S1725)
            {
                _runFlag_35 = false;
            }
            if(_runFlag_35)
            {
                float2  uv_94 = (pix_center_19 + make_float2 (0.0f, 1.0f) - _S1714) / _S1715;
                float2  _S1726 = _S1712;
                FixedArray<float, 58>  _S1727 = dist_coeffs_35;
                bool _S1728 = undistort_point_3(uv_94, &_S1727, int(12), &_S1726);
                (&_S1713)->_S1708 = _S1726;
                (&_S1713)->_S1709 = _S1728;
                if(!_S1728)
                {
                    _runFlag_35 = false;
                }
                if(_runFlag_35)
                {
                    float2  uv_95 = (pix_center_19 - _S1714) / _S1715;
                    float2  _S1729 = _S1712;
                    FixedArray<float, 58>  _S1730 = dist_coeffs_35;
                    bool _S1731 = undistort_point_3(uv_95, &_S1730, int(12), &_S1729);
                    (&_S1713)->_S1710 = _S1729;
                    (&_S1713)->_S1711 = _S1731;
                }
            }
        }
    }
    s_bwd_prop_depth_normal_loss_Intermediates_3 _S1732 = _S1713;
    float3  _S1733 = make_float3 (0.0f);
    bool _S1734 = !!_S1713._S1703;
    bool _runFlag_36;
    bool _runFlag_37;
    bool _runFlag_38;
    int _S1735;
    float3  raydir_29;
    float3  _S1736;
    float3  _S1737;
    float3  _S1738;
    float3  _S1739;
    FixedArray<float3 , 5>  points_17;
    if(_S1734)
    {
        float3  _S1740 = s_primal_ctx_unproject_raydir_0(_S1732._S1702, camera_model_33, is_ray_depth_29);
        float3  _S1741 = make_float3 (depths_15.x) * _S1740;
        if(!_S1732._S1705)
        {
            _runFlag_35 = false;
        }
        else
        {
            _runFlag_35 = _S1734;
        }
        if(_runFlag_35)
        {
            float3  _S1742 = s_primal_ctx_unproject_raydir_0(_S1732._S1704, camera_model_33, is_ray_depth_29);
            float3  _S1743 = make_float3 (depths_15.y) * _S1742;
            if(!_S1732._S1707)
            {
                _runFlag_36 = false;
            }
            else
            {
                _runFlag_36 = _runFlag_35;
            }
            if(_runFlag_36)
            {
                float3  _S1744 = s_primal_ctx_unproject_raydir_0(_S1732._S1706, camera_model_33, is_ray_depth_29);
                float3  _S1745 = make_float3 (depths_15.z) * _S1744;
                if(!_S1732._S1709)
                {
                    _runFlag_37 = false;
                }
                else
                {
                    _runFlag_37 = _runFlag_36;
                }
                if(_runFlag_37)
                {
                    float3  _S1746 = s_primal_ctx_unproject_raydir_0(_S1732._S1708, camera_model_33, is_ray_depth_29);
                    float3  _S1747 = make_float3 (depths_15.w) * _S1746;
                    if(!_S1732._S1711)
                    {
                        _runFlag_38 = false;
                    }
                    else
                    {
                        _runFlag_38 = _runFlag_37;
                    }
                    if(_runFlag_38)
                    {
                        float3  _S1748 = s_primal_ctx_unproject_raydir_0(_S1732._S1710, camera_model_33, is_ray_depth_29);
                        _S1735 = int(1);
                        raydir_29 = _S1748;
                    }
                    else
                    {
                        _S1735 = int(0);
                        raydir_29 = _S1746;
                    }
                    points_17[int(0)] = _S1741;
                    points_17[int(1)] = _S1743;
                    points_17[int(2)] = _S1745;
                    points_17[int(3)] = _S1747;
                    points_17[int(4)] = _S1733;
                    _S1736 = _S1746;
                }
                else
                {
                    _S1735 = int(0);
                    raydir_29 = _S1744;
                    points_17[int(0)] = _S1741;
                    points_17[int(1)] = _S1743;
                    points_17[int(2)] = _S1745;
                    points_17[int(3)] = _S1733;
                    points_17[int(4)] = _S1733;
                    _S1736 = _S1733;
                }
                _S1737 = _S1744;
            }
            else
            {
                _S1735 = int(0);
                raydir_29 = _S1742;
                points_17[int(0)] = _S1741;
                points_17[int(1)] = _S1743;
                points_17[int(2)] = _S1733;
                points_17[int(3)] = _S1733;
                points_17[int(4)] = _S1733;
                _runFlag_37 = false;
                _S1736 = _S1733;
                _S1737 = _S1733;
            }
            _S1738 = _S1742;
        }
        else
        {
            _S1735 = int(0);
            raydir_29 = _S1740;
            points_17[int(0)] = _S1741;
            points_17[int(1)] = _S1733;
            points_17[int(2)] = _S1733;
            points_17[int(3)] = _S1733;
            points_17[int(4)] = _S1733;
            _runFlag_36 = false;
            _runFlag_37 = false;
            _S1736 = _S1733;
            _S1737 = _S1733;
            _S1738 = _S1733;
        }
        _S1739 = _S1740;
    }
    else
    {
        _S1735 = int(0);
        points_17[int(0)] = _S1733;
        points_17[int(1)] = _S1733;
        points_17[int(2)] = _S1733;
        points_17[int(3)] = _S1733;
        points_17[int(4)] = _S1733;
        _runFlag_35 = false;
        _runFlag_36 = false;
        _runFlag_37 = false;
        _S1736 = _S1733;
        _S1737 = _S1733;
        _S1738 = _S1733;
        _S1739 = _S1733;
    }
    bool _S1749 = !(_S1735 != int(1));
    bool _S1750;
    float3  normal_21;
    float3  _S1751;
    float3  _S1752;
    float3  _S1753;
    float3  _S1754;
    float _S1755;
    float _S1756;
    float _S1757;
    float _S1758;
    if(_S1749)
    {
        float3  dx_8 = points_17[int(1)] - points_17[int(0)];
        float3  _S1759 = - (points_17[int(3)] - points_17[int(2)]);
        float3  _S1760 = s_primal_ctx_cross_0(dx_8, _S1759);
        bool _S1761 = (s_primal_ctx_dot_0(_S1760, _S1760)) != 0.0f;
        if(_S1761)
        {
            normal_21 = normalize_0(_S1760);
        }
        else
        {
            normal_21 = _S1760;
        }
        bool _S1762 = (s_primal_ctx_dot_0(gt_normal_7, gt_normal_7)) != 0.0f;
        if(_S1762)
        {
            _S1751 = normalize_0(gt_normal_7);
        }
        else
        {
            _S1751 = gt_normal_7;
        }
        float3  _S1763 = - normalize_0(raydir_29);
        float _S1764 = s_primal_ctx_dot_0(normal_21, _S1763);
        float _S1765 = 1.0f - s_primal_ctx_dot_0(normal_21, _S1751) + 0.00100000004749745f;
        float _S1766 = (F32_max((_S1764), (0.0f))) + 0.00100000004749745f;
        _S1755 = _S1766 * _S1766;
        _S1756 = _S1765;
        _S1757 = _S1766;
        _S1758 = _S1764;
        raydir_29 = normal_21;
        normal_21 = _S1763;
        _runFlag_38 = _S1762;
        _S1750 = _S1761;
        _S1752 = _S1760;
        _S1753 = dx_8;
        _S1754 = _S1759;
    }
    else
    {
        _S1755 = 0.0f;
        _S1756 = 0.0f;
        _S1757 = 0.0f;
        _S1758 = 0.0f;
        raydir_29 = _S1733;
        normal_21 = _S1733;
        _S1751 = _S1733;
        _runFlag_38 = false;
        _S1750 = false;
        _S1752 = _S1733;
        _S1753 = _S1733;
        _S1754 = _S1733;
    }
    float4  _S1767 = make_float4 (0.0f);
    if(_S1749)
    {
        float _S1768 = v_loss_3 / _S1755;
        float _S1769 = _S1756 * - _S1768;
        float s_diff_num_T_3 = _S1757 * _S1768;
        DiffPair_float_0 _S1770;
        (&_S1770)->primal_0 = _S1758;
        (&_S1770)->differential_0 = 0.0f;
        DiffPair_float_0 _S1771;
        (&_S1771)->primal_0 = 0.0f;
        (&_S1771)->differential_0 = 0.0f;
        _d_max_0(&_S1770, &_S1771, _S1769);
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1772;
        (&_S1772)->primal_0 = raydir_29;
        (&_S1772)->differential_0 = _S1733;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1773;
        (&_S1773)->primal_0 = normal_21;
        (&_S1773)->differential_0 = _S1733;
        s_bwd_prop_dot_0(&_S1772, &_S1773, _S1770.differential_0);
        float _S1774 = - s_diff_num_T_3;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1775;
        (&_S1775)->primal_0 = raydir_29;
        (&_S1775)->differential_0 = _S1733;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1776;
        (&_S1776)->primal_0 = _S1751;
        (&_S1776)->differential_0 = _S1733;
        s_bwd_prop_dot_0(&_S1775, &_S1776, _S1774);
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1777 = _S1776;
        float3  _S1778 = _S1772.differential_0 + _S1775.differential_0;
        if(_runFlag_38)
        {
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1779;
            (&_S1779)->primal_0 = gt_normal_7;
            (&_S1779)->differential_0 = _S1733;
            s_bwd_normalize_impl_0(&_S1779, _S1777.differential_0);
            raydir_29 = _S1779.differential_0;
        }
        else
        {
            raydir_29 = _S1777.differential_0;
        }
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1780;
        (&_S1780)->primal_0 = gt_normal_7;
        (&_S1780)->differential_0 = _S1733;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1781;
        (&_S1781)->primal_0 = gt_normal_7;
        (&_S1781)->differential_0 = _S1733;
        s_bwd_prop_dot_0(&_S1780, &_S1781, 0.0f);
        float3  _S1782 = _S1781.differential_0 + _S1780.differential_0 + raydir_29;
        if(_S1750)
        {
            DiffPair_vectorx3Cfloatx2C3x3E_0 _S1783;
            (&_S1783)->primal_0 = _S1752;
            (&_S1783)->differential_0 = _S1733;
            s_bwd_normalize_impl_0(&_S1783, _S1778);
            raydir_29 = _S1783.differential_0;
        }
        else
        {
            raydir_29 = _S1778;
        }
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1784;
        (&_S1784)->primal_0 = _S1752;
        (&_S1784)->differential_0 = _S1733;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1785;
        (&_S1785)->primal_0 = _S1752;
        (&_S1785)->differential_0 = _S1733;
        s_bwd_prop_dot_0(&_S1784, &_S1785, 0.0f);
        float3  _S1786 = _S1785.differential_0 + _S1784.differential_0 + raydir_29;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1787;
        (&_S1787)->primal_0 = _S1753;
        (&_S1787)->differential_0 = _S1733;
        DiffPair_vectorx3Cfloatx2C3x3E_0 _S1788;
        (&_S1788)->primal_0 = _S1754;
        (&_S1788)->differential_0 = _S1733;
        s_bwd_prop_cross_0(&_S1787, &_S1788, _S1786);
        float3  s_diff_dy_T_8 = - _S1788.differential_0;
        float3  _S1789 = - s_diff_dy_T_8;
        float3  _S1790 = - _S1787.differential_0;
        FixedArray<float3 , 5>  _S1791;
        _S1791[int(0)] = _S1733;
        _S1791[int(1)] = _S1733;
        _S1791[int(2)] = _S1733;
        _S1791[int(3)] = _S1733;
        _S1791[int(4)] = _S1733;
        _S1791[int(2)] = _S1789;
        _S1791[int(3)] = s_diff_dy_T_8;
        _S1791[int(0)] = _S1790;
        _S1791[int(1)] = _S1787.differential_0;
        points_17[int(0)] = _S1791[int(0)];
        points_17[int(1)] = _S1791[int(1)];
        points_17[int(2)] = _S1791[int(2)];
        points_17[int(3)] = _S1791[int(3)];
        points_17[int(4)] = _S1791[int(4)];
        raydir_29 = _S1782;
    }
    else
    {
        points_17[int(0)] = _S1733;
        points_17[int(1)] = _S1733;
        points_17[int(2)] = _S1733;
        points_17[int(3)] = _S1733;
        points_17[int(4)] = _S1733;
        raydir_29 = _S1733;
    }
    float4  _S1792;
    if(_S1734)
    {
        if(_runFlag_35)
        {
            if(_runFlag_36)
            {
                if(_runFlag_37)
                {
                    FixedArray<float3 , 5>  _S1793 = points_17;
                    FixedArray<float3 , 5>  _S1794 = points_17;
                    FixedArray<float3 , 5>  _S1795 = points_17;
                    float3  _S1796 = _S1736 * points_17[int(3)];
                    float _S1797 = _S1796.x + _S1796.y + _S1796.z;
                    float4  _S1798 = _S1767;
                    *&((&_S1798)->w) = _S1797;
                    points_17[int(0)] = _S1733;
                    points_17[int(1)] = _S1733;
                    points_17[int(2)] = _S1733;
                    points_17[int(3)] = _S1733;
                    points_17[int(4)] = _S1733;
                    _S1736 = _S1795[int(2)];
                    normal_21 = _S1793[int(0)];
                    _S1751 = _S1794[int(1)];
                    _S1792 = _S1798;
                }
                else
                {
                    FixedArray<float3 , 5>  _S1799 = points_17;
                    FixedArray<float3 , 5>  _S1800 = points_17;
                    FixedArray<float3 , 5>  _S1801 = points_17;
                    FixedArray<float3 , 5>  _S1802 = points_17;
                    points_17[int(0)] = points_17[int(0)];
                    points_17[int(1)] = _S1799[int(1)];
                    points_17[int(2)] = _S1800[int(2)];
                    points_17[int(3)] = _S1801[int(3)];
                    points_17[int(4)] = _S1802[int(4)];
                    _S1736 = _S1733;
                    normal_21 = _S1733;
                    _S1751 = _S1733;
                    _S1792 = _S1767;
                }
                float3  _S1803 = _S1737 * (points_17[int(2)] + _S1736);
                float _S1804 = _S1803.x + _S1803.y + _S1803.z;
                float3  _S1805 = points_17[int(0)] + normal_21;
                float3  _S1806 = points_17[int(1)] + _S1751;
                float4  _S1807 = _S1767;
                *&((&_S1807)->z) = _S1804;
                float4  _S1808 = _S1792 + _S1807;
                points_17[int(0)] = _S1733;
                points_17[int(1)] = _S1733;
                points_17[int(2)] = _S1733;
                points_17[int(3)] = _S1733;
                points_17[int(4)] = _S1733;
                _S1736 = _S1806;
                _S1737 = _S1805;
                _S1792 = _S1808;
            }
            else
            {
                FixedArray<float3 , 5>  _S1809 = points_17;
                FixedArray<float3 , 5>  _S1810 = points_17;
                FixedArray<float3 , 5>  _S1811 = points_17;
                FixedArray<float3 , 5>  _S1812 = points_17;
                points_17[int(0)] = points_17[int(0)];
                points_17[int(1)] = _S1809[int(1)];
                points_17[int(2)] = _S1810[int(2)];
                points_17[int(3)] = _S1811[int(3)];
                points_17[int(4)] = _S1812[int(4)];
                _S1736 = _S1733;
                _S1737 = _S1733;
                _S1792 = _S1767;
            }
            float3  _S1813 = _S1738 * (points_17[int(1)] + _S1736);
            float _S1814 = _S1813.x + _S1813.y + _S1813.z;
            float3  _S1815 = points_17[int(0)] + _S1737;
            float4  _S1816 = _S1767;
            *&((&_S1816)->y) = _S1814;
            float4  _S1817 = _S1792 + _S1816;
            points_17[int(0)] = _S1733;
            points_17[int(1)] = _S1733;
            points_17[int(2)] = _S1733;
            points_17[int(3)] = _S1733;
            points_17[int(4)] = _S1733;
            _S1736 = _S1815;
            _S1792 = _S1817;
        }
        else
        {
            FixedArray<float3 , 5>  _S1818 = points_17;
            FixedArray<float3 , 5>  _S1819 = points_17;
            FixedArray<float3 , 5>  _S1820 = points_17;
            FixedArray<float3 , 5>  _S1821 = points_17;
            points_17[int(0)] = points_17[int(0)];
            points_17[int(1)] = _S1818[int(1)];
            points_17[int(2)] = _S1819[int(2)];
            points_17[int(3)] = _S1820[int(3)];
            points_17[int(4)] = _S1821[int(4)];
            _S1736 = _S1733;
            _S1792 = _S1767;
        }
        float3  _S1822 = _S1739 * (points_17[int(0)] + _S1736);
        float _S1823 = _S1822.x + _S1822.y + _S1822.z;
        float4  _S1824 = _S1767;
        *&((&_S1824)->x) = _S1823;
        _S1792 = _S1792 + _S1824;
    }
    else
    {
        _S1792 = _S1767;
    }
    *v_depths_7 = _S1792;
    *v_gt_normal_3 = raydir_29;
    return;
}

