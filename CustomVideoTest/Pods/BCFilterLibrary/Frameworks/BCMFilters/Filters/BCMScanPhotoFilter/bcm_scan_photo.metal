//
//  bcm_scan_photo_shader.metal
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 16/2/23.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_scan_photo(
                               VertexOut vertexIn [[stage_in]],
                               texture2d<float, access::sample> inputTexture [[texture(0)]],
                               sampler inSampler [[sampler(0)]],
                               constant float &inputWidth [[ buffer(1) ]],
                               constant int &inputDirection [[ buffer(2) ]]
                               )  {
                                   float2 textureCoordinate = vertexIn.textureCoordinate;
                                   float4 textureColor = inputTexture.sample(inSampler, textureCoordinate);
                                   float4 yAxisColor = inputTexture.sample(inSampler, float2(textureCoordinate.x, inputWidth));
                                   float4 yAxisOppColor = inputTexture.sample(inSampler, float2(textureCoordinate.x, 1-inputWidth));
                                   
                                   float4 xAxisColor = inputTexture.sample(inSampler, float2(inputWidth, textureCoordinate.y));
                                   float4 xAxisOppColor = inputTexture.sample(inSampler, float2(1-inputWidth, textureCoordinate.y));
                                   
                                   // left
                                   if(inputDirection == 0 && textureCoordinate.x < inputWidth){
                                       return xAxisColor;
                                   }
                                   if(inputDirection == 1 && textureCoordinate.x > 1-inputWidth){
                                       return xAxisOppColor;
                                   }
                                   
                                   if(inputDirection == 2 && textureCoordinate.y < inputWidth){
                                       return yAxisColor;
                                   }
                                   
                                   if(inputDirection == 3 && textureCoordinate.y > 1 - inputWidth){
                                       return yAxisOppColor;
                                   }
                                   
                                   return textureColor;
                               }

