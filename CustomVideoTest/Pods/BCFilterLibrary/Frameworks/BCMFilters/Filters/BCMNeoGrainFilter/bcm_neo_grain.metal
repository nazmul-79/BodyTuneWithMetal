//
//  bcm_neo_grain.metal
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 17/5/23.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

#define SPEED 2.0
// gaussMean - What gray level noise should tend to.
// gaussVariance - Controls the contrast/variance of noise.
// 0: Addition, 1: Screen, 2: Overlay, 3: Soft Light, 4: Lighten-Only

METAL_FUNC float gaussian(float z, float u, float o) {
    return (1.0 / (o * sqrt(2.0 * 3.1415))) * exp(-(((z - u) * (z - u)) / (2.0 * (o * o))));
}

METAL_FUNC float3 channel_mix(float3 a, float3 b, float3 w) {
    return float3(mix(a.r, b.r, w.r), mix(a.g, b.g, w.g), mix(a.b, b.b, w.b));
}

METAL_FUNC float3 madd(float3 a, float3 b, float w) {
    return a + a * b * w;
}

METAL_FUNC float3 screen(float3 a, float3 b, float w) {
    return mix(a, float3(1.0) - (float3(1.0) - a) * (float3(1.0) - b), w);
}

METAL_FUNC float3 overlay(float3 a, float3 b, float w) {
    return mix(a, channel_mix(
                              2.0 * a * b,
                              float3(1.0) - 2.0 * (float3(1.0) - a) * (float3(1.0) - b),
                              step(float3(0.5), a)
                              ), w);
}

METAL_FUNC float3 soft_light(float3 a, float3 b, float w) {
    return mix(a, pow(a, pow(float3(2.0), 2.0 * (float3(0.5) - b))), w);
}

METAL_FUNC float3 multiply(float3 a, float3 b, float w) {
    return mix(a, a * (float3(1.0) - b), w);
}

METAL_FUNC float3 soft_light_reverse(float3 a, float3 b, float w) {
    return mix(a, pow(a, pow(float3(2.0), 2.0 * (float3(0.5) + b))), w);
}

fragment float4 bcm_neo_grain(
                              VertexOut vertexIn [[stage_in]],
                              texture2d<float, access::sample> inTexture [[texture(0)]],
                              sampler inSampler [[sampler(0)]],
                              constant float &elapsedTime [[ buffer(0) ]],
                              constant float &intensity [[ buffer(1) ]],
                              constant float &gaussMean [[ buffer(2) ]],
                              constant float &gaussVariance [[ buffer(3) ]],
                              constant int &blendMode [[ buffer(4) ]]
                              )
{
    float2 uv = vertexIn.textureCoordinate;
    float4 color = inTexture.sample(inSampler, uv);
    float t = elapsedTime * float(SPEED);
    float seed = dot(uv, float2(12.9898, 78.233));
    float noise = fract(sin(seed) * 43758.5453 + t);
    noise = gaussian(noise, float(gaussMean), float(gaussVariance) * float(gaussVariance));
    
    float3 grain = float3(noise) * (1.0 - color.rgb);
    
    if(blendMode == 0){
        color.rgb += grain * intensity;
    }
    else if(blendMode == 1){
        color.rgb -= grain * intensity;
    }
    else if(blendMode == 2){
        color.rgb = screen(color.rgb, grain, intensity);
    }
    else if(blendMode == 3){
        color.rgb = overlay(color.rgb, grain, intensity);
    }
    else if(blendMode == 4){
        color.rgb = soft_light(color.rgb, grain, intensity);
    }
    else if(blendMode == 5){
        color.rgb = soft_light_reverse(color.rgb, grain, intensity);
    }
    else if(blendMode == 6){
        color.rgb = multiply(color.rgb, grain, intensity);
    }
    else{
        color.rgb = max(color.rgb, grain * intensity);
    }

    return color;
}

