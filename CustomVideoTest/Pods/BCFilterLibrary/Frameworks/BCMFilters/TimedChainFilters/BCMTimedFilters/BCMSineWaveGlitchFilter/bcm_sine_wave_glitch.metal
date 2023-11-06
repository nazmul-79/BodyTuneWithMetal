//
//  bcm_sine_wave_glitch.metal
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 13/7/20.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_sine_wave_glitch(
                    VertexOut vertexIn [[stage_in]],
                    texture2d<float, access::sample> inTexture [[texture(0)]],
                    sampler inSampler [[sampler(0)]],
                    constant float &dY [[ buffer(0) ]],
                    constant float &horizontalSpread [[ buffer(1) ]],
                    constant float &verticalSpread [[ buffer(2) ]]
                    )
{
    float TIME = dY;
    
    float2 fragCoord = vertexIn.textureCoordinate;
    float2 uv = fragCoord.xy;
    float y = (uv.y + TIME) * verticalSpread;
    
    /* This is the heart of the effect, feel free to modify
       The sin functions here or add more to make it more complex
       and less regular */
    float spread_result = (sin(y) + sin(y * 10.0) * 0.2 + sin(y * 50.0) * 0.03);
    spread_result *= horizontalSpread;  // Limit by maximum spread
    spread_result *= sin(uv.y * 3.14);  // Disable on edges / make the spread a bell curve
    spread_result *= sin(TIME);         // And make the power change in time
    uv.x += spread_result;
    
    return inTexture.sample(inSampler, uv);
    
}


