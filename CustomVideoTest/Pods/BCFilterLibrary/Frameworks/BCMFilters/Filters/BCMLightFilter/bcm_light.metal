//
//  bcm_image_sharpen.metal
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 3/12/20.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_light(
                      VertexOut vertexIn [[stage_in]],
                      texture2d<float, access::sample> inTexture [[texture(0)]],
                      sampler inSampler [[sampler(0)]],
                      constant float &light [[ buffer(0) ]]
                      )
{
    float2 xy = vertexIn.textureCoordinate;
    float4 color = inTexture.sample(inSampler, xy);
    float3 currentColor = rgb2hsl(color.rgb);
    currentColor.b *= light;
    return float4(hsl2rgb(currentColor), color.a);
   
}
