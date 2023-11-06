//
//  BCMPhotoEffectProcess.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 26/1/21.
//

#import "BCMPhotoEffectProcessFilter.h"

@implementation BCMPhotoEffectProcessFilter

{
    BCMColorMonoChromeFilter *monoChromeFilter;
    BCMContrastFilter *contrastFilter;
    BCMSaturationFilter *saturationFilter;
}

- (NSString *)filterName
{
    return @"Photo Effect Process";
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputColor = MTIColorMake(0, 1, 127 / 255.0f, 1);
    self.inputIntensity = 0.18;
    self.inputContrast = 20;
    self.inputSaturation = 70;

    monoChromeFilter = [[BCMColorMonoChromeFilter alloc] init];
    contrastFilter = [[BCMContrastFilter alloc] init];
    saturationFilter = [[BCMSaturationFilter alloc] init];
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMMTIColorParameter *inputColor = [[BCMMTIColorParameter alloc] initWithParameterName:@"inputColor"];
    BCMNumberParameter *inputIntensity = [[BCMNumberParameter alloc] initWithParameterName:@"inputIntensity"];
    BCMNumberParameter *inputContrast = [[BCMNumberParameter alloc] initWithParameterName:@"inputContrast"];
    inputContrast.minimumValue = -100;
    inputContrast.maximumValue = 100;
    inputContrast.defaultValue = 20;
    BCMNumberParameter *inputSaturation = [[BCMNumberParameter alloc] initWithParameterName:@"inputSaturation"];
    inputSaturation.minimumValue = 0;
    inputSaturation.maximumValue = 200;
    inputSaturation.defaultValue = 70;

    return @[ inputColor, inputIntensity, inputContrast, inputSaturation ];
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

    saturationFilter.inputImage = contrastFilter.outputImage;
    saturationFilter.inputSaturation = self.inputSaturation;

    return saturationFilter.outputImage;
}

@end
