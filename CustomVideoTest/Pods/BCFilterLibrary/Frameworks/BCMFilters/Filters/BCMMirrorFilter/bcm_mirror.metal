//
//  bcm_mirror.metal
//  Camera
//
//  Created by Talat Mursalin on 20/7/20.
//  Copyright © 2020 Brain Craft. All rights reserved.
//

#include <metal_stdlib>
#include "MTIShaderLib.h"

using namespace metal;
using namespace metalpetal;

fragment float4 bcm_mirror(VertexOut vertexIn [[ stage_in ]],
                                  texture2d<float, access::sample> inTexture1 [[texture(0)]],
                                  sampler inSampler [[sampler(0)]],
                                  constant bool &mirrorX [[buffer(0)]],
                                  constant bool &mirrorY [[buffer(1)]]
                           )
{
    float2 mirrorCoordinate = vertexIn.textureCoordinate;
    if(mirrorX) {
        mirrorCoordinate.x = 1 - mirrorCoordinate.x;
    }
    if(mirrorY) {
        mirrorCoordinate.y = 1 - mirrorCoordinate.y;
    }
    return inTexture1.sample(inSampler, mirrorCoordinate);
}
