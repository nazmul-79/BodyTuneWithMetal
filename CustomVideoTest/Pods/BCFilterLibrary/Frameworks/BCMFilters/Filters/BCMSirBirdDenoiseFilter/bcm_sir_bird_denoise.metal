//
//  bcm_sir_bird_denoise.metal
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 2/4/23.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

#define GOLDEN_ANGLE 2.3999632 //3PI-sqrt(5)PI
//mat2(cos(GOLDEN_ANGLE),sin(GOLDEN_ANGLE),-sin(GOLDEN_ANGLE),cos(GOLDEN_ANGLE));

fragment float4 bcm_sir_bird_denoise(
                                     VertexOut vertexIn [[stage_in]],
                                     texture2d<float, access::sample> inTexture [[texture(0)]],
                                     sampler inSampler [[sampler(0)]],
                                     constant float &inputSampleRate [[ buffer(0) ]],
                                     constant float &inputDistributionBias [[ buffer(1) ]],
                                     constant float &inputPixelMultiplier [[ buffer(2) ]],
                                     constant float &inputInverseHueTolerance [[ buffer(3) ]]) {
                                         float4 currColor = inTexture.sample(inSampler, vertexIn.textureCoordinate);
                                         float3 denoisedColor = float3(0.);
                                         const float sampleRadius = sqrt(float(inputSampleRate));
                                         const float sampleTrueRadius = 0.5/(sampleRadius*sampleRadius);
                                         float2 samplePixel = float2(1.0/inTexture.get_width(),1.0/inTexture.get_height());
                                         float3 sampleCenter = currColor.rgb;
                                         float3 sampleCenterNorm = normalize(sampleCenter);
                                         float  sampleCenterSat  = length(sampleCenter);
                                         
                                         float  influenceSum = 0.0;
//                                         float brightnessSum = 0.0;
                                         
                                         float2 pixelRotated = float2(0.,1.);
                                         float2x2 sample2D = float2x2(cos(GOLDEN_ANGLE),sin(GOLDEN_ANGLE),-sin(GOLDEN_ANGLE),cos(GOLDEN_ANGLE));
                                         
                                         for (float x = 0.0; x <= float(inputSampleRate); x++) {
                                             
                                             pixelRotated *= sample2D;
                                             
                                             float2  pixelOffset    = inputPixelMultiplier*pixelRotated*sqrt(x)*0.5;
                                             
                                             float pixelInfluence = 1.0-sampleTrueRadius*pow(dot(pixelOffset,pixelOffset),inputDistributionBias);
                                             pixelOffset *= samplePixel;
                                             
                                             
                                             float2 offsetCor = vertexIn.textureCoordinate+pixelOffset;
                                             offsetCor.x = offsetCor.x < 0 ? 0 : offsetCor.x;
                                             offsetCor.x = offsetCor.x > 1 ? 1 : offsetCor.x;
                                             offsetCor.y = offsetCor.y < 0 ? 0 : offsetCor.y;
                                             offsetCor.y = offsetCor.y > 1 ? 1 : offsetCor.y;
                                             
                                             float3 thisDenoisedColor = inTexture.sample(inSampler, offsetCor).rgb;
                                             
                                             pixelInfluence *= pixelInfluence*pixelInfluence;
                                             /*
                                              HUE + SATURATION FILTER
                                              */
                                             pixelInfluence *=
                                        pow(0.5+0.5*dot(sampleCenterNorm,normalize(thisDenoisedColor)),inputInverseHueTolerance)
                                             * pow(1.0 - abs(length(thisDenoisedColor)-sampleCenterSat),8.);
                                             
                                             influenceSum += pixelInfluence;
                                             denoisedColor += thisDenoisedColor*pixelInfluence;
                                         }
                                         
                                         return float4(denoisedColor/influenceSum, currColor.a);
                                     }







