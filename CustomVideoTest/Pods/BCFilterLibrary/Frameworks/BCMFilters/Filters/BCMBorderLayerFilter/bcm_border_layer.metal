//
//  bcm_border_layer.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 9/7/20.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;


fragment float4 bcm_border_layer(
                            VertexOut vertexIn [[stage_in]],
                            texture2d<float, access::sample> inTexture [[texture(0)]],
                            sampler inSampler [[sampler(0)]],
                            constant float4 &borderColor [[ buffer(1) ]],
                            constant float &borderWidth [[ buffer(2) ]],
                            constant float &cornerRadius [[ buffer(3) ]]
                            )
{
    float2 textureSize = float2(inTexture.get_width(), inTexture.get_height());
    float2 textureCoordinate = vertexIn.textureCoordinate;
    float2 curCoord = textureCoordinate * textureSize;
    float x = (curCoord.x<borderWidth)? borderWidth: ((curCoord.x>(textureSize.x-borderWidth))? (textureSize.x-borderWidth): curCoord.x);
    float y = (curCoord.y<borderWidth)? borderWidth: ((curCoord.y>(textureSize.y-borderWidth))? (textureSize.y-borderWidth): curCoord.y);
    
    float4 sourceImageColor = inTexture.sample(inSampler, textureCoordinate);
    float d = distance(float2(x,y), curCoord);
    float percent = smoothstep(0, cornerRadius, d);
    return float4(mix(sourceImageColor.rgb, borderColor.rgb, percent), sourceImageColor.a);
}


