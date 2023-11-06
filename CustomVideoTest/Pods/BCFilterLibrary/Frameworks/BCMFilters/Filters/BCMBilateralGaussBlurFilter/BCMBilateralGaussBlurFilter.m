//
//  BCMBilateralGaussBlurFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/29/20.
//

#import "BCMBilateralGaussBlurFilter.h"

@implementation BCMBilateralGaussBlurFilter

- (NSString *)filterName
{
    return @"Bilateral Gauss Blur";
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_bilateral_gauss_blur";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *distanceNormalizationFactorModel = [[BCMNumberParameter alloc] initWithParameterName:@"inputDistanceNormalizationFactor" minValue:0 maxValue:15 defaultValue:10];

    BCMNumberParameter *stepOffsetModel = [[BCMNumberParameter alloc] initWithParameterName:@"inputStepOffset" minValue:0 maxValue:20 defaultValue:5];

    return @[ distanceNormalizationFactorModel, stepOffsetModel ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputDistanceNormalizationFactor = 8;
    self.inputStepOffset = 4;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    MTIImage *outputImage = self.inputImage;


    outputImage = [self.class.kernel applyToInputImages:@[ outputImage ]
                                             parameters:@{
                                                 @"distanceNormalizationFactor" : @(self.inputDistanceNormalizationFactor),
                                                 @"stepOffsetX" : @((float)(self.inputStepOffset / outputImage.size.width)),
                                                 @"stepOffsetY" : @((float)0.0)
                                             }
                                outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(outputImage.size)
                                      outputPixelFormat:self.outputPixelFormat];

    outputImage = [self.class.kernel applyToInputImages:@[ outputImage ]
                                             parameters:@{
                                                 @"distanceNormalizationFactor" : @(self.inputDistanceNormalizationFactor),
                                                 @"stepOffsetX" : @((float)0.0),
                                                 @"stepOffsetY" : @((float)(self.inputStepOffset / outputImage.size.height))
                                             }
                                outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(outputImage.size)
                                      outputPixelFormat:self.outputPixelFormat];

    return outputImage;
}

@end
