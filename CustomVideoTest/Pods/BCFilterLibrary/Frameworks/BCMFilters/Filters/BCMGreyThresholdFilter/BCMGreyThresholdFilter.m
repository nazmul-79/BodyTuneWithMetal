//
//  BCMGreyThresholdFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 4/8/20.
//

#import "BCMGreyThresholdFilter.h"

@implementation BCMGreyThresholdFilter

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputThreshold"]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputThreshold = 0.5;
}


- (instancetype)initWithThreshold:(float)threshold
{
    self = [super init];
    if (self) {
        self.inputThreshold = threshold;
    }
    return self;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return nil;
    }
    return [self.class.kernel
             applyToInputImages:@[ self.inputImage ]
                     parameters:@{
                         @"thresholdValue" : @(self.inputThreshold)
                     }
        outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
              outputPixelFormat:self.outputPixelFormat];
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_grey_threshold";
}

@end
