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


fragment float4 bcm_gamma_adjust(
                                 VertexOut vertexIn [[stage_in]],
                                 texture2d<float, access::sample> inTexture [[texture(0)]],
                                 sampler inSampler [[sampler(0)]],
                                 constant float &inputPower [[ buffer(1) ]])
{
    float4 textureColor = inTexture.sample(inSampler, vertexIn.textureCoordinate);
    return vector_float4(pow(textureColor.rgb, vector_float3(inputPower)),textureColor.w);
}
