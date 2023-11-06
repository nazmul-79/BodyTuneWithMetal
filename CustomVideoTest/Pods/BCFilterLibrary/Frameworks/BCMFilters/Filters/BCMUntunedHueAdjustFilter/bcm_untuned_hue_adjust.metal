//
//  bcm_untuned_hue_adjust.metal
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 13/2/23.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_untuned_hue_adjust(
                                       VertexOut vertexIn [[stage_in]],
                                       texture2d<float, access::sample> inTexture [[texture(0)]],
                                       sampler inSampler [[sampler(0)]],
                                       constant float &hueAdjust [[ buffer(1) ]]) {
                                           float2 coord = vertexIn.textureCoordinate;
                                           float4 inColor = inTexture.sample(inSampler, coord);
                                           
                                           // Convert to HSL color space
                                           float hue, saturation, lightness;
                                           float3 hslColor = rgb2hsl(inColor.rgb);
                                           hue = hslColor.x;
                                           saturation = hslColor.y;
                                           lightness = hslColor.z;
                                           
                                           // Adjust the hue
                                           hue += hueAdjust;
                                           hue = fmod(hue, 1.0);
                                           
                                           // Convert back to RGB color space
                                           float3 rgbColor = hsl2rgb(float3(hue, saturation, lightness));
                                           
                                           // Write the output color
                                           return float4(rgbColor,  inColor.a);
                                       }


