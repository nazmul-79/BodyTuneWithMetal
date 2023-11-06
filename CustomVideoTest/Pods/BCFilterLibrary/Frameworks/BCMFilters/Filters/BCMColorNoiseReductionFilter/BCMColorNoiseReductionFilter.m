//
//  BCMColorNoiseReductionFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 26/2/23.
//

#import "BCMColorNoiseReductionFilter.h"

@implementation BCMColorNoiseReductionFilter

- (NSString *)filterName
{
    return @"Color Noise Reduction Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputSigma"
                                                 minValue:0
                                                 maxValue:2
                                             defaultValue:1]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputSigma = 1.0;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_color_noise_reduction";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"inputSigma" : @(self.inputSigma)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
