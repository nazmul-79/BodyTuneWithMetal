#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

float3 rgb2hsv(float3 c) {
    float4 K = float4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
    float4 p = mix(float4(c.bg, K.wz), float4(c.gb, K.xy), step(c.b, c.g));
    float4 q = mix(float4(p.xyw, c.r), float4(c.r, p.yzx), step(p.x, c.r));
    float d = q.x - min(q.w, q.y);
    float e = 1.0e-10;
    return float3(abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
}

float3 hsv2rgb(float3 c) {
    float4 K = float4(1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0);
    float3 p = abs(fract(c.xxx + K.xyz) * 6.0 - K.www);
    return c.z * mix(K.xxx, clamp(p - K.xxx, 0.0, 1.0), c.y);
}


float3 smoothTreatment(float3 hsv, float hueEdge0, float hueEdge1, float3 shiftEdge0, float3 shiftEdge1) {
    float smoothedHue = smoothstep(hueEdge0, hueEdge1, hsv.x);
    float hue = hsv.x + (shiftEdge0.x + ((shiftEdge1.x - shiftEdge0.x) * smoothedHue));
    float sat = hsv.y * (shiftEdge0.y + ((shiftEdge1.y - shiftEdge0.y) * smoothedHue));
    float lum = hsv.z * (shiftEdge0.z + ((shiftEdge1.z - shiftEdge0.z) * smoothedHue));
    return float3(hue, sat, lum);
}

fragment float4 bcm_mhsv(
                         VertexOut vertexIn [[stage_in]],
                         texture2d<float, access::sample> inTexture [[texture(0)]],
                         sampler inSampler [[sampler(0)]],
                         constant float &red [[ buffer(1) ]],
                         constant float &orange [[ buffer(2) ]],
                         constant float &yellow [[ buffer(3) ]],
                         constant float &green [[ buffer(4) ]],
                         constant float &aqua [[ buffer(5) ]],
                         constant float &blue [[ buffer(6) ]],
                         constant float &purple [[ buffer(7) ]],
                         constant float &magenta [[ buffer(8) ]],
                         
                         constant float3 &redShift [[ buffer(9) ]],
                         constant float3 &orangeShift [[ buffer(10) ]],
                         constant float3 &yellowShift [[ buffer(11) ]],
                         constant float3 &greenShift [[ buffer(12) ]],
                         constant float3 &aquaShift [[ buffer(13) ]],
                         constant float3 &blueShift [[ buffer(14) ]],
                         constant float3 &purpleShift [[ buffer(15) ]],
                         constant float3 &magentaShift [[ buffer(16) ]]
                         )
{
    float4 s = inTexture.sample(inSampler, vertexIn.textureCoordinate);
    float3 hsv = rgb2hsv(s.rgb);
    if (hsv.x < orange){
        hsv = smoothTreatment(hsv, 0.0, orange, redShift, orangeShift);
    } else if (hsv.x >= orange && hsv.x < yellow){
        hsv = smoothTreatment(hsv, orange, yellow, orangeShift, yellowShift);
    } else if (hsv.x >= yellow && hsv.x < green){
        hsv = smoothTreatment(hsv, yellow, green, yellowShift, greenShift);
    } else if (hsv.x >= green && hsv.x < aqua){
        hsv = smoothTreatment(hsv, green, aqua, greenShift, aquaShift);
    } else if (hsv.x >= aqua && hsv.x < blue){
        hsv = smoothTreatment(hsv, aqua, blue, aquaShift, blueShift);
    } else if (hsv.x >= blue && hsv.x < purple){
        hsv = smoothTreatment(hsv, blue, purple, blueShift, purpleShift);
    } else if (hsv.x >= purple && hsv.x < magenta){
        hsv = smoothTreatment(hsv, purple, magenta, purpleShift, magentaShift);
    } else {
        hsv = smoothTreatment(hsv, magenta, 1.0, magentaShift, redShift);
    }

    return float4(hsv2rgb(hsv), s.a);
    
}
