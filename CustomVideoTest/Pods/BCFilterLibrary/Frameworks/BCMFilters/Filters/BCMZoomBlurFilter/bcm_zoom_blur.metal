//
//  bcm_zoom_blur.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 6/7/20.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_zoom_blur(
    VertexOut vertexIn [[stage_in]],
    texture2d<float, access::sample> inTexture [[texture(0)]],
    sampler inSampler [[sampler(0)]],
    constant float2 &blurCenter [[buffer(1)]],
    constant float &blurSize [[buffer(2)]])
{
    float2 textureSize = float2(inTexture.get_width(), inTexture.get_height());
    float2 textureCoordinate = vertexIn.textureCoordinate;
    float2 focus = textureCoordinate - blurCenter;
    float4 outColor = float4(0, 0, 0, 1);
    int focusDetail = 9;

    for (int i = 0; i < focusDetail; i++) {
        float power = 1.0 - blurSize * (1.0 / textureSize.x) * float(i);
        outColor.rgb += inTexture.sample(inSampler, focus * power + blurCenter).rgb;
    }

    outColor.rgb *= 1.0 / float(focusDetail);

    return outColor;
}
