//
//  noir_filter.metal
//  BCFilterLibrary
//
//  Created by Tapos Datta on 16/2/20.
//
#include <metal_stdlib>
#include "MTIShaderLib.h"

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_noir_filter(
                                VertexOut vertexIn [[stage_in]],
                                texture2d<float, access::sample> inTexture [[texture(0)]],
                                sampler inSampler [[sampler(0)]],
                                texture2d<float, access::sample> map1 [[texture(1)]],
                                sampler inSamplerMap1 [[sampler(1)]]
                                )
{
    float2 uv = vertexIn.textureCoordinate;
    float4 pixel = inTexture.sample(inSampler, uv);
    float4 map1Pixels = pixel;
    map1Pixels.r = map1.sample(inSamplerMap1,float2(pixel.r,0.6)).r;
    map1Pixels.g = map1.sample(inSamplerMap1,float2(pixel.g,0.4)).g;
    map1Pixels.b = map1.sample(inSamplerMap1,float2(pixel.b,0.6)).b;
    
    float3 desat = float3( dot( float3(0.7, 0.2, 0.1), map1Pixels.rgb));
    map1Pixels.rgb = mix(map1Pixels.rgb, desat,0.79);
    map1Pixels.rgb = float3(min(1.0, 1.1 * dot(float3(0.2, 0.7, 0.1), map1Pixels.rgb)));
    float4 texel = float4( float3((map1Pixels.rgb - float3(0.55)) * float3(1.4) + float3(0.5)), map1Pixels.a);
    return  texel ;
}
