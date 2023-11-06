//
//  BCMSirBirdDenoiseFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 2/4/23.
//

#import "BCMSirBirdDenoiseFilter.h"

@implementation BCMSirBirdDenoiseFilter

//#define SAMPLES 80
//#define DISTRIBUTION_BIAS 0.6
//#define PIXEL_MULTIPLIER  1.5
//#define INVERSE_HUE_TOLERANCE 20.0

- (NSString *)filterName
{
    return @"Sir Bird DeNoise Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputSampleRate"
                                                 minValue:1
                                                 maxValue:200
                                             defaultValue:80],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputDistributionBias"
                                                 minValue:0
                                                 maxValue:1
                                             defaultValue:0.6],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputPixelMultiplier"
                                                 minValue:1
                                                 maxValue:3
                                             defaultValue:1.5],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputInverseHueTolerance"
                                                 minValue:2
                                                 maxValue:30
                                             defaultValue:20]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputSampleRate = 80.0;
    self.inputDistributionBias = 0.6;
    self.inputPixelMultiplier = 1.5;
    self.inputInverseHueTolerance = 20.0;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_sir_bird_denoise";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"inputSampleRate" : @(self.inputSampleRate),
                                          @"inputDistributionBias" : @(self.inputDistributionBias),
                                          @"inputPixelMultiplier" : @(self.inputPixelMultiplier),
                                          @"inputInverseHueTolerance" : @(self.inputInverseHueTolerance)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
