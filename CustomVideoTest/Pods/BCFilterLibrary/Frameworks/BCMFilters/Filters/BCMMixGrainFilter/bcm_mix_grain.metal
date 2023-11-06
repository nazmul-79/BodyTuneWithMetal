//
//  bcm_mix_grain.metal
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 17/5/23.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

//note: uniformly distributed, normalized rand, [0;1[
float nrand( float2 n )
{
    return fract(sin(dot(n.xy, float2(12.9898, 78.233)))* 43758.5453);
}
//note: remaps v to [0;1] in interval [a;b]
float remap( float a, float b, float v )
{
    return clamp( (v-a) / (b-a), 0.0, 1.0 );
}
//note: quantizes in l levels
float truncf( float a, float l )
{
    return floor(a*l)/l;
}

float n1rand( float2 n, float amount, float shouldInvert )
{
    float t = amount;//fract( amount );
    float nrnd0 = nrand( n + 0.07*t );
    float value = nrnd0;
    if(shouldInvert == 1.0)
        value = 1.0 - value;//(1.0 - nrnd0 + add) * multiply;
    return value;
}
float n2rand( float2 n, float amount )
{
    float t = amount;//fract( amount );
    float nrnd0 = nrand( n + 0.07*t );
    float nrnd1 = nrand( n + 0.11*t );
    return (nrnd0+nrnd1) / 2.0;
}
float n3rand( float2 n, float amount )
{
    float t = amount;//fract( amount );
    float nrnd0 = nrand( n + 0.07*t );
    float nrnd1 = nrand( n + 0.11*t );
    float nrnd2 = nrand( n + 0.13*t );
    return (nrnd0+nrnd1+nrnd2) / 3.0;
}
//float n4rand( float2 n )
//{
//    float t = fract( 10.0 );
//    float nrnd0 = nrand( n + 0.07*t );
//    float nrnd1 = nrand( n + 0.11*t );
//    float nrnd2 = nrand( n + 0.13*t );
//    float nrnd3 = nrand( n + 0.17*t );
//    return (nrnd0+nrnd1+nrnd2+nrnd3) / 4.0;
//}
float n4rand( float2 n, float2 res, float amount)
{
    float nrnd0 = nrand(n);

    float p = 1. / (1. + amount * 8. / n.y);
    nrnd0 -= .5;
    nrnd0 *= 2.;
    if(nrnd0<0.)
        nrnd0 = pow(1.+nrnd0, p)*.5;
    else
        nrnd0 = 1.-pow(nrnd0, p)*.5;
    return nrnd0;
}

float n5rand( float2 n, float2 res, float amount )
{
    #define PI acos(-1.0)
    
    //time counter
    float t = fract( 0.0 );
    
    //PRNG 2D - create two uniform noise values and save one DP2ADD
    float seed = dot(n.xy, float2(12.9898, 78.233)) + (t);
    float sine = sin(seed);
    float cosine = cos(seed);
    float uniform_noise1 = fract(sine * 43758.5453 + t); //I just salt with t because I can
    float uniform_noise2 = fract(cosine * 43758.5453 - t); // and it doesn't cost any extra ASM
    
    
    //Box-MÃ¼ller transform
    uniform_noise1 = (uniform_noise1 < 0.0001) ? 0.0001 : uniform_noise1; //fix log(0)
        
    float r = sqrt(-log(uniform_noise1));
    float theta = 2.0 * PI * uniform_noise2;
    
    float variance = (1.0 - sqrt(amount / res.y));//or just a constant. self_shadow used 0.23
    
    float gauss_noise1 = variance * r*cos(theta) + 0.5;
    float gauss_noise2 = variance * r*sin(theta) + 0.5; //we can get two gaussians out of it
    
    return gauss_noise1; //or gauss_noise2 or (gauss_noise1+gauss_noise2)*0.5
}

float n8rand( float2 n, float amount, float shouldInvert )
{
    float t = amount;//fract( amount );
    float nrnd0 = nrand( n + 0.07*t );
    float nrnd1 = nrand( n + 0.11*t );
    float nrnd2 = nrand( n + 0.13*t );
    float nrnd3 = nrand( n + 0.17*t );
    
    float nrnd4 = nrand( n + 0.19*t );
    float nrnd5 = nrand( n + 0.23*t );
    float nrnd6 = nrand( n + 0.29*t );
    float nrnd7 = nrand( n + 0.31*t );
    
    float value = (nrnd0+nrnd1+nrnd2+nrnd3 +nrnd4+nrnd5+nrnd6+nrnd7) / 8.0;
    if(shouldInvert == 1.0)
        value = 1.0 - value;
    return value;
}

float n4rand_inv( float2 n, float amount )
{
    float t = fract( amount );
    float nrnd0 = nrand( n + 0.07*t );
    float nrnd1 = nrand( n + 0.11*t );
    float nrnd2 = nrand( n + 0.13*t );
    float nrnd3 = nrand( n + 0.17*t );
    float nrnd4 = nrand( n + 0.19*t );
    float v1 = (nrnd0+nrnd1+nrnd2+nrnd3) / 4.0;
    float v2 = 0.5 * remap( 0.0, 0.5, v1 ) + 0.5;
    float v3 = 0.5 * remap( 0.5, 1.0, v1 );
    return (nrnd4<0.5) ? v2 : v3;
}

//alternative Gaussian,
//thanks to @self_shadow
//see http://www.dspguide.com/ch2/6.htm
//note: see also https://www.shadertoy.com/view/MlVSzw for version by @stubbe
float n4rand_ss( float2 n )
{
    float nrnd0 = nrand( n + 0.07*fract( 10.0 ) );
    float nrnd1 = nrand( n + 0.11*fract( 10.0 + 0.573953 ) );
    return 0.23*sqrt(-log(nrnd0+0.00001))*cos(2.0*3.141592*nrnd1)+0.5;
}

fragment float4 bcm_mix_grain(
                      VertexOut vertexIn [[stage_in]],
                      texture2d<float, access::sample> inTexture [[texture(0)]],
                      sampler inSampler [[sampler(0)]],
                      constant float &amount [[ buffer(0) ]],
                      constant float &grainType [[ buffer(1) ]],
                      constant float &shouldInvert [[ buffer(2) ]]
                      )

{
    float2 uv = vertexIn.textureCoordinate;
    float2 res = inTexture.sample(inSampler, uv).xy;
    float o;
    if ( grainType == 0 )
    {
        o = n1rand( uv, amount, shouldInvert );
    }
    else if ( grainType == 1 )
    {
        o = n2rand( uv, amount );
    }
    else if ( grainType == 2 )
    {
        o = n4rand( uv, res, amount);
    }
    else if ( grainType == 3 )
    {
        o = n5rand( uv, res, amount );
    }
    else
    {
        o = n8rand( uv, amount, shouldInvert );
    }
    
    return float4( float3(o), 1.0 );
}
