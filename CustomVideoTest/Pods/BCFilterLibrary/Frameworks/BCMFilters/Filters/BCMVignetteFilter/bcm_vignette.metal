//
//  bcm_vignette.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 9/7/20.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_vignette(
                               VertexOut vertexIn [[stage_in]],
                               texture2d<float, access::sample> inTexture [[texture(0)]],
                               sampler inSampler [[sampler(0)]],
                               constant float2 &center [[ buffer(0) ]],
                               constant float4 &color [[ buffer(1) ]],
                               constant float &start [[ buffer(2) ]],
                               constant float &end [[ buffer(4) ]]
                               )
{
    float2 textureSize = float2(inTexture.get_width(), inTexture.get_height());
    float2 textureCoordinate = vertexIn.textureCoordinate;
    float2 curCoord = textureCoordinate * textureSize;
    
    float4 sourceImageColor = inTexture.sample(inSampler, textureCoordinate);
    float d = distance(curCoord, center);
    float percent = smoothstep(start, end, d);
    float4 output = float4(mix(sourceImageColor, color, percent));
    return float4(output.rgb, output.a*sourceImageColor.a);
}
