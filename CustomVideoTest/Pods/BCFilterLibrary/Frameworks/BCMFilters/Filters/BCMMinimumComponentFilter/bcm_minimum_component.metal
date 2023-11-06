//
//  bcm_minimum_component.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 26/1/21.
//

#include <metal_stdlib>
#include "MTIShaderLib.h"

using namespace metal;
using namespace metalpetal;


fragment float4 bcm_minimum_component(
                                      VertexOut vertexIn [[stage_in]],
                                      texture2d<float, access::sample> inTexture [[texture(0)]],
                                      sampler inSampler [[sampler(0)]])
{
    float4 textureColor = inTexture.sample(inSampler, vertexIn.textureCoordinate);
    float val = min(min(textureColor.r, textureColor.g), textureColor.b);
    return vector_float4(vector_float3(val),textureColor.a);
}
