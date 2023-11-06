//
//  BCMShaderLib.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 6/7/20.
//  Copyright © 2020 BrainCraftApps. All rights reserved.
//


#ifndef BCMShaderLib_h

#define BCMShaderLib_h

#include "MTIShaderLib.h"
#include <metal_stdlib>

#pragma once
using namespace metal;
using namespace metalpetal;

namespace bcmetal {


METAL_FUNC float2x2 bcm_rotm(float angle)
{
    float cos_ratio = cos(angle);
    float sin_ratio = sin(angle);
    return float2x2(float2(cos_ratio, -sin_ratio), float2(sin_ratio, cos_ratio));
}


METAL_FUNC float3 bcm_gray_scale(float3 color)
{
    return dot(color, float3(0.2126, 0.7152, 0.0722));
}

METAL_FUNC float3 GammaCorrection(float3 color, float gamma)
{
    return pow(color,float3(1.0 / gamma));
}

METAL_FUNC float3 LevelsControlInputRange(float3 color, float minInput, float maxInput)
{
    return min( max( color - float3(minInput), float3(0.0) ) / ( float3(maxInput) - float3(minInput) ), float3(1.0) );
}

METAL_FUNC float3 rgb2yiq(float3 color)
{
    matrix_float3x3 convert_matrix = {
        {0.299, 0.587, 0.114},
        { 0.596, -0.274, -0.322},
        {0.212, -0.523, 0.311}
    };
    return convert_matrix * color;
}

METAL_FUNC float3 yiq2rgb(float3 color)
{
    matrix_float3x3 convert_matrix = {
        {1.0, 0.956, 0.621},
        {1.0, -0.272, -0.647},
        {1.0, -1.105, 1.702}
    };
    return convert_matrix * color;
}

}

#endif /* BCMShaderLib_h */
