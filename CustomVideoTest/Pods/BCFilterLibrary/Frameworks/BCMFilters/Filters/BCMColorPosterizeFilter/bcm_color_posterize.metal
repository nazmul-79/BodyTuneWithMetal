//
//  bcm_color_posterize.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 26/1/21.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;


fragment float4 bcm_color_posterize(
                                    VertexOut vertexIn [[stage_in]],
                                    texture2d<float, access::sample> inTexture [[texture(0)]],
                                    sampler inSampler [[sampler(0)]],
                                    constant float &inputLevel [[ buffer(0) ]]) {
    float4 textureColor = inTexture.sample(inSampler, vertexIn.textureCoordinate);
    return floor((textureColor * inputLevel) + float4(0.5)) / inputLevel;
}
