//
//  bcm_color_mono_chrome.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 13/7/20.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_color_mono_chrome(
                      VertexOut vertexIn [[stage_in]],
                      texture2d<float, access::sample> inTexture [[texture(0)]],
                      sampler inSampler [[sampler(0)]],
                      constant float4 &color [[ buffer(1) ]],
                      constant float &intensity [[ buffer(2) ]]
                      )
{
    float2 uv = vertexIn.textureCoordinate;
    float4 pixel = inTexture.sample(inSampler, uv);
    float luminance = dot(pixel.rgb, float3(0.2125, 0.7154, 0.0721));
    
    float4 desat = float4(float3(luminance), 1.0);
    
    float4 output = float4(
           (desat.r < 0.5 ? (2.0 * desat.r * color.r) : (1.0 - 2.0 * (1.0 - desat.r) * (1.0 - color.r))),
           (desat.g < 0.5 ? (2.0 * desat.g * color.g) : (1.0 - 2.0 * (1.0 - desat.g) * (1.0 - color.g))),
           (desat.b < 0.5 ? (2.0 * desat.b * color.b) : (1.0 - 2.0 * (1.0 - desat.b) * (1.0 - color.b))),
           1.0);
    output = float4( mix(pixel.rgb, output.rgb, float3(intensity)), pixel.a);
    return  output ;
    
   
}
