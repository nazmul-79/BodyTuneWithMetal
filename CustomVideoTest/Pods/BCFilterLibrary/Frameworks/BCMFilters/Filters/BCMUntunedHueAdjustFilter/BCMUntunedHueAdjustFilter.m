//
//  BCMUntunedHueAdjustFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 13/2/23.
//

#import "BCMUntunedHueAdjustFilter.h"


@implementation BCMUntunedHueAdjustFilter

- (NSString *)filterName
{
    return @"Untuned Hue Adjust Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray *params = [[super inputParameters] mutableCopy];
    BCMNumberParameter *hueValue = [[BCMNumberParameter alloc] initWithParameterName:@"inputHueAdjust"
                                                                            minValue:0
                                                                            maxValue:1
                                                                        defaultValue:0.5];
    [params addObject:hueValue];
    return params;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputHueAdjust = 0.5;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_untuned_hue_adjust";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    float normHue = _inputHueAdjust;

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{@"hueAdjust" : @(normHue)}
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
