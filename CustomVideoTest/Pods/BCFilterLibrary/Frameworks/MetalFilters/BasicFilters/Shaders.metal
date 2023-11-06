//
//  Shaders.metal
//  FilterCamera
//
//  Created by Nafis Ahmed on 1/27/19.
//  Copyright © 2019 Nafis Ahmed. All rights reserved.
//

#include <metal_stdlib>
#include "MTIShaderLib.h"

using namespace metal;
using namespace metalpetal;

// helper functions

float3 grayScale(float3 col)
{
    return dot(col, float3(0.2126, 0.7152, 0.0722));
}

// sample vertex-function
vertex VertexOut mirrorVertex(
                              const device VertexIn *vertices [[ buffer(0) ]],
                              uint vid [[ vertex_id ]]
                              )
{
    VertexOut outVertex;
    VertexIn inVertex = vertices[vid];
    outVertex.position = inVertex.position;
    outVertex.textureCoordinate = float2(1.0 - inVertex.textureCoordinate.x, inVertex.textureCoordinate.y);
    return outVertex;
}

fragment float4 greyThreshold(
                              VertexOut vertexIn [[stage_in]],
                              texture2d<float, access::sample> inTexture [[texture(0)]],
                              sampler inSampler [[sampler(0)]],
                              constant float &thresholdValue [[ buffer(0) ]]
                              )
{
    float4 textureColor = inTexture.sample(inSampler, vertexIn.textureCoordinate);
    float luma = lum(textureColor);
    return float4(smoothstep(0.0, thresholdValue, luma));
}

kernel void mirrorTile(
                       texture2d<float, access::read> inTexture [[texture(0)]],
                       texture2d<float, access::write> outTexture [[texture(1)]],
                       
                       constant uint2 &tileSize [[ buffer(0) ]],
                       constant float2 &scale [[ buffer(1) ]],
                       constant float2 &offset [[ buffer(2) ]],
                       uint2 gid [[thread_position_in_grid]])
{
    float2 position = float2((float) gid.x - offset.x + (tileSize.x / 2.0),
                             (float) gid.y - offset.y + (tileSize.y / 2.0));
    
    float gx = floor(position.x/tileSize.x);
    float gy = floor(position.y/tileSize.y);
    int2 gridPos = int2((int) gx, (int) gy);
    
    int lowerX = gridPos.x * tileSize.x;
    int lowerY = gridPos.y * tileSize.y;
    
    int2 pixelPosition = int2(position.x - lowerX, position.y - lowerY);
    
    pixelPosition.x += (pixelPosition.x < 0) ? tileSize.x : 0;
    pixelPosition.y += (pixelPosition.y < 0) ? tileSize.y : 0;
    
    pixelPosition.x = (gridPos.x % 2 == 0) ? pixelPosition.x : tileSize.x - pixelPosition.x - 1;
    pixelPosition.y = (gridPos.y % 2 == 0) ? pixelPosition.y : tileSize.y - pixelPosition.y - 1;
    
    float4 color = inTexture.read(uint2(pixelPosition.x * scale.x, pixelPosition.y * scale.y));
    outTexture.write(color, gid);
}
