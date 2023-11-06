//
//  bcm_crt_wrap.metal
//  AwesomeFilters
//
//  Created by Rafik Farhad on 21/6/20.
//  Copyright © 2020 BrainCraftApps. All rights reserved.
//

#include "MTIShaderLib.h"
#include <metal_stdlib>

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_crt_wrap(VertexOut vertexIn [[stage_in]],
                             texture2d<float, access::sample> inTexture
                             [[texture(0)]],
                             sampler inSampler [[sampler(0)]],
                             constant float2 &displacement [[buffer(1)]])
{

    float2 currentCoord = vertexIn.textureCoordinate;
    currentCoord -= 0.5;
    currentCoord *= 2.0;

    currentCoord.x *= 1.0 + pow(abs(currentCoord.y) / displacement.x, 2.0);
    currentCoord.y *= 1.0 + pow(abs(currentCoord.x) / displacement.y, 2.0);

    currentCoord /= 2.0;
    currentCoord += 0.5;

    return inTexture.sample(inSampler, currentCoord);
}
