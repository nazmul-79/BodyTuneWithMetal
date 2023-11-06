//
//  BCMGammaAdjustFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 26/1/21.
//

#import "BCMGammaAdjustFilter.h"

@implementation BCMGammaAdjustFilter

- (NSString *)filterName
{
    return @"Gamma Adjust Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputPower"
                                                 minValue:0
                                                 maxValue:1
                                             defaultValue:0.4]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputPower = 0.75;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_gamma_adjust";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"inputPower" : @(self.inputPower)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
