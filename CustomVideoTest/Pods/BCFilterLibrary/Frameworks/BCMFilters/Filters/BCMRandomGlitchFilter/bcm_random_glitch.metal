//
//  bcm_random_glitch.metal
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/30/20.
//

#include <metal_stdlib>
#include "MTIShaderLib.h"

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_random_glitch_fragment(
                                           VertexOut vertexIn [[stage_in]],
                                           texture2d<float, access::sample> inTexture [[texture(0)]],
                                           sampler inSampler [[sampler(0)]],
                                           constant uint &width [[ buffer(0) ]],
                                           device float *amount[[buffer(1)]],
                                           constant uint &arraySize[[buffer(2)]]
                                           )
{
    float2 textureSize = float2(inTexture.get_width(), inTexture.get_height());
    float2 textureCoordinate = vertexIn.textureCoordinate * textureSize;
    uint y = textureCoordinate.y;
    uint lowerIndex = y / width;
    uint upperIndex = lowerIndex + 1;
    lowerIndex = lowerIndex % arraySize;
    upperIndex = upperIndex % arraySize;
    float lowAmount = sin((1.0 - ((1.0 * (y % width)) / width)) * M_PI_2_F);
    float upperAmount = 1.0 - lowAmount;
    float x = (lowAmount * amount[lowerIndex]) + (upperAmount * amount[upperIndex]);
    float2 destCoord = float2(x + textureCoordinate.x, textureCoordinate.y)/textureSize;
    return inTexture.sample(inSampler, destCoord);
}

kernel void bcm_random_glitch(
                       texture2d<float, access::read> inTexture [[texture(0)]],
                       texture2d<float, access::write> outTexture [[texture(1)]],
                       
                       constant uint &width [[ buffer(0) ]],
                       device float *amount[[buffer(1)]],
                       constant uint &arraySize[[buffer(2)]],
                       uint2 gid [[thread_position_in_grid]] )
{
    uint y = gid.y;
    uint lowerIndex = y / width;
    uint upperIndex = lowerIndex + 1;
    lowerIndex = lowerIndex % arraySize;
    upperIndex = upperIndex % arraySize;
    float lowAmount = sin((1.0 - ((1.0 * (y % width)) / width)) * M_PI_2_F);
    float upperAmount = 1.0 - lowAmount;
    float x = (lowAmount * amount[lowerIndex]) + (upperAmount * amount[upperIndex]);
    const uint2 position = uint2(x+gid.x, gid.y);
    const float4 colorAtPixel = inTexture.read(position);
    outTexture.write(colorAtPixel, gid);
}
