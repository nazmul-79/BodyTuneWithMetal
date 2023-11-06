//
//  bcm_wave.metal
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/31/20.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_wave_wrap(
                              VertexOut vertexIn [[stage_in]],
                              texture2d<float, access::sample> inTexture [[texture(0)]],
                              sampler inSampler [[sampler(0)]],
                              constant float2 &waveLength [[ buffer(0) ]],
                              constant float2 &amount [[ buffer(1) ]],
                              constant float2 &offset [[ buffer(2) ]]
                              )
{
    float2 textureSize = float2(inTexture.get_width(), inTexture.get_height());
    float2 textureCoordinate = vertexIn.textureCoordinate;
    float2 curCoord = textureCoordinate * textureSize;
    float y = curCoord.y + sin(((float) curCoord.x - offset.x) / waveLength.x) * amount.x;
    float x = curCoord.x + sin(((float) curCoord.y - offset.y) / waveLength.y) * amount.y;
    float2 destCoord = float2(x, y)/textureSize;
    return inTexture.sample(inSampler, destCoord);
}
