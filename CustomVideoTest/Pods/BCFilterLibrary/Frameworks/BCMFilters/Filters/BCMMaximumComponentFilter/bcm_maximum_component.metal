//
//  bcm_maximum_component.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 25/1/21.
//

#include <metal_stdlib>
#include "MTIShaderLib.h"

using namespace metal;
using namespace metalpetal;


fragment float4 bcm_maximum_component(
                                      VertexOut vertexIn [[stage_in]],
                                      texture2d<float, access::sample> inTexture [[texture(0)]],
                                      sampler inSampler [[sampler(0)]])
{
    float4 textureColor = inTexture.sample(inSampler, vertexIn.textureCoordinate);
    float val = max(max(textureColor.r, textureColor.g), textureColor.b);
    return vector_float4(vector_float3(val),textureColor.a);
}


