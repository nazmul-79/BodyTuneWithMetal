//
//  bcm_simple_fish_eye.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 13/7/20.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_simple_fish_eye(
                              VertexOut vertexIn [[stage_in]],
                              texture2d<float, access::sample> inTexture [[texture(0)]],
                              sampler inSampler [[sampler(0)]],
                              constant float &concaveRadius [[ buffer(1) ]],
                              constant float &sphereRadius [[ buffer(2) ]]
                              )
{
    float2 currentCoord = vertexIn.textureCoordinate;
    float2 cellCenter = float2(0.5, 0.5);
    float2 offsetDestCoord = float2(currentCoord.x, currentCoord.y);
    float distanceFromCenter = distance(cellCenter, offsetDestCoord) * 1 / concaveRadius;
    float normalizedDepth = concaveRadius * sqrt(1.0 - distanceFromCenter * distanceFromCenter);
    float2 sphereNormalXY = float2(offsetDestCoord - cellCenter);
    float3 sphereNormal = normalize(float3(sphereNormalXY, normalizedDepth));
    float3 reflectVector = refract(float3(0.0, 0.0, -1.0), sphereNormal, sphereRadius);
    float2 destCoord = (reflectVector.xy + 1) * 0.5;
    destCoord = float2(1.0 - destCoord.x, 1.0 - destCoord.y);
    return inTexture.sample(inSampler, destCoord);
}
