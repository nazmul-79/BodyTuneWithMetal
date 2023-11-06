//
//  bcm_toon.metal
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 15/9/22.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;


fragment float4 bcm_toon(
                           VertexOut vertexIn [[stage_in]],
                           texture2d<float, access::sample> inTexture [[texture(0)]],
                           sampler inSampler [[sampler(0)]],
                           constant float &threshold [[ buffer(0) ]],
                           constant float &quantLevel [[ buffer(1) ]],
                           constant float &outlineStep [[ buffer(2) ]]
                        )
{
    float quantizationLevels = quantLevel;
    
    float2 widthStep = float2(outlineStep, 0.0);
    float2 heightStep = float2(0.0, outlineStep);
    float2 widthHeightStep = float2(outlineStep, outlineStep);
    float2 widthNegativeHeightStep = float2(outlineStep, -outlineStep);
    
    float2 bottomLeftTextureCoordinate = vertexIn.textureCoordinate - widthNegativeHeightStep;
    float2 topRightTextureCoordinate = vertexIn.textureCoordinate + widthNegativeHeightStep;
    float2 topLeftTextureCoordinate = vertexIn.textureCoordinate - widthHeightStep;
    float2 bottomRightTextureCoordinate = vertexIn.textureCoordinate + widthHeightStep;
    float2 leftTextureCoordinate  = vertexIn.textureCoordinate - widthStep;
    float2 rightTextureCoordinate = vertexIn.textureCoordinate + widthStep;
    float2 bottomTextureCoordinate = vertexIn.textureCoordinate + heightStep;
    float2 topTextureCoordinate = vertexIn.textureCoordinate - heightStep;
    
    float4 textureColor = inTexture.sample(inSampler, vertexIn.textureCoordinate);
    float bottomLeftIntensity = inTexture.sample(inSampler, bottomLeftTextureCoordinate).r;
    float topRightIntensity = inTexture.sample(inSampler, topRightTextureCoordinate).r;
    float topLeftIntensity = inTexture.sample(inSampler, topLeftTextureCoordinate).r;
    float bottomRightIntensity = inTexture.sample(inSampler, bottomRightTextureCoordinate).r;
    float leftIntensity = inTexture.sample(inSampler, leftTextureCoordinate).r;
    float rightIntensity = inTexture.sample(inSampler, rightTextureCoordinate).r;
    float bottomIntensity = inTexture.sample(inSampler, bottomTextureCoordinate).r;
    float topIntensity = inTexture.sample(inSampler, topTextureCoordinate).r;
    
    float h = -topLeftIntensity - 2.0 * topIntensity - topRightIntensity + bottomLeftIntensity + 2.0 * bottomIntensity + bottomRightIntensity;
    float v = -bottomLeftIntensity - 2.0 * leftIntensity - topLeftIntensity + bottomRightIntensity + 2.0 * rightIntensity + topRightIntensity;
    
    float mag = length(float2(h, v));
    
    float3 posterizedImageColor = floor((textureColor.rgb * quantizationLevels) + 0.5) / quantizationLevels;
    
    float thresholdTest = 1.0 - step(threshold, mag);
    
    return float4(posterizedImageColor * thresholdTest, textureColor.a);
}
