//
//  BCMSmartDenoiseFilter.m
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 26/2/23.
//

#import "BCMSmartDenoiseFilter.h"

@implementation BCMSmartDenoiseFilter

- (NSString *)filterName
{
    return @"Smart DeNoise Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputSigma"
                                                 minValue:0
                                                 maxValue:10
                                             defaultValue:5],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputKSigma"
                                                 minValue:0
                                                 maxValue:5
                                             defaultValue:2],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputThreshold"
                                                 minValue:0
                                                 maxValue:0.5
                                             defaultValue:0.1]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputSigma = 5.0;
    self.inputKSigma = 2.0;
    self.inputThreshold = 0.1;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_smart_denoise";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"inputSigma" : @(self.inputSigma),
                                          @"inputKSigma" : @(self.inputKSigma),
                                          @"inputThreshold" : @(self.inputThreshold)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
