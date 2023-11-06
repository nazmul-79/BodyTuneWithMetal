//
//  bcm_recall.metal
//  BCFilterLibrary
//
//  Created by Dey Device 6 on 1/3/22.
//

#include <metal_stdlib>
#include "MTIShaderLib.h"

using namespace metal;
using namespace metalpetal;

namespace bcmetal {
    METAL_FUNC float2 cover(float2 uv, float ratio, float r) {
        return 0.5 + (uv - 0.5) * float2(min(ratio/r, 1.0), min(r/ratio, 1.0));
    }
    METAL_FUNC float4 getFromColor(float2 uv, texture2d<float, access::sample> texture, float ratio, float _fromR) {
        constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
        float2 _uv = cover(uv, ratio, _fromR);
        return texture.sample(s, _uv);
    }
    
    METAL_FUNC float4 getToColor(float2 uv, texture2d<float, access::sample> texture, float ratio, float _toR) {
        constexpr sampler s(coord::normalized, address::clamp_to_edge, filter::linear);
        float2 _uv = cover(uv, ratio, _toR);
        return texture.sample(s, _uv);
    }
}

using namespace bcmetal;

fragment float4 bcm_recall(VertexOut vertexIn [[ stage_in ]],
                               texture2d<float, access::sample> fromTexture [[ texture(0) ]],
                               texture2d<float, access::sample> toTexture [[ texture(1) ]],
                               constant float & speed [[ buffer(0) ]],
                               constant float & amplitude [[ buffer(1) ]],
                               constant float & ratio [[ buffer(2) ]],
                               constant float & progress [[ buffer(3) ]],
                               sampler textureSampler [[ sampler(0) ]])
{
    float2 uv = vertexIn.textureCoordinate;
    float _fromR = float(fromTexture.get_width())/float(fromTexture.get_height());
    float _toR = float(toTexture.get_width())/float(toTexture.get_height());
    
    float2 dir = uv - float2(.5);
    float dist = length(dir);
    float2 offset = dir * (sin(progress * dist * amplitude - progress * speed) + .5) / 10.;
    return mix(getFromColor(uv + offset, fromTexture, ratio, _fromR),
               getToColor(uv, toTexture, ratio, _toR),
               smoothstep(0.2, 1.0, progress)
               );
}


