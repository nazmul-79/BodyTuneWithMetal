//
//  bcm_pixellate_with_shape.metal
//  BCFilterLibrary
//
//  Created by Asif Newaz on 19/9/21.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;




fragment float4 bcm_pixellate_with_shape(VertexOut vertexIn [[stage_in]],
                                     texture2d<float, access::sample> inTexture [[texture(0)]],
                                     sampler inSampler [[sampler(0)]],
                                     texture2d<float, access::sample> blendTexture [[texture(1)]],
                                     sampler blendSampler [[sampler(1)]],
                                     constant float2 &scale [[buffer(0)]],
                                     constant float4 &area [[ buffer(1) ]]
                          ) {
    float2 uv = vertexIn.textureCoordinate;
    
    float4 textureColor = inTexture.sample(inSampler, uv);
    float4 blendTextureColor = blendTexture.sample(blendSampler, uv);;

    float inputTextureWidth = inTexture.get_width();
    float inputTextureHeight = inTexture.get_height();
    float2 inputTextureSize = float2(inputTextureWidth, inputTextureHeight);
    float2 textureCoordinate = uv * inputTextureSize;
    
    float imageScaleInsideRect =  1.0;
    float tileWidth = area.b * imageScaleInsideRect;
    float tileHeight = area.a * imageScaleInsideRect;
    float2 tileSize = float2(tileWidth, tileHeight);

    float2 curImageCoord =  uv * inputTextureSize;

    float2 position = curImageCoord;
    float x = area.r;
    float y = area.g;
    float w = area.r + area.b;
    float h = area.g + area.a;
    
    if((textureCoordinate.x >= x) && (textureCoordinate.x <= w) && (textureCoordinate.y >= y) && (textureCoordinate.y <= h)) {
        position = position - float2(x, y);
    } else {
        position = uv;
    }

    position = position;
    position = position/tileSize;

    blendTextureColor =  blendTexture.sample(blendSampler, position);
    blendTextureColor.a = 1.0;
    

    if(blendTextureColor.r == 0 && blendTextureColor.g == 0 && blendTextureColor.b == 0) {
        return textureColor;
    } else {
        if((textureCoordinate.x >= x) && (textureCoordinate.x <= w) && (textureCoordinate.y >= y) && (textureCoordinate.y <= h)) {
            float2 samplePos = textureCoordinate - fmod(textureCoordinate, scale) + scale * 0.5;
            blendTextureColor = inTexture.sample(inSampler, samplePos/inputTextureSize);
            return blendTextureColor;
        }
    }
    return textureColor;

}
