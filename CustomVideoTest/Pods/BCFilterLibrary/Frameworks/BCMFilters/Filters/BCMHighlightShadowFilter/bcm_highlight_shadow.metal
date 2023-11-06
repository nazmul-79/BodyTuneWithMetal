//
//  bcm_grey_threshold.metal
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 4/8/20.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_highlight_shadow(
                                     VertexOut vertexIn [[stage_in]],
                                     texture2d<float, access::sample> inTexture [[texture(0)]],
                                     sampler inSampler [[sampler(0)]],
                                     constant float &highlight [[ buffer(0) ]],
                                     constant float &shadow [[ buffer(1) ]]
                                     )
{
    float4 source = inTexture.sample(inSampler, vertexIn.textureCoordinate);
    
    float lumR = 0.299;
    float lumG = 0.587;
    float lumB = 0.114;

    // we have to find luminance of the pixel
    // here 0.0 <= source.r/source.g/source.b <= 1.0
    // and 0.0 <= luminance <= 1.0

    float luminance = sqrt( lumR*pow(source.r,2.0) + lumG*pow(source.g,2.0) + lumB*pow(source.b,2.0));

    // here highlights and and shadows are our desired filter amounts
    // highlights/shadows should be >= -1.0 and <= +1.0
    // highlights = shadows = 0.0 by default
    // you can change 0.05 and 8.0 according to your needs but okay for me

    float h = highlight * 0.05 * ( pow(8.0, luminance) - 1.0 );
    float s = shadow * 0.05 * ( pow(8.0, 1.0 - luminance) - 1.0 );

    return float4(source.r + h + s, source.g + h + s, source.b + h + s, source.a);
}
