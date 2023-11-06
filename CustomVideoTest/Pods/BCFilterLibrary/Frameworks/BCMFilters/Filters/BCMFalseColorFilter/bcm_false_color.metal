//
//  bcm_false_color.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 9/7/20.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_false_color(
                            VertexOut vertexIn [[stage_in]],
                            texture2d<float, access::sample> inTexture [[texture(0)]],
                            sampler inSampler [[sampler(0)]],
                            constant float4 &firstColor [[ buffer(0) ]],
                            constant float4 &secondColor [[ buffer(1) ]]
                            )
{
    float4 textureColor = inTexture.sample(inSampler, vertexIn.textureCoordinate);
    float luma = lum(textureColor);
    return float4(mix(firstColor.rgb, secondColor.rgb, luma), textureColor.a);
}


