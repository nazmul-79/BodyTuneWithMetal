//
//  BCMAlphaMaskingFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 30/4/23.
//

#import "BCMAlphaMaskingFilter.h"

@implementation BCMAlphaMaskingFilter

- (NSString *)filterName
{
    return @"Alpha Masking Filter";
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_alpha_masking";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMMTIImageParameter alloc] initWithParameterName:@"inputMaskImage"]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
}

- (MTIImage *)outputImage
{
    if (!self.inputImage || !self.inputMaskImage) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage, self.inputMaskImage]
                                      parameters:@{}
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
