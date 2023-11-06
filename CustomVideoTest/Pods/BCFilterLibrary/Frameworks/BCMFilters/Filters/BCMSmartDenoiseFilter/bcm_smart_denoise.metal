//
//  bcm_smart_denoise.metal
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 26/2/23.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

#define INV_SQRT_OF_2PI 0.39894228040143267793994605993439  // 1.0/SQRT_OF_2PI
#define INV_PI 0.31830988618379067153776752674503

fragment float4 bcm_smart_denoise(
                                  VertexOut vertexIn [[stage_in]],
                                  texture2d<float, access::sample> inTexture [[texture(0)]],
                                  sampler inSampler [[sampler(0)]],
                                  constant float &inputSigma [[ buffer(0) ]],
                                  constant float &inputKSigma [[ buffer(1) ]],
                                  constant float &inputThreshold [[ buffer(2) ]]) {
                                      
                                      
                                      float radius = round(inputKSigma*inputSigma);
                                      float radQ = radius * radius;
                                      
                                      float invSigmaQx2 = .5 / (inputSigma * inputSigma);      // 1.0 / (sigma^2 * 2.0)
                                      float invSigmaQx2PI = INV_PI * invSigmaQx2;    // 1.0 / (sqrt(PI) * sigma)
                                      
                                      float invThresholdSqx2 = .5 / (inputThreshold * inputThreshold);     // 1.0 / (sigma^2 * 2.0)
                                      float invThresholdSqrt2PI = INV_SQRT_OF_2PI / inputThreshold;   // 1.0 / (sqrt(2*PI) * sigma)
                                      
                                      float2 uv = vertexIn.textureCoordinate;
                                      float4 centrPx = inTexture.sample(inSampler, uv);
                                      
                                      float zBuff = 0.0;
                                      float4 aBuff = float4(0.0);
                                      float2 size = float2(inTexture.get_width(), inTexture.get_height());
                                      
                                      for(float x=-radius; x <= radius; x++) {
                                          float pt = sqrt(radQ-x*x);  // pt = yRadius: have circular trend
                                          for(float y=-pt; y <= pt; y++) {
                                              float2 d = float2(x,y);
                                              
                                              float blurFactor = exp( -dot(d , d) * invSigmaQx2 ) * invSigmaQx2PI;
                                              
                                              float4 walkPx = inTexture.sample(inSampler, uv+d/size);
//                                              texture(tex,uv+d/size);
                                              
                                              float4 dC = walkPx-centrPx;
                                              float deltaFactor = exp( -dot(dC, dC) * invThresholdSqx2) * invThresholdSqrt2PI * blurFactor;
                                              
                                              zBuff += deltaFactor;
                                              aBuff += deltaFactor*walkPx;
                                          }
                                      }
                                      return aBuff/zBuff;
                                  }





