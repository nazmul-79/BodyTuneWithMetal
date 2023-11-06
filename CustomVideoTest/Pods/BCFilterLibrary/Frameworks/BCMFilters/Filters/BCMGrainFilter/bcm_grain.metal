//
//  bcm_temperature.metal
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 20/12/20.
//

#include "../../BCMShaderLib.hh"
#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;
using namespace bcmetal;


float rand(float2 xy){
    return fract(sin(dot(xy ,float2(12.9898,78.233))) * 43758.5453);
}

fragment float4 bcm_grain(
                      VertexOut vertexIn [[stage_in]],
                      texture2d<float, access::sample> inTexture [[texture(0)]],
                      sampler inSampler [[sampler(0)]],
                      constant float &size [[ buffer(0) ]],
                      constant float &roughness [[ buffer(1) ]]
                      )
{
    float2 xy = vertexIn.textureCoordinate;
    
    xy -= fmod(xy, float2(size));
    
    int factor = (int)(rand(xy+rand(xy)) * 100) % 2;
    
    float noiseColor = 0.5 * (1 - roughness);
    
    float color = !factor ? 1 - noiseColor : noiseColor;
    
    return float4(float3(color), 1.0);
   
}
