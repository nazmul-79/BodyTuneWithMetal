//
//  bcm_lined_screen.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 8/7/20.
//

#include "../../BCMShaderLib.hh"
#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;
using namespace bcmetal;

fragment float4 bcm_lined_screen(
    VertexOut vertexIn [[stage_in]],
    texture2d<float, access::sample> inTexture [[texture(0)]],
    sampler inSampler [[sampler(0)]],
    constant float &angle [[buffer(0)]],
    constant float &scale [[buffer(1)]],
    constant float &amount [[buffer(2)]],
    constant float &saturation [[buffer(3)]],
    constant bool &isGrayscale [[buffer(4)]])
{
    float2 textureSize = float2(inTexture.get_width(), inTexture.get_height());
    float2 textureCoordinate = vertexIn.textureCoordinate * textureSize;

    float3 pixelColor = inTexture.sample(inSampler, vertexIn.textureCoordinate).rgb;
    pixelColor = (isGrayscale) ? bcm_gray_scale(pixelColor) : pixelColor;
    float2 p = bcm_rotm(angle) * textureCoordinate * scale;
    float pattern = sin(p.x) * amount;
    pixelColor = pixelColor * 10.0 * saturation - 5.0 + pattern;
    return float4(pixelColor.rgb, 1.0);
}

