//
//  bcm_mean_noise.metal
//  BCFilterLibrary
//
//  Created by Tapos Datta on 15/2/20.
//

#include <metal_stdlib>
#include "MTIShaderLib.h"

using namespace metal;
using namespace metalpetal;

#define PHI 1.61803398874989484820459 // Φ = Golden Ratio

float bcm_mean_gold_noise(float2 xy, float seed)
{
    return fract(sin(distance(xy*PHI, xy)*seed)*xy.x) ;
}

float bcm_mean_noise_nrand(float2 co)
{
    float a = 12.9898;
    float b = 78.233;
    float c = 43758.5453;
    float dt= dot(co.xy ,float2(a,b));
    float sn= mod(dt,M_PI_F);
    return 2.0 * fract(sin(sn) * c) - 1.0;
}

float bcm_mean_noise_n8rand(float2 uv, float iTime){
    float t = 1.0 -  iTime ;
    float nrnd0 = bcm_mean_noise_nrand( uv + 0.07*t );
    float nrnd1 = bcm_mean_noise_nrand( uv + 0.11*t );
    float nrnd2 = bcm_mean_noise_nrand( uv + 0.13*t );
    float nrnd3 = bcm_mean_noise_nrand( uv + 0.17*t );
    
    float nrnd4 = bcm_mean_noise_nrand( uv + 0.19*t );
    float nrnd5 = bcm_mean_noise_nrand( uv + 0.23*t );
    float nrnd6 = bcm_mean_noise_nrand( uv + 0.29*t );
    float nrnd7 = bcm_mean_noise_nrand( uv + 0.31*t );
    
    return (nrnd0+nrnd1+nrnd2+nrnd3+nrnd4+nrnd5+nrnd6+nrnd7) / 8.0;
}

fragment float4 bcm_mean_noise(
                               VertexOut vertexIn [[stage_in]],
                               texture2d<float, access::sample> inTexture [[texture(0)]],
                               sampler inSampler [[sampler(0)]],
                               constant bool &blendMode [[ buffer(1) ]],
                               constant float &strength [[ buffer(2) ]],
                               constant float &opacity [[ buffer(3) ]]
                               )
{
    float2 uv = vertexIn.textureCoordinate;
    float4 pixel = inTexture.sample(inSampler, uv);
    float random = bcm_mean_noise_nrand(uv.yx);
    float3 mean = float3( bcm_mean_noise_n8rand(uv, random), bcm_mean_noise_n8rand(uv, 2.0 / random), bcm_mean_noise_n8rand(uv, 1./random));
    
    float3 randomZ =  ( mean - 0.5 ) * strength + 0.5 ;
    
    float4 pixelBlend = blendMode ? overlayBlend(pixel, float4(randomZ,  1.0)) : softLightBlend(pixel, float4(randomZ, 1.0)) ;
    
    return float4(mix(pixelBlend.rgb,pixel.rgb,opacity) , pixel.a);
    
    
    
}
