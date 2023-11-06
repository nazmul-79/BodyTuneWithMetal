//
//  bcm_retro_pixellete.metal
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 22/2/23.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

////CIE L*a*b* (CIELAB, L* for lightness, a* from green to red, b* from blue to yellow)
////Source: https://gist.github.com/mattatz/44f081cac87e2f7c8980 (HLSL)
METAL_FUNC float3 rgb2xyz(float3 c){
    float3 tmp=float3(
                      (c.r>.04045)?pow((c.r+.055)/1.055,2.4):c.r/12.92,
                      (c.g>.04045)?pow((c.g+.055)/1.055,2.4):c.g/12.92,
                      (c.b>.04045)?pow((c.b+.055)/1.055,2.4):c.b/12.92
                      );
    float3x3 mat=float3x3(
                          .4124,.3576,.1805,
                          .2126,.7152,.0722,
                          .0193,.1192,.9505
                          );
    return 100.*(tmp*mat);
}

METAL_FUNC float3 xyz2lab(float3 c){
    float3 n=c/float3(95.047,100.,108.883);
    float3 v=float3(
                    (n.x>.008856)?pow(n.x,1./3.):(7.787*n.x)+(16./116.),
                    (n.y>.008856)?pow(n.y,1./3.):(7.787*n.y)+(16./116.),
                    (n.z>.008856)?pow(n.z,1./3.):(7.787*n.z)+(16./116.)
                    );
    return float3((116.*v.y)-16.,500.*(v.x-v.y),200.*(v.y-v.z));
}

METAL_FUNC float3 rgb2lab(float3 c){
    float3 lab=xyz2lab(rgb2xyz(c));
    return float3(lab.x/100.,.5+.5*(lab.y/127.),.5+.5*(lab.z/127.));
}

METAL_FUNC float3 lab2xyz(float3 c){
    float fy=(c.x+16.)/116.,
    fx=c.y/500.+fy,
    fz=fy-c.z/200.;
    return float3(
                  95.047*((fx>.206897)?fx*fx*fx:(fx-16./116.)/7.787),
                  100.   *((fy>.206897)?fy*fy*fy:(fy-16./116.)/7.787),
                  108.883*((fz>.206897)?fz*fz*fz:(fz-16./116.)/7.787)
                  );
}

METAL_FUNC float3 xyz2rgb(float3 c){
    float3x3 mat = float3x3(
                            3.2406,-1.5372,-.4986,
                            -.9689, 1.8758, .0415,
                            .0557, -.2040,1.0570
                            );
    float3 v=(c/100.0)*mat;
    return float3(
                  (v.r>.0031308)?((1.055*pow(v.r,(1./2.4)))-.055):12.92*v.r,
                  (v.g>.0031308)?((1.055*pow(v.g,(1./2.4)))-.055):12.92*v.g,
                  (v.b>.0031308)?((1.055*pow(v.b,(1./2.4)))-.055):12.92*v.b
                  );
}

METAL_FUNC float3 lab2rgb(float3 c){
    return xyz2rgb(lab2xyz(float3(100.*c.x,2.*127.*(c.y-.5),2.*127.*(c.z-.5))));
}


METAL_FUNC float3 findnearestcolor(float3 color)
{
    
    float3 col[4];
    col[0]=float3(24./255., 74./255., 2./255.);
    col[1]=float3(44./255.,85./255.,2./255.);
    col[2]=float3(82./255., 111./255., 2./255.);
    col[3]=float3(136./255., 151./255., 3./255.);
    
    float _min=10000.;
    float3 res=color;
    float3 ccol;
    for (int a=0;a<4;a++)
    {
        ccol=rgb2lab(col[a]);
        if (distance(color,ccol)<_min)
        {
            _min=distance(color,ccol);
            res=ccol;
        }
    }
    return res;
}


fragment float4 bcm_retro_pixelette(
                                    VertexOut vertexIn [[stage_in]],
                                    texture2d<float, access::sample> inputTexture [[texture(0)]],
                                    sampler inSampler [[sampler(0)]],
                                    constant float &inputPixelSize [[ buffer(1) ]],
                                    constant float &iputSubpixelSize [[ buffer(2) ]]
                                    )  {
                                        
                                        float gamma=0.9;
                                        int invert=0;
                                        const float2 pixelSize = float2(inputPixelSize);//float2(0.015);
                                        const float subpixel = iputSubpixelSize;
                                        const float pixeldistance= 1.0;
                                        
                                        float poffsetX=0.;
                                        float poffsetY=0.;
                                        
                                        float3 c;
                                        float2 uv = vertexIn.textureCoordinate;
                                        float4 src = inputTexture.sample(inSampler, uv);
                                        
                                        float3 sum;
                                        float2 m = float2(mod(uv.x, pixelSize.x),
                                                          mod(uv.y, pixelSize.y));
                                        c = inputTexture.sample(inSampler,
                                                                (uv-m+float2(poffsetX,poffsetY))
                                                                ).rgb;
                                        if (invert==1) {c.rgb=1.-c.rgb;}
                                        
                                        sum=lab2rgb(findnearestcolor(rgb2lab(pow(c,float3(1./gamma)))));
                                        float3 fragColor = sum;
                                        int2 rev = int2(inputTexture.get_width()*uv.x, inputTexture.get_height()*uv.y);
                                        //                                int flag = mod((float)rev.x, temp);
                                        //                                if (flag == 1)
                                        //                                {
                                        //                                    fragColor.rgb=float3(151./255., 161./255., 2./255.);
                                        //
                                        //                                }
                                        if (mod((float)rev.x,float(pixelSize.x/subpixel))<float(pixeldistance))
                                        {
                                            fragColor.rgb=float3(151./255., 161./255., 2./255.);
                                            
                                        }
                                        if (mod((float)rev.y,float(pixelSize.x/subpixel))<float(pixeldistance))
                                        {
                                            fragColor.rgb=float3(151./255., 161./255., 2./255.);
                                            
                                        }
                                        return float4(fragColor, src.a);
                                    }




