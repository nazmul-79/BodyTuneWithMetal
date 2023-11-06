//
//  bcm_level.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 13/7/20.
//

#include "../../BCMShaderLib.hh"
#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;
using namespace bcmetal;

fragment float4 bcm_level(
                            VertexOut vertexIn [[stage_in]],
                            texture2d<float, access::sample> inTexture [[texture(0)]],
                            sampler inSampler [[sampler(0)]],
                            constant float &minInputLevel [[ buffer(1) ]],
                            constant float &maxInputLevel [[ buffer(2) ]],
                            constant float &gammaValue [[ buffer(3) ]]
                            )
{
    float2 uv = vertexIn.textureCoordinate;
    float4 pixel = inTexture.sample(inSampler, uv);
    
    float3 leveledColor  = LevelsControlInputRange(pixel.rgb, minInputLevel , maxInputLevel );
    
    pixel.rgb =  GammaCorrection( leveledColor, gammaValue);
    
    return pixel;
}


