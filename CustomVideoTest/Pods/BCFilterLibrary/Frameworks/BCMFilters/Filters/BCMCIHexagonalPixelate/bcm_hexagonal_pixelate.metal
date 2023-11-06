//
//  bcm_hexagonal_pixelate.metal
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/20/21.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;


float2 hexagon(float2 uv){
    uv *= float2(0.577350278, 1.0); // hexagonal ratio
    float z = clamp(abs(fmod(uv.x+floor(uv.y), 2.0)-1.0)*3.141592653-1.047197551, 0.0, 1.0);
    uv.y = floor(uv.y + z);
    uv.x = (floor(uv.x*0.5 + fmod(uv.y, 2.0)*0.5) - fmod(uv.y, 2.0)*0.5 + 0.5)*3.464101665; // convert back from hexagonal ratio
    return uv;
}


fragment float4 bcm_hexagonal_pixelate(
                                       VertexOut vertexIn [[stage_in]],
                                       texture2d<float, access::sample> inTexture [[texture(0)]],
                                       sampler inSampler [[sampler(0)]],
                                       constant float &inputPower [[ buffer(1) ]])
{
    // Normalized pixel coordinates (from 0 to 1)
    float2 iResolution = float2(inTexture.get_width(), inTexture.get_height());
    float2 fragCoord = vertexIn.textureCoordinate * iResolution;
    float2 uv = fragCoord / iResolution.y; // square UV map
//    float2 c = iResolution.xy*0.5/iResolution.y; // normalised center
    float2 r = float2(iResolution.y/iResolution.x, 1.0); // skew the square UV map to fill image sources to the screen

    // Settings
    float count = 100.0; // This is measured to the 1.0 boundary, and it's actually half this because math reasons :shrug:
    float antialias = 0.075; // The distance between 0.0-1.0 where the edge will be blured, and it's actually twice this
    // Texture
    float2 cord = hexagon(uv*count)/count*r;
    float4 tex = inTexture.sample(inSampler, cord);
    return tex;
}
