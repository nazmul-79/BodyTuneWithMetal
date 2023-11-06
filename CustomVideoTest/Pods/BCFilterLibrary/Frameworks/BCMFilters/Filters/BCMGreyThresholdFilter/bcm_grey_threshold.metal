//
//  bcm_grey_threshold.metal
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 4/8/20.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;


fragment float4 bcm_grey_threshold(
                              VertexOut vertexIn [[stage_in]],
                              texture2d<float, access::sample> inTexture [[texture(0)]],
                              sampler inSampler [[sampler(0)]],
                              constant float &thresholdValue [[ buffer(0) ]]
                              )
{
    float4 textureColor = inTexture.sample(inSampler, vertexIn.textureCoordinate);
    float luminance = lum(textureColor);
    return float4(smoothstep(0.0, thresholdValue, luminance));
}
