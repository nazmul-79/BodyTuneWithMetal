//
//  bcm_crt_color_stripe.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 13/7/20.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_crt_color_stripe(
                          VertexOut vertexIn [[stage_in]],
                          texture2d<float, access::sample> inTexture [[texture(0)]],
                          sampler inSampler [[sampler(0)]],
                          constant float &blockWidth [[ buffer(0) ]]
                          )
{
    float2 currentCoord = vertexIn.textureCoordinate;
    float4 currentColor = inTexture.sample(inSampler, currentCoord);
    
    int dY = fmod(currentCoord.x/blockWidth, 3);
    
    currentColor.r *= (dY == 0 ? 1.0 : 0.1);
    currentColor.g *= (dY == 1 ? 1.0 : 0.1);
    currentColor.b *= (dY == 2 ? 1.0 : 0.1);
    
    currentColor.r *= 0.3;
    currentColor.g *= 0.3;
    currentColor.b *= 0.3;
    return currentColor;
}

