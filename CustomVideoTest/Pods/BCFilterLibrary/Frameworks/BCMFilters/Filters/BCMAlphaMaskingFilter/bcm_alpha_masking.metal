//
//  bcm_alpha_masking.metal
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 30/4/23.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;


fragment float4 bcm_alpha_masking(
                                  VertexOut vertexIn [[stage_in]],
                                  texture2d<float, access::sample> inTexture [[texture(0)]],
                                  texture2d<float, access::sample> inTextureMask [[texture(1)]],
                                  sampler inSampler [[sampler(0)]],
                                  sampler inSamplerMask [[sampler(1)]])
{
    
    float4 textureColor = inTexture.sample(inSampler, vertexIn.textureCoordinate);
    float maskAlpha = inTextureMask.sample(inSamplerMask, vertexIn.textureCoordinate).a;
    return maskAlpha > 0.3 ? textureColor : float4(0,0,0,0);
}


