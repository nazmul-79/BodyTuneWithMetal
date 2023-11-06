//
//  bcm_neo_vignette.metal
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 3/5/23.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;


fragment float4 bcm_neo_vignette(
                                 VertexOut vertexIn [[stage_in]],
                                 texture2d<float, access::sample> inTexture [[texture(0)]],
                                 texture2d<float, access::sample> inTextureMask [[texture(1)]],
                                 sampler inSampler [[sampler(0)]],
                                 sampler inSamplerMask [[sampler(1)]],
                                 constant float &inputX [[ buffer(0) ]],
                                 constant float &inputY [[ buffer(1) ]],
                                 constant float &inputSize [[ buffer(2) ]],
                                 constant float &inputRoundness [[ buffer(3) ]],
                                 constant float2 &inputCenter [[ buffer(4) ]])
{
    // Calculate distance from the center
    float2 texCoord = vertexIn.textureCoordinate;
    float3 inputColor = inTexture.sample(inSampler, texCoord).rgb;
    float3 mxColor = inTextureMask.sample(inSamplerMask, texCoord).rgb;
    
    float width = inTexture.get_width();
    float height = inTexture.get_height();
    float r = width/height;
    float roundness = inputRoundness/0.5;
    
    float2 d = texCoord - inputCenter;
    
    if(r < 1.0){
        float mx = 1;
        float mn = r;
        if(roundness > 1.0){
//            float f = abs(texCoord.x - 0.5)*2;
//            float mxR = mn + (mx-mn);
//            float dd = mxR+(roundness- 1)*f;
//            d.y /= dd;
//            d.x /= dd;
        }
        else{
            float dd =  mn + (mx-mn)*roundness;
            d.y /= dd;
        }
    }
    else if(r > 1.0){
        float mx = 1;
        float mn = r;
        if(roundness > 1.0){

        }
        else{
            float dd = (mn + (mx-mn)*roundness);
            d.x *= dd;
        }
    }
    else{
        if(inputRoundness > 0.5){
            float rr = r*(inputRoundness+0.5);
            d.x /= rr;
            d.y /= rr;
        }
    }
    
    float dist = length(d);
    // size
    dist /= inputSize;
    
    // Calculate the vignette factor
    float vignette = 1.0 - dist;
    vignette = smoothstep(inputX, inputY, vignette);
    
    // Apply vignette factor to the input color
    float3 finalColor = mix(inputColor, mxColor, vignette);
    
    return float4(finalColor, 1.0);
}
    
