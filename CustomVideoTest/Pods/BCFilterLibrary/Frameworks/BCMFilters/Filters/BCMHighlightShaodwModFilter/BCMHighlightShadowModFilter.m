//
//  BCMHighlightShadowModFilter.m
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 2/3/23.
//

#import "BCMHighlightShadowModFilter.h"

@implementation BCMHighlightShadowModFilter

- (NSString *)filterName
{
    return @"Highlight Shadow Mod";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputRadius = [[BCMNumberParameter alloc] initWithParameterName:@"inputRadius"];
    inputRadius.minimumValue = 0;
    inputRadius.maximumValue = 500;
    inputRadius.defaultValue = 30;

    BCMNumberParameter *inputHighlight = [[BCMNumberParameter alloc] initWithParameterName:@"inputHighlight"];
    inputHighlight.minimumValue = -1.5;
    inputHighlight.maximumValue = 1.5;
    inputHighlight.defaultValue = 0;

    BCMNumberParameter *inputShadow = [[BCMNumberParameter alloc] initWithParameterName:@"inputShadow"];
    inputShadow.minimumValue = -1.5;
    inputShadow.maximumValue = 1.5;
    inputShadow.defaultValue = 0;

    return @[
        inputHighlight,
        inputShadow,
        inputRadius,
    ];
}
- (void)setDefaults
{
    [super setDefaults];
    self.inputHighlight = 0;
    self.inputShadow = 0;
    self.inputRadius = 30;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_highlight_shadow_mod";
}

- (MTIImage *)outputImage
{
    if (self.inputImage == nil) {
        return self.inputImage;
    }

    BCMGaussBlurFilter *gaus = [[BCMGaussBlurFilter alloc] init];
    gaus.inputBlurRadius = self.inputRadius;
    gaus.inputImage = self.inputImage;

    return [self.class.kernel applyToInputImages:@[ self.inputImage, gaus.outputImage ]
                                      parameters:@{
                                          @"highlight" : @(self.inputHighlight),
                                          @"shadow" : @(self.inputShadow),
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}


@end
