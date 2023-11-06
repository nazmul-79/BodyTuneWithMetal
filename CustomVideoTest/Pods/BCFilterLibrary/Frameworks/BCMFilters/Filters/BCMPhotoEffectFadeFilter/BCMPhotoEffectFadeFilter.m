//
//  BCMPhotoEffectFadeFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 26/1/21.
//

#import "BCMPhotoEffectFadeFilter.h"

@implementation BCMPhotoEffectFadeFilter

{
    BCMColorMonoChromeFilter *monoChromeFilter;
    BCMContrastFilter *contrastFilter;
    BCMSaturationFilter *saturationFilter;
    BCMBrightnessFilter *brightnessFilter;
}

- (NSString *)filterName
{
    return @"Photo Effect Fade";
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputColor = MTIColorMake(145 / 255.0f, 127 / 255.0f, 127 / 255.0f, 1);
    self.inputIntensity = 0.25f;
    self.inputContrast = 25;
    self.inputBrightness = 2.5;
    self.inputSaturation = 85;

    monoChromeFilter = [[BCMColorMonoChromeFilter alloc] init];
    contrastFilter = [[BCMContrastFilter alloc] init];
    saturationFilter = [[BCMSaturationFilter alloc] init];
    brightnessFilter = [[BCMBrightnessFilter alloc] init];
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMMTIColorParameter *inputColor = [[BCMMTIColorParameter alloc] initWithParameterName:@"inputColor"];
    BCMNumberParameter *inputIntensity = [[BCMNumberParameter alloc] initWithParameterName:@"inputIntensity"];
    BCMNumberParameter *inputContrast = [[BCMNumberParameter alloc] initWithParameterName:@"inputContrast"
                                                                                 minValue:-100
                                                                                 maxValue:100
                                                                             defaultValue:0];
    BCMNumberParameter *inputBrightness = [[BCMNumberParameter alloc] initWithParameterName:@"inputBrightness"
                                                                                   minValue:-100
                                                                                   maxValue:100
                                                                               defaultValue:0];
    BCMNumberParameter *inputSaturation = [[BCMNumberParameter alloc] initWithParameterName:@"inputSaturation"
                                                                                   minValue:0
                                                                                   maxValue:200
                                                                               defaultValue:100];

    return @[ inputColor, inputIntensity, inputContrast, inputBrightness, inputSaturation ];
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    monoChromeFilter.inputImage = self.inputImage;
    monoChromeFilter.inputIntensity = self.inputIntensity;
    monoChromeFilter.inputChromaColor = self.inputColor;

    contrastFilter.inputImage = monoChromeFilter.outputImage;
    contrastFilter.inputContrast = self.inputContrast;

    brightnessFilter.inputImage = contrastFilter.outputImage;
    brightnessFilter.inputBrightness = self.inputBrightness;

    saturationFilter.inputImage = brightnessFilter.outputImage;
    saturationFilter.inputSaturation = self.inputSaturation;

    return saturationFilter.outputImage;
}

@end
