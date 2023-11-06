//
//  bcm_haze_filter.metal
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 14/11/22.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_haze_filter(
                                 VertexOut vertexIn [[stage_in]],
                                 texture2d<float, access::sample> inTexture [[texture(0)]],
                                 sampler inSampler [[sampler(0)]],
                                 constant float &distance [[ buffer(0) ]],
                                 constant float &slope [[ buffer(1) ]]
                                 )
{
    float4 white = float4(1.0);
    half d = vertexIn.textureCoordinate.y * slope + distance;
    
    float4 color = inTexture.sample(inSampler, vertexIn.textureCoordinate);
    color = (color - d * white) / (1.0 - d);
    return color;
}
