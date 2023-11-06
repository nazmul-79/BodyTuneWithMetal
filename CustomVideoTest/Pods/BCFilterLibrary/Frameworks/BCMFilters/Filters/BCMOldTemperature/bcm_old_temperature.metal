//
//  bcm_old_temperature.metal
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 7/12/22.
//

#include <metal_stdlib>
using namespace metal;


//bcm_old_temperature


#include "../../BCMShaderLib.hh"
#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;
using namespace bcmetal;

fragment float4 bcm_old_temperature(
                      VertexOut vertexIn [[stage_in]],
                      texture2d<float, access::sample> inTexture [[texture(0)]],
                      sampler inSampler [[sampler(0)]],
                      constant float &temperature [[ buffer(0) ]]
                      )
{
    float3 WARM_FILTER = float3(0.93, 0.54, 0.0);
    float2 xy = vertexIn.textureCoordinate;
    
    float4 current_color = inTexture.sample(inSampler, xy);
    float3 rgb = current_color.rgb;
    float3 yiq = rgb2yiq(rgb);
    
    yiq.b = clamp(yiq.b, -0.5226, 0.5226);
    
    rgb = yiq2rgb(yiq);
    
    float3 processed = float3(
                              (rgb.r <0.5? (2.0* rgb.r * WARM_FILTER.r) : (1.0-2.0* (1.0- rgb.r) * (1.0- WARM_FILTER.r))),
                              (rgb.g <0.5? (2.0* rgb.g * WARM_FILTER.g) : (1.0-2.0* (1.0- rgb.g) * (1.0- WARM_FILTER.g))),
                              (rgb.b <0.5? (2.0* rgb.b * WARM_FILTER.b) : (1.0-2.0* (1.0- rgb.b) * (1.0- WARM_FILTER.b)))
                              );
    
    return float4(mix(rgb, processed, temperature), current_color.a);
   
}
