//
//  BCMHighlightShadowFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 2/12/20.
//

#import "BCMHighlightShadowFilter.h"
#import "BCMGaussBlurFilter.h"

@implementation BCMHighlightShadowFilter

- (NSString *)filterName
{
    return @"Highlight Shadow";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputHighlight = [[BCMNumberParameter alloc] initWithParameterName:@"inputHighlight"];
    inputHighlight.minimumValue = -1;
    inputHighlight.maximumValue = 1;
    inputHighlight.defaultValue = 0;

    BCMNumberParameter *inputShadow = [[BCMNumberParameter alloc] initWithParameterName:@"inputShadow"];
    inputShadow.minimumValue = -1;
    inputShadow.maximumValue = 1;
    inputShadow.defaultValue = 0;

    return @[
        inputHighlight,
        inputShadow,
    ];
}
- (void)setDefaults
{
    [super setDefaults];
    self.inputHighlight = 0;
    self.inputShadow = 0;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_highlight_shadow";
}

- (MTIImage *)outputImage
{
    if (self.inputImage == nil) {
        return self.inputImage;
    }

    BCMGaussBlurFilter *gaus = [[BCMGaussBlurFilter alloc] init];
    gaus.inputBlurRadius = 30;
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
