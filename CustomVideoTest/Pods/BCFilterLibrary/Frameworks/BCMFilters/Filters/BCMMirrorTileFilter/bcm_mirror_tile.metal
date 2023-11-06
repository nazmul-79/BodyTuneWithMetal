//
//  bcm_mirror_tile.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 12/7/20.
//

#include "../../BCMShaderLib.hh"
#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;
using namespace bcmetal;


fragment float4 bcm_mirror_tile(
                                   VertexOut vertexIn [[stage_in]],
                                   texture2d<float, access::sample> inTexture [[texture(0)]],
                                   sampler inSampler [[sampler(0)]],
                                   constant uint2 &tileSize [[ buffer(0) ]],
                                   constant float2 &scale [[ buffer(1) ]],
                                   constant float2 &offset [[ buffer(2) ]],
                                   constant float &angle [[ buffer(3) ]]
                                   )
{
    float2 textureSize = float2(inTexture.get_width(), inTexture.get_height());
    float2 textureCoordinate = vertexIn.textureCoordinate;
    float2 curCoord =  textureCoordinate * textureSize;
    float2 position = float2(curCoord.x - offset.x,
                             curCoord.y - offset.y);
    position = bcm_rotm(angle) * position;
    position += float2(tileSize.x / 2.0, tileSize.y / 2.0);
    int2 gridPos = int2(floor(position.x/tileSize.x), floor(position.y/tileSize.y));
    int lowerX = gridPos.x * tileSize.x;
    int lowerY = gridPos.y * tileSize.y;
    
    float2 pixelPosition = float2(position.x - lowerX, position.y - lowerY);
    pixelPosition.x += (pixelPosition.x < 0) ? tileSize.x : 0;
    pixelPosition.y += (pixelPosition.y < 0) ? tileSize.y : 0;
    pixelPosition.x = (gridPos.x % 2 == 0) ? pixelPosition.x : tileSize.x - pixelPosition.x - 1;
    pixelPosition.y = (gridPos.y % 2 == 0) ? pixelPosition.y : tileSize.y - pixelPosition.y - 1;
    float2 destCoord = (pixelPosition * scale)/textureSize;
    return inTexture.sample(inSampler, destCoord);
}

