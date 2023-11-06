//
//  BCMSpectrumFilter.m
//  Camera
//
//  Created by Talat Mursalin on 20/7/20.
//  Copyright © 2020 Brain Craft. All rights reserved.
//

#import "BCMSpectrumFilter.h"

@implementation BCMSpectrumFilter {
    MTIMultilayerCompositingFilter *compositingFilter;
    MTIColorMatrixFilter *colorMatrixFilter;
    NSMutableArray<MTIImage *> *imageQueue;
    int currentFrameCount;
    CGPoint position;
    CGSize ratio;
}

- (NSString *)filterName
{
    return @"BCM Spectrum Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMArrayParameter *inputFirstLayerBias = [[BCMArrayParameter alloc]
        initWithParameterName:@"inputFirstLayerBias"
                     itemType:[[BCMNumberParameter alloc] initWithParameterName:@"item"
                                                                       minValue:0
                                                                       maxValue:1
                                                                   defaultValue:0]];
    inputFirstLayerBias.minimumNumberOfItem = 3;
    inputFirstLayerBias.maximumNumberOfItem = 3;

    BCMArrayParameter *inputSecondLayerBias = [[BCMArrayParameter alloc]
        initWithParameterName:@"inputSecondLayerBias"
                     itemType:[[BCMNumberParameter alloc] initWithParameterName:@"item"
                                                                       minValue:0
                                                                       maxValue:1
                                                                   defaultValue:0]];
    inputSecondLayerBias.minimumNumberOfItem = 3;
    inputSecondLayerBias.maximumNumberOfItem = 3;

    BCMArrayParameter *inputThirdLayerBias = [[BCMArrayParameter alloc]
        initWithParameterName:@"inputThirdLayerBias"
                     itemType:[[BCMNumberParameter alloc] initWithParameterName:@"item"
                                                                       minValue:0
                                                                       maxValue:1
                                                                   defaultValue:0]];
    inputThirdLayerBias.minimumNumberOfItem = 3;
    inputThirdLayerBias.maximumNumberOfItem = 3;

    BCMArrayParameter *inputFrameSequence = [[BCMArrayParameter alloc]
        initWithParameterName:@"inputFrameSequence"
                     itemType:[[BCMNumberParameter alloc] initWithParameterName:@"item"
                                                                       minValue:1
                                                                       maxValue:INT_MAX
                                                                   defaultValue:1]];
    inputFrameSequence.minimumNumberOfItem = 3;
    inputFrameSequence.maximumNumberOfItem = 3;

    BCMNumberParameter *inputFrameCount = [[BCMNumberParameter alloc] initWithParameterName:@"inputFrameCount"];

    BCMBooleanParameter *inputClearQueue = [[BCMBooleanParameter alloc] initWithParameterName:@"inputClearQueue"];

    return @[
        inputFirstLayerBias,
        inputSecondLayerBias,
        inputThirdLayerBias,
        inputFrameSequence,
        inputFrameCount,
        inputClearQueue,
    ];
}

