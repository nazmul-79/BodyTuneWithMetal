//
//  bcm_hue_adjust.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 7/7/20.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_hue_adjust(
                         VertexOut vertexIn [[stage_in]],
                         texture2d<float, access::sample> inTexture [[texture(0)]],
                         sampler inSampler [[sampler(0)]],
                         constant float &hueAdjust [[ buffer(1) ]]
                         )
{
    float2 uv = vertexIn.textureCoordinate;
    float4 pixel = inTexture.sample(inSampler, uv);
    
    const float4 kRGBToYPrime = float4 (0.299, 0.587, 0.114, 0.0);
    const float4 kRGBToI = float4 (0.595716, -0.274453, -0.321263, 0.0);
    const float4 kRGBToQ = float4 (0.211456, -0.522591, 0.31135, 0.0);
    
    const float4 kYIQToR = float4 (1.0, 0.9563, 0.6210, 0.0);
    const float4 kYIQToG = float4 (1.0, -0.2721, -0.6474, 0.0);
    const float4 kYIQToB = float4 (1.0, -1.1070, 1.7046, 0.0);
    
    // Convert to YIQ
    float YPrime = dot (pixel, kRGBToYPrime);
    float I = dot (pixel, kRGBToI);
    float Q = dot (pixel, kRGBToQ);
    
    // Calculate the hue and chroma
    float hue = atan2(Q, I);
    float chroma = sqrt (I * I + Q * Q);
    
    // Make the user's adjustments
    hue += (-hueAdjust); //why negative rotation?
    
    // Convert back to YIQ
    Q = chroma * sin (hue);
    I = chroma * cos (hue);
    
    // Convert back to RGB
    float4 yIQ = float4 (YPrime, I, Q, 0.0);
    pixel.r = dot (yIQ, kYIQToR);
    pixel.g = dot (yIQ, kYIQToG);
    pixel.b = dot (yIQ, kYIQToB);
    
    return pixel;
    
}
