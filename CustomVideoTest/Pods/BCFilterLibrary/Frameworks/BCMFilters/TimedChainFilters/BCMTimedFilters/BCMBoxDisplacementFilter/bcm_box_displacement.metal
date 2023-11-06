//
//  bcm_box_split.metal
//  Camera
//
//  Created by Rafik Farhad on 29/7/20.
//  Copyright © 2020 Brain Craft. All rights reserved.
//

#include <metal_stdlib>
#include "MTIShaderLib.h"

using namespace metal;
using namespace metalpetal;

namespace bcmetal {
    #define DISPLACEMENT 0.05
    
    METAL_FUNC float2 get_normalized_square_size(texture2d<float, access::sample> texture, float box_per_width) {
        return float2(1.0/box_per_width, texture.get_width() / box_per_width / texture.get_height());
    }
    METAL_FUNC int get_box_serial(float2 uv, float2 square_size, float box_per_width) {
        float2 box_coordinate = floor(uv / square_size);
        return (int) box_coordinate.x * box_per_width + box_coordinate.y;
    }
    METAL_FUNC int get_displacement_direction(int box_serial, int box_per_width) {
        return (box_serial + box_per_width) % 4;
    }
    METAL_FUNC float2 get_displaced_coord(float2 xy, float2 displacement, float progress) {
        return xy + displacement * sin(progress * M_PI_F);
    }
}
using namespace bcmetal;

fragment float4 bcm_box_displacement( VertexOut vertexIn [[ stage_in ]],
                               texture2d<float, access::sample> texture [[ texture(0) ]],
                               constant float &progress [[ buffer(0) ]],
                               constant int &box_per_width [[ buffer(1) ]],
                               sampler textureSampler [[ sampler(0) ]])
{
    float2 xy = vertexIn.textureCoordinate;
    float2 square_size = get_normalized_square_size(texture, (float)box_per_width);
    int displacement_direction = get_displacement_direction(get_box_serial(xy, square_size, (float)box_per_width), box_per_width);
    float2 newXY;
    switch(displacement_direction) {
        case 0:
            newXY = get_displaced_coord(xy, float2(DISPLACEMENT, DISPLACEMENT), progress);
            break;
        case 1:
            newXY = get_displaced_coord(xy, float2(-DISPLACEMENT, DISPLACEMENT), progress);
            break;
        case 2:
            newXY = get_displaced_coord(xy, float2(-DISPLACEMENT, -DISPLACEMENT), progress);
            break;
        case 3:
            newXY = get_displaced_coord(xy, float2(DISPLACEMENT, -DISPLACEMENT), progress);
            break;
        default:
            newXY = xy;
    }
    return texture.sample(textureSampler, newXY);
}
