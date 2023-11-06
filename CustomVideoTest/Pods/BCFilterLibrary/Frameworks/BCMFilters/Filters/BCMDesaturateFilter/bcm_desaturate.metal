//
//  bcm_desaturate.metal
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 15/1/23.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

//vec4 generic_desaturate(vec3 color, float factor)
//{
//    vec3 lum = vec3(0.299, 0.587, 0.114);
//    vec3 gray = vec3(dot(lum, color));
//    return vec4(mix(color, gray, factor), 1.0);
//}
//
//// Algorithm employed by photoshop to desaturate the input
//vec4 photoshop_desaturate(vec3 color)
//{
//    float bw = (min(color.r, min(color.g, color.b)) + max(color.r, max(color.g, color.b))) * 0.5;
//    return vec4(bw, bw, bw, 1.0);
//}

fragment float4 bcm_desaturate(VertexOut vertexIn [[stage_in]],
                             texture2d<float, access::sample> inTexture
                             [[texture(0)]],
                             sampler inSampler [[sampler(0)]],
                             constant float &inputFactor [[buffer(1)]])
{

    float2 currentCoord = vertexIn.textureCoordinate;
    float3 color = inTexture.sample(inSampler, currentCoord).rgb;
    float3 lum = float3(0.299, 0.587, 0.114);
    float3 gray = float3(dot(lum, color));
    return float4(mix(color, gray, inputFactor), 1.0);
}
