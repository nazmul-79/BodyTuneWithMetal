//
//  bcm_image_sharpen.metal
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 2/12/20.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

float2 validateCoordinate(float2 point, float2 shift, float2 current){
    point.x  = point.x < 0.0 ? current.x + shift.x : point.x;
    point.y  = point.y < 0.0 ? current.y + shift.y : point.y;
    
    point.x  = point.x > 1.0 ? current.x - shift.x : point.x;
    point.y  = point.y > 1.0 ? current.y - shift.y : point.y;
    
    return point;
}

fragment float4 bcm_sharpen(
                      VertexOut vertexIn [[stage_in]],
                      texture2d<float, access::sample> inTexture [[texture(0)]],
                      sampler inSampler [[sampler(0)]],
                      constant float &width [[ buffer(0) ]],
                      constant float &height [[ buffer(1) ]],
                      constant float &sharpness [[ buffer(2) ]]
                      )
{
    float2 xy = vertexIn.textureCoordinate;
    
    float2 widthStep = float2(width, 0.0);
    float2 heightStep = float2(0.0, height);
    
    float2 leftXY = xy - widthStep;
    leftXY = validateCoordinate(leftXY, widthStep, xy);
    
    float2 rightXY = xy + widthStep;
    rightXY = validateCoordinate(rightXY, widthStep, xy);
    
    float2 bottomXY = xy - heightStep;
    bottomXY = validateCoordinate(bottomXY, heightStep, xy);
    
    float2 topXY = xy ;
    
    float4 color = inTexture.sample(inSampler, xy);
    float3 currentColor = color.rgb;
    float3 leftColor = inTexture.sample(inSampler, leftXY).rgb;
    float3 rightColor = inTexture.sample(inSampler, rightXY).rgb;
    float3 bottomColor = inTexture.sample(inSampler, bottomXY).rgb;
    float3 topColor = inTexture.sample(inSampler, topXY).rgb;
    
    float centerMultiplier = 1.0 + 4.0 * sharpness;
    float edgeMultiplier = sharpness;

    return float4(currentColor * centerMultiplier - (leftColor * edgeMultiplier + rightColor * edgeMultiplier + bottomColor * edgeMultiplier + topColor * edgeMultiplier), color.a);
   
}
