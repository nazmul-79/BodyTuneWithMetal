//
//  bcm_color_balance.metal
//  BCFilterLibrary
//
//  Created by Tapos Datta on 18/2/20.

/* Color space conversion functions by:
 ** http://mouaif.wordpress.com/2009/01/05/photoshop-math-with-glsl-shaders/
 ** https://gist.github.com/liovch/3168961#file-gistfile1-m-L4
 ** Photoshop & misc math
 ** Blending modes, RGB/HSL/Contrast/Desaturate, levels control
 **
 ** Romain Dura | Romz
 ** Blog: http://blog.mouaif.org
 ** Post: http://blog.mouaif.org/?p=94
 */


//

#include <metal_stdlib>
#include "MTIShaderLib.h"

using namespace metal;
using namespace metalpetal;

float rgb_to_l(float3 color)
{
    float fmin = min(min(color.r, color.g), color.b);    //Min. value of RGB
    float fmax = max(max(color.r, color.g), color.b);    //Max. value of RGB
    
    return (fmax + fmin) / 2.0; // Luminance
}

float3 gimp_rgb_To_hsl(float3 color)
{
    float3 hsl; // init to 0 to avoid warnings ? (and reverse if + remove first part)
    
    float fmin = min(min(color.r, color.g), color.b);    //Min. value of RGB
    float fmax = max(max(color.r, color.g), color.b);    //Max. value of RGB
    float delta = fmax - fmin;             //Delta RGB value
    
    hsl.z = (fmax + fmin) / 2.0; // Luminance
    
    if (delta == 0.0)        //This is a gray, no chroma...
    {
        hsl.x = 0.0;    // Hue
        hsl.y = 0.0;    // Saturation
    }
    else                                    //Chromatic data...
    {
        if (hsl.z < 0.5)
            hsl.y = delta / (fmax + fmin); // Saturation
        else
            hsl.y = delta / (2.0 - fmax - fmin); // Saturation
        
        float deltaR = (((fmax - color.r) / 6.0) + (delta / 2.0)) / delta;
        float deltaG = (((fmax - color.g) / 6.0) + (delta / 2.0)) / delta;
        float deltaB = (((fmax - color.b) / 6.0) + (delta / 2.0)) / delta;
        
        if (color.r == fmax )
            hsl.x = deltaB - deltaG; // Hue
        else if (color.g == fmax)
            hsl.x = (1.0 / 3.0) + deltaR - deltaB; // Hue
        else if (color.b == fmax)
            hsl.x = (2.0 / 3.0) + deltaG - deltaR; // Hue
        
        if (hsl.x < 0.0)
            hsl.x += 1.0; // Hue
        else if (hsl.x > 1.0)
            hsl.x -= 1.0; // Hue
    }
    
    return hsl;
}


float gimp_hue_to_rgb(float f1,float f2,float hue)
{
    if (hue < 0.0)
        hue += 1.0;
    else if (hue > 1.0)
        hue -= 1.0;
    float res;
    if ((6.0 * hue) < 1.0)
        res = f1 + (f2 - f1) * 6.0 * hue;
    else if ((2.0 * hue) < 1.0)
        res = f2;
    else if ((3.0 * hue) < 2.0)
        res = f1 + (f2 - f1) * ((2.0 / 3.0) - hue) * 6.0;
    else
        res = f1;
    return res;
}

float3 gimp_hsl_to_rgb(float3 hsl)
{
    float3 rgb;
    
    if (hsl.y == 0.0)
        rgb = float3(hsl.z); // Luminance
    else
    {
        float f2;
        
        if (hsl.z < 0.5)
            f2 = hsl.z * (1.0 + hsl.y);
        else
            f2 = (hsl.z + hsl.y) - (hsl.y * hsl.z);
        
        float f1 = 2.0 * hsl.z - f2;
        
        rgb.r = gimp_hue_to_rgb(f1, f2, hsl.x + (1.0/3.0));
        rgb.g = gimp_hue_to_rgb(f1, f2, hsl.x);
        rgb.b= gimp_hue_to_rgb(f1, f2, hsl.x - (1.0/3.0));
    }
    
    return rgb;
}



fragment float4 bcm_color_balance(
                                  VertexOut vertexIn [[stage_in]],
                                  texture2d<float, access::sample> inTexture [[texture(0)]],
                                  sampler inSampler [[sampler(0)]],
                                  constant float4 &shadowsShift [[ buffer(1) ]],
                                  constant float4 &midtonesShift [[ buffer(2) ]],
                                  constant float4 &highlightsShift [[ buffer(3) ]],
                                  constant bool &preserveLuminosity [[ buffer(4) ]]
                                  )
{
    float2 uv = vertexIn.textureCoordinate;
    float4 pixel = inTexture.sample(inSampler, uv);
    
    float3 lightness = float3(rgb_to_l(pixel.rgb));
    const float a = 0.25;
    const float b = 0.333;
    const float scale = 0.7;
    
    float3 shadows = shadowsShift.rgb * (clamp((lightness - b) / -a + 0.5, 0.0, 1.0) * scale);
    
    float3 midtones = midtonesShift.rgb * (clamp((lightness - b) /  a + 0.5, 0.0, 1.0) * clamp ((lightness + b - 1.0) / -a + 0.5, 0.0, 1.0) * scale);
    
    float3 highlights = highlightsShift.rgb * (clamp((lightness + b - 1.0) / a + 0.5, 0.0, 1.0) * scale);
    
    float3 newColor = pixel.rgb + shadows + midtones + highlights;
    
    newColor = clamp(newColor, 0.0, 1.0);
    
    if (preserveLuminosity != 0) {
        float3 newHSL = gimp_rgb_To_hsl(newColor);
        float oldLum = rgb_to_l(pixel.rgb);
        pixel.rgb = gimp_hsl_to_rgb(float3(newHSL.x, newHSL.y, oldLum));
        return pixel;
    } else {
        return  float4(newColor.rgb, pixel.a);
    }
    
    
}
