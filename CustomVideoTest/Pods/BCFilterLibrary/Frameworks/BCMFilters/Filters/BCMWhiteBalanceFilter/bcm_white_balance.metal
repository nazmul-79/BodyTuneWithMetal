//
//  bcm_white_balance.metal
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 14/11/22.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

constant float3 warmFilter = float3(0.93, 0.54, 0.0);
constant float3x3 RGBtoYIQ = float3x3(0.299, 0.587, 0.114, 0.596, -0.274, -0.322, 0.212, -0.523, 0.311);
constant float3x3 YIQtoRGB = float3x3(1.0, 0.956, 0.621, 1.0, -0.272, -0.647, 1.0, -1.105, 1.702);

fragment float4 bcm_white_balance(
    VertexOut vertexIn [[stage_in]],
    texture2d<float, access::sample> inTexture [[texture(0)]],
    sampler inSampler [[sampler(0)]],
    constant float &inputTemperature [[buffer(1)]],
    constant float &inputTint [[buffer(2)]])
{
    float2 textureCoordinate = vertexIn.textureCoordinate;
    
    float4 color = inTexture.sample(inSampler, textureCoordinate);
        
    float3 yiq = RGBtoYIQ * color.rgb; //adjusting tint
    yiq.b = clamp(yiq.b + inputTint*0.5226*0.1, -0.5226, 0.5226);
    float3 rgb = YIQtoRGB * yiq;
    
    float3 processed = float3(
                          (rgb.r < 0.5 ? (2.0 * rgb.r * warmFilter.r) : (1.0 - 2.0 * (1.0 - rgb.r) * (1.0 - warmFilter.r))), //adjusting temperature
                          (rgb.g < 0.5 ? (2.0 * rgb.g * warmFilter.g) : (1.0 - 2.0 * (1.0 - rgb.g) * (1.0 - warmFilter.g))),
                          (rgb.b < 0.5 ? (2.0 * rgb.b * warmFilter.b) : (1.0 - 2.0 * (1.0 - rgb.b) * (1.0 - warmFilter.b))));
    
    return float4(mix(rgb, processed, inputTemperature), color.a);
}
