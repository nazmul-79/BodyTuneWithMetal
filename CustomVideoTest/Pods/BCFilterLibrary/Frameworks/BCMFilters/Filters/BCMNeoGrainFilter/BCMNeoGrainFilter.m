//
//  BCMNeoGrainFilter.m
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 17/5/23.
//

#import "BCMNeoGrainFilter.h"

@implementation BCMNeoGrainFilter

- (NSString *)filterName
{
    return @"Neo Grain Filter";
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_neo_grain";
}

//BCMNeoGrainBlendModeAddition,
//BCMNeoGrainBlendModeScreen,
//BCMNeoGrainBlendModeOverlay,
//BCMNeoGrainBlendModeSoftLight,
//BCMNeoGrainBlendModeLightenOnly

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputElapsedTime" minValue:0 maxValue:1 defaultValue:0.5],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputIntensity" minValue:0 maxValue:1 defaultValue:0.5],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputGaussMean" minValue:0 maxValue:1 defaultValue:0.0],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputGaussVariance" minValue:0 maxValue:1 defaultValue:0.5],
        [[BCMEnumParameter alloc] initWithParameterName:@"inputBlendMode" withNumberEnumDict:@{
            @"addition": @(BCMNeoGrainBlendModeAddition),
            @"subtraction": @(BCMNeoGrainBlendModeSubtraction),
            @"screen": @(BCMNeoGrainBlendModeScreen),
            @"overlay": @(BCMNeoGrainBlendModeOverlay),
            @"softlight": @(BCMNeoGrainBlendModeSoftLight),
            @"softlightReverse": @(BCMNeoGrainBlendModeSoftLightReverse),
            @"multiply": @(BCMNeoGrainBlendModeMultiply),
            @"lightenonly": @(BCMNeoGrainBlendModeLightenOnly)
        }],
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputElapsedTime = 0.5;
    self.inputIntensity = 0.75;
    self.inputGaussMean = 0.0;
    self.inputGaussVariance = 0.5;
    self.inputBlendMode = BCMNeoGrainBlendModeLightenOnly;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage]
                                      parameters:@{
        @"elapsedTime":@(self.inputElapsedTime),
        @"intensity": @(self.inputIntensity),
        @"gaussMean": @(self.inputGaussMean),
        @"gaussVariance": @(self.inputGaussVariance),
        @"blendMode": @(self.inputBlendMode)
    }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
