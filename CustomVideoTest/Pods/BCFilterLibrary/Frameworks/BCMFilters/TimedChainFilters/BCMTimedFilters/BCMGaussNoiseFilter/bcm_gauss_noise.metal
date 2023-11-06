//
//  bcm_gauss_noise.metal
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 2/15/20.
//

#include <metal_stdlib>
#include "MTIShaderLib.h"

using namespace metal;
using namespace metalpetal;

float bcm_gauss_noise_random(float2 co)
{
     float a = 12.9898;
     float b = 78.233;
     float c = 43758.5453;
     float dt= dot(co.xy ,float2(a,b));
     float sn= mod(dt,M_PI_F);
    return fract(sin(sn) * c);
}

float4 bcm_gauss_noise_rand(float2 co, float3 offsets, float stddev, float mean)
{

    float U, V, R, Z;
    // Add in the CPU-supplied random offsets to generate the 3 random values that
    // we'll use.
    U = bcm_gauss_noise_random(co + float2(offsets.x, offsets.x * 0.20));
    V = bcm_gauss_noise_random(co + float2(offsets.y, offsets.y * 0.65));
    R = bcm_gauss_noise_random(co + float2(offsets.z, offsets.z * 0.35));
    
    // Switch between the two random outputs.
    Z = (R < 0.5) ? sqrt(-2.0 * log(U)) * sin(2.0 * M_PI_F * V) :
                    sqrt(-2.0 * log(U)) * cos(2.0 * M_PI_F * V) ;
    
    float4 outColor = float4(0.0);
    
    outColor.r = Z * stddev * 0.56 + mean ;
    outColor.g = Z * stddev * 0.99 + mean ;
    outColor.b = Z * stddev * 0.56 + mean ;

    // Return it as a float4, to be added to the input ("true") color.
    return outColor;
}

fragment float4 bcm_gauss_noise(
                      VertexOut vertexIn [[stage_in]],
                      texture2d<float, access::sample> inTexture [[texture(0)]],
                      sampler inSampler [[sampler(0)]],
                      constant float &iTime [[ buffer(1) ]],
                      constant float &mean [[ buffer(2) ]],
                      constant float &stdDev [[ buffer(3) ]]
                      )
{
    float2 uv = vertexIn.textureCoordinate;
    float4 pixel = inTexture.sample(inSampler, uv);
    float3 temRand = float3(iTime * 0.75, iTime * 0.45, iTime * 0.25);
    float4 noise = bcm_gauss_noise_rand(uv, temRand,stdDev,mean);
    
    return  clamp( pixel + noise , 0.0, 1.0) - 0.2;
        
}
