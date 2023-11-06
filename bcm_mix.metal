//
//  bcm_mix.metal
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 3/9/23.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;


fragment float4 bcm_mix(
                        VertexOut vertexIn [[stage_in]],
                        texture2d<float, access::sample> inTexture [[texture(0)]],
                        texture2d<float, access::sample> bgTexture [[texture(1)]],
                        texture2d<float, access::sample> maskTexture [[texture(2)]],
                        sampler inSampler [[sampler(0)]],
                        sampler bgSampler [[sampler(1)]],
                        sampler maskSampler [[sampler(2)]]
                        )
{
    float2 uv = vertexIn.textureCoordinate;
    float4 inColor = inTexture.sample(inSampler, uv);
    float4 bgColor = bgTexture.sample(bgSampler, uv);
    float4 maskColor = maskTexture.sample(maskSampler, uv);
    
    float3 ret = mix(inColor.rgb, bgColor.rgb, maskColor.a);
    
    return float4(ret, inColor.a);
}


