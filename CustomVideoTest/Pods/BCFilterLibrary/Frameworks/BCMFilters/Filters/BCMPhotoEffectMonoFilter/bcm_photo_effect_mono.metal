//
//  bcm_gamma_adjust.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 26/1/21.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;


fragment float4 bcm_photo_effect_mono(
                                      VertexOut vertexIn [[stage_in]],
                                      texture2d<float, access::sample> inTexture [[texture(0)]],
                                      sampler inSampler [[sampler(0)]],
                                      constant float &inputPower [[ buffer(1) ]])
{
    float4 textureColor = inTexture.sample(inSampler, vertexIn.textureCoordinate);
    
    float luminance = lum(textureColor);
    float4 desat = float4(float3(luminance), 1.0);
    
    float4 outputColor = float4(
                                (desat.r < 0.5 ? (2.0 * desat.r * 0.5) : (1.0 - 2.0 * (1.0 - desat.r) * (1.0 - 0.5))),
                                (desat.g < 0.5 ? (2.0 * desat.g * 0.5) : (1.0 - 2.0 * (1.0 - desat.g) * (1.0 - 0.5))),
                                (desat.b < 0.5 ? (2.0 * desat.b * 0.5) : (1.0 - 2.0 * (1.0 - desat.b) * (1.0 - 0.5))),1.0);
    
    float3 finalColor = (float3(outputColor.rgb) - float3(0.5) ) * 1.1  + float3(0.57);
    return float4(finalColor, textureColor.a);
}
