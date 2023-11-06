//
//  bcm_emboss_filter.metal
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 9/4/23.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;


fragment float4 bcm_emboss_filter(
                                  VertexOut vertexIn [[stage_in]],
                                  texture2d<float, access::sample> inTexture [[texture(0)]],
                                  sampler inSampler [[sampler(0)]],
                                  constant float &inputIntensity [[ buffer(1) ]]
                                  )
{
    float2 tc = vertexIn.textureCoordinate;
    float4 col = inTexture.sample(inSampler, tc);
    float w = inTexture.get_width();
    float h = inTexture.get_height();
    float3 emColor = (inTexture.sample(inSampler, tc + float2(-1.0/w, -1.0/h)).rgb) * 3.0 +
    (inTexture.sample(inSampler, tc + float2(0.0, 0.0)).rgb) * -1.0 +
    (inTexture.sample(inSampler, tc + float2(1.0/w, 1.0/h)).rgb) * -1.0;
    float3 result = mix(col.rgb, emColor, inputIntensity);
    return float4(result, col.a);
}


