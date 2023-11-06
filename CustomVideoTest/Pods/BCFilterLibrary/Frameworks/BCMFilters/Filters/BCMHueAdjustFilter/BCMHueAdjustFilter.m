//
//  BCMHueAdjustFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 7/7/20.
//

#import "BCMHueAdjustFilter.h"

@implementation BCMHueAdjustFilter

- (NSString *)filterName
{
    return @"Hue Adjust Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputHueAdjust = [[BCMNumberParameter alloc] initWithParameterName:@"inputHueAdjust"];
    inputHueAdjust.minimumValue = -180.0;
    inputHueAdjust.maximumValue = 180.0;
    inputHueAdjust.defaultValue = 90.0;
    return @[ inputHueAdjust ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputHueAdjust = 90.0;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_hue_adjust";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    float hueInRad = (float)(self.inputHueAdjust * M_PI) / 180.0;

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"hueAdjust" : @(hueInRad)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
