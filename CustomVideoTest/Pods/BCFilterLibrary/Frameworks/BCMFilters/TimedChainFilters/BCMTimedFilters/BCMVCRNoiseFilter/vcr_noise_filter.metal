//
//  noise_filter.metal
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/24/20.
//

#include <metal_stdlib>
#include "MTIShaderLib.h"

using namespace metal;
using namespace metalpetal;

float bcm_vcr_noise_rand(float2 co)
{
    return fract(sin(dot(co.xy,float2(12.9898,78.233))) * 43758.5453);
}

float bcm_vcr_noise_ramp(float y, float start, float end)
{
    float inside = step(start,y) - step(end,y);
    float fact = (y-start)/(end-start)*inside;
    return (1.-fact) * inside;
    
}

float bcm_vcr_noise_stripes(float2 uv, float iTime)
{
    float noi = bcm_vcr_noise_rand(uv*float2(0.5,1.0) + float2(1.0,3.0));
    return bcm_vcr_noise_ramp(mod(uv.y*4.0 + iTime/2.0+sin(iTime + sin(iTime*0.63)),1.0),0.5,0.6)*noi;
}

//VCR noise
fragment float4 bcm_vcr_noise(
                              VertexOut vertexIn [[stage_in]],
                              texture2d<float, access::sample> inTexture [[texture(0)]],
                              sampler inSampler [[sampler(0)]],
                              constant float &iTime [[ buffer(1) ]]
                              )
{
    float2 uv = vertexIn.textureCoordinate;
    float color = bcm_vcr_noise_rand(uv/2.0);
    float3 noise = float3(color);
    float vigAmt = 3.0+0.3*sin(iTime + 5.0*cos(iTime*5.0));
    float vignette = (1.0-vigAmt*(uv.y-0.5)*(uv.y-0.5))*(1.0-vigAmt*(uv.x-0.5)*(uv.x-0.5));
    
    float3 pixel = inTexture.sample(inSampler, uv).rgb;
    
    pixel += bcm_vcr_noise_stripes(uv, iTime);
    pixel += noise/2.0;
    pixel *= vignette;
    pixel *= (12.0+mod(uv.y*30.0+iTime,1.0))/13.0;
    
    return float4(pixel,1.0);
}
