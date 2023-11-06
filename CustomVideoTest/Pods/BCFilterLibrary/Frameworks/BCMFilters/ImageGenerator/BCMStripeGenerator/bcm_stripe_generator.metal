//
//  bcm_bilateral_gaussblur.metal
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/29/20.
//

#include "../../BCMShaderLib.hh"
#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;
using namespace bcmetal;

fragment float4 bcm_stripes_generator(
                                 VertexOut vertexIn [[stage_in]],
                                 constant float2 &offset [[ buffer(0) ]],
                                 constant float4 &color0 [[ buffer(1) ]],
                                 constant float4 &color1 [[ buffer(2) ]],
                                 constant float &width [[ buffer(3) ]],
                                 constant float &angle [[ buffer(4) ]],
                                 constant float &imageWidth [[ buffer(5) ]],
                                 constant float &imageHeight [[ buffer(6) ]]
                                 )
{
    float2 textureSize = float2(imageWidth, imageHeight);
    float2 textureCoordinate = vertexIn.textureCoordinate * textureSize;
    float2x2 m = bcm_rotm(angle);
    float2 rotatedTextureCoordinate = m * (textureCoordinate - offset);
    int bend = floor(rotatedTextureCoordinate.x / width);
    float4 color = ((bend % 2) == 0)? color0 : color1;
    return color;
}
