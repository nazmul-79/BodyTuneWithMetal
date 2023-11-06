//
//  bcm_color_splash.metal
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 14/2/23.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_color_splash(
                                 VertexOut vertexIn [[stage_in]],
                                 texture2d<float, access::sample> inTexture [[texture(0)]],
                                 sampler inSampler [[sampler(0)]],
                                 constant float4 &inputSelectedColor [[ buffer(1) ]],
                                 constant float &inputMinHue [[ buffer(2) ]],
                                 constant float &inputMaxHue [[ buffer(3) ]]
                                 ) {
                                     float2 coord = vertexIn.textureCoordinate;
                                     float4 inColor = inTexture.sample(inSampler, coord);
                                     float3 inputHSLColor = rgb2hsl(inputSelectedColor.rgb);
                                     float hue = inputHSLColor.x;
                                     float minHueLim = hue-inputMinHue;
                                     float maxHueLim = inputMaxHue + hue;
                                     float3 currHSLColor = rgb2hsl(inColor.rgb);
                                     
                                     if(maxHueLim <= 1.0){
                                         if(currHSLColor.x >= hue && currHSLColor.x <= maxHueLim){
                                             return inColor;
                                         }
                                     }
                                     else{
                                         float modMaxHueLim = fmod(maxHueLim, 1.0);
                                         if((currHSLColor.x >= hue && currHSLColor.x <= 1.0 )
                                            || (currHSLColor.x >=0 && currHSLColor.x <= modMaxHueLim)){
                                             return inColor;
                                         }
                                     }
                                     
                                     if(minHueLim >= 0.0){
                                         if(currHSLColor.x >= minHueLim && currHSLColor.x <= hue){
                                             return inColor;
                                         }
                                     }
                                     else{
                                         float modMinHueLim = 1.0 + minHueLim;
                                         if((currHSLColor.x >= 0.0 && currHSLColor.x <= hue) ||
                                            (currHSLColor.x >= modMinHueLim && currHSLColor.x  <= 1.0)){
                                             return inColor;
                                         }
                                     }
                                     
                                     currHSLColor.y = 0;
                                     return float4(hsl2rgb(currHSLColor), inColor.a);
                                 }





