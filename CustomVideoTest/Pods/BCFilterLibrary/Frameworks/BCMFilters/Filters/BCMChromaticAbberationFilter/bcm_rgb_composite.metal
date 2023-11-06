//
//  bcm_rgb_composite.metal
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/25/20.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_rgb_composite(
                                  VertexOut vertexIn [[stage_in]],
                                  texture2d<float, access::sample> inTextureRed [[texture(0)]],
                                  texture2d<float, access::sample> inTextureGreen [[texture(1)]],
                                  texture2d<float, access::sample> inTextureBlue [[texture(2)]],
                                  sampler redSampler [[sampler(0)]],
                                  sampler greenSampler [[sampler(1)]],
                                  sampler blueSampler [[sampler(2)]]
                                  )
{
    float4 textureColorRed = inTextureRed.sample(redSampler, vertexIn.textureCoordinate);
    float4 textureColorGreen = inTextureGreen.sample(greenSampler, vertexIn.textureCoordinate);
    float4 textureColorBlue = inTextureBlue.sample(blueSampler, vertexIn.textureCoordinate);
    return float4(textureColorRed.r, textureColorGreen.g, textureColorBlue.b, 1.0);
}
