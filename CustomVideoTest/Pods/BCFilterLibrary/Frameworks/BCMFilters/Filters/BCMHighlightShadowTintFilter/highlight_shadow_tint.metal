//
//  highlight_shadow_tint.metal
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 8/11/22.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 highlight_shadow_tint(
                                      VertexOut vertexIn [[stage_in]],
                                      texture2d<float, access::sample> inTexture [[texture(0)]],
                                      sampler inSampler [[sampler(0)]],
                                      constant float &shadowIntensity [[ buffer(1) ]],
                                      constant float &highlightIntensity [[ buffer(2)]],
                                      constant float4 &shadowColor [[ buffer(3) ]],
                                      constant float4 &highlightColor [[ buffer(4) ]]
                                      )
{
    float2 uv = vertexIn.textureCoordinate;
    float4 pixel = inTexture.sample(inSampler, uv);
    
//    constexpr sampler quadSampler;
//    half4 color = inputTexture.sample(quadSampler, fragmentInput.textureCoordinate);
    float4 color = inTexture.sample(inSampler, vertexIn.textureCoordinate);
//
//    half luminance = dot(color.rgb, luminanceWeighting);
    float3 luminanceWeighting = float3(0.2125, 0.7154, 0.0721);
    float luminance = dot(color.rgb, luminanceWeighting);
//
//    half4 shadowResult = mix(color, max(color, half4( mix(half3(uniform.shadowTintColor), color.rgb, luminance), color.a)), half(uniform.shadowTintIntensity));
    float4 shadowResult = mix(color, max(color, float4( mix(float3(shadowColor), color.rgb, luminance), color.a)), half(shadowIntensity));
//    half4 highlightResult = mix(color, min(shadowResult, half4( mix(shadowResult.rgb, half3(uniform.highlightTintColor), luminance), color.a)), half(uniform.highlightTintIntensity));
    float4 highlightResult = mix(color, min(shadowResult, float4( mix(shadowResult.rgb, float3(highlightColor), luminance), color.a)), float(highlightIntensity));
//
//    return half4(mix(shadowResult.rgb, highlightResult.rgb, luminance), color.a);
    return float4(mix(shadowResult.rgb, highlightResult.rgb, luminance), color.a);
}


