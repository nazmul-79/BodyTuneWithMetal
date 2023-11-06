//
//  bcm_displacement_with_mask.metal
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 31/5/21.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;


fragment float4 bcm_displacement_with_mask(
                                     VertexOut vertexIn [[stage_in]],
                                     texture2d<float, access::sample> inTexture [[texture(0)]],
                                     texture2d<float, access::sample> inTextureMask [[texture(1)]],
                                     sampler inSampler [[sampler(0)]],
                                     sampler inSamplerMask [[sampler(1)]],
                                     constant float &horizontalDisplacement [[ buffer(0) ]],
                                     constant float &verticalDisplacement [[ buffer(1) ]]
                                     )
{
    float2 textureShift = inTextureMask.sample(inSamplerMask, vertexIn.textureCoordinate).rg;
    float2 cordinate = vertexIn.textureCoordinate + textureShift * float2(horizontalDisplacement, verticalDisplacement);
    float4 textureColor = inTexture.sample(inSampler, cordinate);
    return textureColor;
}
