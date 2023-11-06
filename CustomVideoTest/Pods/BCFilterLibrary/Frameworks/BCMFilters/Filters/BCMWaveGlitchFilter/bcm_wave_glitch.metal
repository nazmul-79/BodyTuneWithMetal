//
//  bcm_wave_glitch.metal
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/31/20.
//

#include "../../BCMShaderLib.hh"
#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;
using namespace bcmetal;

fragment float4 bcm_wave_glitch(
                                VertexOut vertexIn [[stage_in]],
                                texture2d<float, access::sample> inTexture [[texture(0)]],
                                sampler inSampler [[sampler(0)]],
                                constant float2 &waveLength [[ buffer(0) ]],
                                constant float2 &amount [[ buffer(1) ]],
                                constant float2 &offset [[ buffer(2) ]],
                                constant float &angle [[ buffer(3) ]],
                                constant uint &width [[ buffer(4) ]],
                                device float *amountArr[[buffer(5)]],
                                constant uint &arraySize[[buffer(6)]]
                                )
{
    float2 textureSize = float2(inTexture.get_width(), inTexture.get_height());
    float2 textureCoordinate = vertexIn.textureCoordinate;
    float2 curCoord = bcm_rotm(-angle) * (textureCoordinate * textureSize);
    float y = curCoord.y + sin(((float) curCoord.x - offset.x) / waveLength.x) * amount.x;
    float x = curCoord.x + sin(((float) curCoord.y - offset.y) / waveLength.y) * amount.y;
    
    int xInt = x;
    int lowerIndex = xInt / width;
    int upperIndex = lowerIndex + 1;
    lowerIndex = lowerIndex % arraySize;
    upperIndex = upperIndex % arraySize;
    lowerIndex = (lowerIndex + arraySize) % arraySize;
    upperIndex = (upperIndex + arraySize) % arraySize;
    float lowAmount = sin((1.0 - ((1.0 * (xInt % width)) / width)) * M_PI_2_F);
    float upperAmount = 1.0 - lowAmount;
    float yDiff = (lowAmount * amountArr[lowerIndex]) + (upperAmount * amountArr[upperIndex]);
    float2 destCoord = (bcm_rotm(angle) * float2(x, y + yDiff))/textureSize;
    return inTexture.sample(inSampler, destCoord);
    
}
