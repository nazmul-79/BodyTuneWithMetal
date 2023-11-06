//
//  BCMSpectrumFilter.h
//  Camera
//
//  Created by Talat Mursalin on 20/7/20.
//  Copyright © 2020 Brain Craft. All rights reserved.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMSpectrumFilter : BCMTimeFilter

@property (nonatomic) simd_float3 inputFirstLayerBias;
@property (nonatomic) simd_float3 inputSecondLayerBias;
@property (nonatomic) simd_float3 inputThirdLayerBias;
@property (nonatomic) simd_int3 inputFrameSequence;
@property (nonatomic) int inputFrameCount;
@property (nonatomic) bool inputClearQueue;

- (instancetype)initWithFrameCount:(int)frameCount
                    firstLayerBias:(simd_float3)firstLayerBias
                   secondLayerBias:(simd_float3)secondLayerBias
                    thirdLayerBias:(simd_float3)thirdLayerBias
                     frameSequence:(simd_int3)inputFrameSequence;

@end

NS_ASSUME_NONNULL_END
