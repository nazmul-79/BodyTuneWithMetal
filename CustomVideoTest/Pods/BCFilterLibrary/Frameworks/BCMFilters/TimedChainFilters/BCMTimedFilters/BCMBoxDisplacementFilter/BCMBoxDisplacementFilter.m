//
//  BCMBoxSplitFilter.m
//  Camera
//
//  Created by Rafik Farhad on 29/7/20.
//  Copyright © 2020 Brain Craft. All rights reserved.
//

#import "BCMBoxDisplacementFilter.h"

@implementation BCMBoxDisplacementFilter

- (NSString *)filterName
{
    return @"Box Displacement Filter";
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputBoxPerWidth = 5;
}

- (instancetype)initWithBoxPerWidth:(int)boxPerWidth
{
    self = [super init];
    if (self) {
        self.inputBoxPerWidth = boxPerWidth;
    }
    return self;
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];

    BCMNumberParameter *inputBoxPerWidth = [[BCMNumberParameter alloc] initWithParameterName:@"inputBoxPerWidth"];
    inputBoxPerWidth.maximumValue = 75;
    inputBoxPerWidth.minimumValue = 1;
    inputBoxPerWidth.defaultValue = 5;
    [parameters addObjectsFromArray:@[
        inputBoxPerWidth,
    ]];
    return parameters;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    float progress = self.inputTime;

    MTIImage *outputImage = [self.inputImage imageWithSamplerDescriptor:[MTISamplerDescriptor defaultSamplerDescriptorWithAddressMode:MTLSamplerAddressModeClampToEdge]];


    return [self.class.kernel applyToInputImages:@[ outputImage ]
                                      parameters:@{
                                          @"progress" : @(progress),
                                          @"box_per_width" : @(self.inputBoxPerWidth),
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}


+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_box_displacement";
}

@end
