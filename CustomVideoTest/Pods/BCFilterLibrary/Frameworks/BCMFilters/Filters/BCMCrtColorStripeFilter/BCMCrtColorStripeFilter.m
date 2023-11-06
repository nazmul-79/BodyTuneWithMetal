//
//  BCMCrtColorStripeFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 13/7/20.
//

#import "BCMCrtColorStripeFilter.h"

@implementation BCMCrtColorStripeFilter

- (NSString *)filterName
{
    return @"CRT Color Stripe Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputBlockWidth = [[BCMNumberParameter alloc] initWithParameterName:@"inputBlockWidth"];
    inputBlockWidth.minimumValue = 0.0;
    inputBlockWidth.maximumValue = 0.5;
    inputBlockWidth.defaultValue = 0.001;
    return @[
        inputBlockWidth,
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputBlockWidth = 0.1;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_crt_color_stripe";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"blockWidth" : @(self.inputBlockWidth),
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
