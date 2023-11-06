//
//  bcm_surface_blur.metal
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 27/2/23.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

METAL_FUNC float normpdf(float x, float sigma)
{
    return 0.39894*exp(-0.5*x*x/(sigma*sigma))/sigma;
}

METAL_FUNC float normpdf3(float3 v, float sigma)
{
    return 0.39894*exp(-0.5*dot(v,v)/(sigma*sigma))/sigma;
}

fragment float4 bcm_surface_blur(
                                 VertexOut vertexIn [[stage_in]],
                                 texture2d<float, access::sample> inTexture [[texture(0)]],
                                 sampler inSampler [[sampler(0)]],
                                 constant int &inputRadius [[ buffer(0) ]],
                                 const device float * weights [[buffer(1)]],
                                 constant float &bsigma [[ buffer(2) ]]) {
                                     const int kSize = inputRadius - 1;
                                     
                                     float3 finalColor = float3(0.0);
                                     
                                     float3 c = inTexture.sample(inSampler, vertexIn.textureCoordinate).rgb;
                                     
                                     float Z = 0.0;
                                     
                                     float3 cc;
                                     float factor;
                                     float bZ = 1.0/normpdf(0.0, bsigma);
                                     
                                     for (int i=-kSize; i <= kSize; ++i)
                                     {
                                         for (int j=-kSize; j <= kSize; ++j)
                                         {
                                             cc = inTexture.sample(inSampler, vertexIn.textureCoordinate + float2(i,j)/float2(inTexture.get_width(), inTexture.get_height())).rgb;
                                             factor = normpdf3(cc-c, bsigma) * bZ * weights[kSize+j] * weights[kSize+i];
                                             Z += factor;
                                             finalColor += factor * cc;
                                         }
                                     }
                                     
                                     return float4(finalColor/Z, 1.0);
                                 }





