//
//  bcm_sepia_tone.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 27/1/21.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_sepia_tone(
                               VertexOut vertexIn [[stage_in]],
                               texture2d<float, access::sample> inTexture [[texture(0)]],
                               sampler inSampler [[sampler(0)]],
                               constant float &inputIntensity [[ buffer(0) ]]) {
    
    float4 textureColor = inTexture.sample(inSampler, vertexIn.textureCoordinate);
    vector_float3 srcColor = textureColor.rgb;
    vector_float3 fragColor = vector_float3(0.0);
    
    fragColor.r = dot(textureColor.rgb, vector_float3(.393,.769,.189)*vector_float3(inputIntensity));
    fragColor.g = dot(textureColor.rgb, vector_float3(.349,.686,.168)*vector_float3(inputIntensity));
    fragColor.b = dot(textureColor.rgb, vector_float3(.272,.534,.131)*vector_float3(inputIntensity));
    
    return vector_float4(mix(srcColor.rgb+fragColor.rgb, fragColor.rgb, inputIntensity),1.0);
}
