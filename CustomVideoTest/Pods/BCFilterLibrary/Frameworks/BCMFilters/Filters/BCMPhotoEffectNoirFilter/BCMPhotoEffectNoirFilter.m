//
//  BCMPhotoEffectNoirFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 28/1/21.
//

#import "BCMPhotoEffectNoirFilter.h"

@implementation BCMPhotoEffectNoirFilter

{
    BCMMonoChromeFilter *monoFilter;
    BCMContrastFilter *contrastFilter;
    BCMExposureFilter *exposureFilter;
}

- (NSString *)filterName
{
    return @"Photo Effect Noir";
}

- (void)setDefaults
{
    [super setDefaults];

    self.inputContrast = 35;
    self.inputExposure = -25;

    monoFilter = [[BCMMonoChromeFilter alloc] init];
    contrastFilter = [[BCMContrastFilter alloc] init];
    exposureFilter = [[BCMExposureFilter alloc] init];
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputContrast = [[BCMNumberParameter alloc] initWithParameterName:@"inputContrast"
                                                                                 minValue:-100
                                                                                 maxValue:100
                                                                             defaultValue:0];
    BCMNumberParameter *inputExposure = [[BCMNumberParameter alloc] initWithParameterName:@"inputExposure"
                                                                                 minValue:-100
                                                                                 maxValue:100
                                                                             defaultValue:0];

    return @[ inputContrast, inputExposure ];
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    exposureFilter.inputExposure = self.inputExposure;
    contrastFilter.inputContrast = self.inputContrast;

    monoFilter.inputImage = self.inputImage;
    exposureFilter.inputImage = monoFilter.outputImage;
    contrastFilter.inputImage = exposureFilter.outputImage;
    return contrastFilter.outputImage;
}

@end
