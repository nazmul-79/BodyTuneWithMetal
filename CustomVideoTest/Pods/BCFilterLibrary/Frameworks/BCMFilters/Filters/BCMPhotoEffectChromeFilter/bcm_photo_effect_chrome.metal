//
//  bcm_photo_effect_chrome.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 27/1/21.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_photo_effect_chrome(
                                        VertexOut vertexIn [[stage_in]],
                                        texture2d<float, access::sample> inTexture [[texture(0)]],
                                        sampler inSampler [[sampler(0)]],
                                        texture2d<float, access::sample> lookUp [[texture(1)]],
                                        sampler lookUpSampler [[sampler(1)]]) {
    float4 textureColor = inTexture.sample(inSampler, vertexIn.textureCoordinate);
    float3 inputTexel = textureColor.rgb;
    inputTexel.r =  lookUp.sample(lookUpSampler, float2(textureColor.r,0.45)).r;
    inputTexel.g =  lookUp.sample(lookUpSampler, float2(textureColor.g,0.55)).g;
    inputTexel.b =  lookUp.sample(lookUpSampler, float2(textureColor.b,0.55)).b;
    
    return float4(inputTexel.rgb, textureColor.a);
}