- (instancetype)initWithFrameCount:(int)frameCount
                    firstLayerBias:(simd_float3)firstLayerBias
                   secondLayerBias:(simd_float3)secondLayerBias
                    thirdLayerBias:(simd_float3)thirdLayerBias
                     frameSequence:(simd_int3)inputFrameSequence
{
    self = [super init];
    if (self) {
        self.inputFrameCount = frameCount;
        self.inputFirstLayerBias = firstLayerBias;
        self.inputSecondLayerBias = secondLayerBias;
        self.inputThirdLayerBias = thirdLayerBias;
        self.inputFrameSequence = inputFrameSequence;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    [self initLocalFilters];
    [self initQueue];
    self.inputClearQueue = false;
    self.inputFrameCount = 8;
    self.inputFirstLayerBias = simd_make_float3(0, 1.0, 1.0);
    self.inputSecondLayerBias = simd_make_float3(1.0, 1.0, 0);
    self.inputThirdLayerBias = simd_make_float3(1.0, 0, 1.0);
    self.inputFrameSequence = simd_make_int3(0, 4, 7);
}

- (void)setValue:(id)value forKey:(NSString *)key
{
    if ([key isEqualToString:@"inputFirstLayerBias"]) {
        self.inputFirstLayerBias = ((NSArray *)value).float3Value;
    }
    if ([key isEqualToString:@"inputSecondLayerBias"]) {
        self.inputSecondLayerBias = ((NSArray *)value).float3Value;
    }
    if ([key isEqualToString:@"inputThirdLayerBias"]) {
        self.inputThirdLayerBias = ((NSArray *)value).float3Value;
        return;
    }
    if ([key isEqualToString:@"inputFrameSequence"]) {
        self.inputFrameSequence = ((NSArray *)value).int3Value;
        return;
    }
    [super setValue:value forKey:key];
}

- (id)valueForKey:(NSString *)key
{
    if ([key isEqualToString:@"inputFirstLayerBias"]) {
        return [NSArray arrayWithSIMDFloat3:self.inputFirstLayerBias];
    }
    if ([key isEqualToString:@"inputSecondLayerBias"]) {
        return [NSArray arrayWithSIMDFloat3:self.inputSecondLayerBias];
    }
    if ([key isEqualToString:@"inputThirdLayerBias"]) {
        return [NSArray arrayWithSIMDFloat3:self.inputThirdLayerBias];
    }
    if ([key isEqualToString:@"inputFrameSequence"]) {
        return [NSArray arrayWithSIMDInt3:self.inputFrameSequence];
    }
    return [super valueForKey:key];
}

- (void)initLocalFilters
{
    position = CGPointMake(.5, .5);
    ratio = CGSizeMake(1, 1);
    compositingFilter = [[MTIMultilayerCompositingFilter alloc] init];
    colorMatrixFilter = [[MTIColorMatrixFilter alloc] init];
}

- (void)initQueue
{
    currentFrameCount = 0;
    imageQueue = [[NSMutableArray alloc] init];
}

- (void)pushToQueue:(MTIImage *)image
{
    if (currentFrameCount < self.inputFrameCount) {
        currentFrameCount += 1;
        [imageQueue addObject:image];
        return;
    }

    for (int i = 0; i < self.inputFrameCount - 1; i++) {
        imageQueue[i] = imageQueue[i + 1];
    }
    imageQueue[self.inputFrameCount - 1] = image;
}

- (MTIImage *)applycolorMatrix:(MTIImage *)image withRGBBias:(simd_float3)rgbBias
{
    colorMatrixFilter.inputImage = image;
    MTIColorMatrix matrix = MTIColorMatrixIdentity;
    matrix.bias[0] += rgbBias.r;
    matrix.bias[1] += rgbBias.g;
    matrix.bias[2] += rgbBias.b;
    colorMatrixFilter.colorMatrix = matrix;
    return colorMatrixFilter.outputImage;
}

- (MTIImage *)generateOutputImage
{
    compositingFilter.inputBackgroundImage = [[MTIImage alloc] initWithColor:MTIColorClear
                                                                        sRGB:false
                                                                        size:self.inputImage.size];
    compositingFilter.layers = @[
        [[MTILayer alloc] initWithContent:[self applycolorMatrix:imageQueue[self.inputFrameSequence.x]
                                                     withRGBBias:self.inputFirstLayerBias]
                               layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                 position:position
                                     size:ratio
                                 rotation:0.0
                                  opacity:1
                                blendMode:MTIBlendModeDarken],
        [[MTILayer alloc] initWithContent:[self applycolorMatrix:imageQueue[self.inputFrameSequence.y]
                                                     withRGBBias:self.inputSecondLayerBias]
                               layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                 position:position
                                     size:ratio
                                 rotation:0.0
                                  opacity:1
                                blendMode:MTIBlendModeDarken],
        [[MTILayer alloc] initWithContent:[self applycolorMatrix:imageQueue[self.inputFrameSequence.z]
                                                     withRGBBias:self.inputThirdLayerBias]
                               layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                 position:position
                                     size:ratio
                                 rotation:0.0
                                  opacity:1
                                blendMode:MTIBlendModeDarken]
    ];
    return compositingFilter.outputImage;
}

- (MTIImage *)outputImage
{
    if (self.inputTime > 0.9 && self.inputClearQueue) {
        [self initQueue];
        return self.inputImage;
    }
    [self pushToQueue:self.inputImage];
    if (currentFrameCount < self.inputFrameCount) {
        return self.inputImage;
    }
    return [self generateOutputImage];
}

@end
