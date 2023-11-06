//
//  bcm_color_noise_reduction.metal
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 26/2/23.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

#define s2(a, b)                temp = a; a = min(a, b); b = max(temp, b);
#define mn3(a, b, c)            s2(a, b); s2(a, c);
#define mx3(a, b, c)            s2(b, c); s2(a, c);

#define mnmx3(a, b, c)            mx3(a, b, c); s2(a, b);                                   // 3 exchanges
#define mnmx4(a, b, c, d)        s2(a, b); s2(c, d); s2(a, c); s2(b, d);                   // 4 exchanges
#define mnmx5(a, b, c, d, e)    s2(a, b); s2(c, d); mn3(a, c, e); mx3(b, d, e);           // 6 exchanges
#define mnmx6(a, b, c, d, e, f) s2(a, d); s2(b, e); s2(c, f); mn3(a, b, c); mx3(d, e, f); // 7 exchanges



fragment float4 bcm_color_noise_reduction(
                                          VertexOut vertexIn [[stage_in]],
                                          texture2d<float, access::sample> inTexture [[texture(0)]],
                                          sampler inSampler [[sampler(0)]],
                                          constant float &inputSigma [[ buffer(0) ]]) {
                                              float2 uv = vertexIn.textureCoordinate;
                                              float4 color = inTexture.sample(inSampler, uv);
                                              float3 v[9];
                                              // Add the pixels which make up our window to the pixel array.
                                              for(int dX = -1; dX <= 1; ++dX) {
                                                  for(int dY = -1; dY <= 1; ++dY) {
                                                      float2 offset = float2(float(dX)/(inTexture.get_width()*inputSigma),
                                                                             float(dY)/(inTexture.get_height()*inputSigma));
                                                      v[(dX + 1) * 3 + (dY + 1)] =
                                                      max( inTexture.sample(inSampler, uv + offset).rgb, float3(0.0));
                                                  }
                                              }
                                              
                                              float3 temp;
                                              mnmx6(v[0], v[1], v[2], v[3], v[4], v[5]);
                                              mnmx5(v[1], v[2], v[3], v[4], v[6]);
                                              mnmx4(v[2], v[3], v[4], v[7]);
                                              mnmx3(v[3], v[4], v[8]);
                                              return float4(pow( v[4], float3(0.45)),color.a);
                                          }


