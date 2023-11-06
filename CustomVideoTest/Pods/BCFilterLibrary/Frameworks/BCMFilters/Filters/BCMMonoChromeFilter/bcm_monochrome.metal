//
//  bcm_monochrome.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 7/7/20.
//

#include <metal_stdlib>
#include "MTIShaderLib.h"

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_monochrome(
                      VertexOut vertexIn [[stage_in]],
                      texture2d<float, access::sample> inTexture [[texture(0)]],
                      sampler inSampler [[sampler(0)]]
                      )
{
    float2 uv = vertexIn.textureCoordinate;
    float4 pixel = inTexture.sample(inSampler, uv);
    float luminance = dot(pixel.rgb, float3(0.2125, 0.7154, 0.0721));
    
    float4 desat = float4(float3(luminance), 1.0);
    
    float4 output = float4(
           (desat.r < 0.5 ? (2.0 * desat.r * 0.453) : (1.0 - 2.0 * (1.0 - desat.r) * (1.0 - 0.453))),
           (desat.g < 0.5 ? (2.0 * desat.g * 0.454) : (1.0 - 2.0 * (1.0 - desat.g) * (1.0 - 0.454))),
           (desat.b < 0.5 ? (2.0 * desat.b * 0.454) : (1.0 - 2.0 * (1.0 - desat.b) * (1.0 - 0.454))),
            pixel.a);
    output = float4( float3(output.rgb  - 0.5) * 1.2 + 0.5, output.a);
    return  output ;
        
}

