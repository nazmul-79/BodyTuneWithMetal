//
//  bcm_photo_effect_transfer.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 26/1/21.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;


fragment float4 bcm_photo_effect_transfer(
                                          VertexOut vertexIn [[stage_in]],
                                          texture2d<float, access::sample> inTexture [[texture(0)]],
                                          sampler inSampler [[sampler(0)]])
{
    float4 textureColor = inTexture.sample(inSampler, vertexIn.textureCoordinate);
    float3 outputColor = textureColor.rgb + float3(0.016,0.015,-0.065);
    float3 finalColor = (float3(outputColor.rgb) - float3(0.5) ) * 1.10  + float3(0.5);
    return float4(finalColor, textureColor.a);
}
