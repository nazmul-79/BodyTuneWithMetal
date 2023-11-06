//
//  BCMSepiaToneFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 27/1/21.
//

#import "BCMSepiaToneFilter.h"

@implementation BCMSepiaToneFilter

{
    BCMColorMonoChromeFilter *monoChromeFilter;
    BCMContrastFilter *contrastFilter;
    BCMExposureFilter *exposureFilter;
}

- (NSString *)filterName
{
    return @"Sepia Tone";
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputContrast = 0;
    self.inputExposure = 15;
    self.inputIntensity = 0.75;
    monoChromeFilter = [[BCMColorMonoChromeFilter alloc] init];
    // use fix value
    monoChromeFilter.inputIntensity = 0.65;
    monoChromeFilter.inputChromaColor = MTIColorMake(172 / 255.0f, 122 / 255.0f, 51 / 255.0f, 1);
    contrastFilter = [[BCMContrastFilter alloc] init];
    exposureFilter = [[BCMExposureFilter alloc] init];
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputContrast"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputExposure"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputIntensity"]
    ];
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    contrastFilter.inputContrast = self.inputContrast;
    exposureFilter.inputExposure = self.inputExposure;
    monoChromeFilter.inputIntensity = self.inputIntensity;

    MTIImage *outputImage = [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                                       parameters:@{
                                                           @"inputIntensity" : @(self.inputIntensity)
                                                       }
                                          outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                                                outputPixelFormat:self.outputPixelFormat];
    contrastFilter.inputImage = outputImage;
    exposureFilter.inputImage = contrastFilter.outputImage;
    monoChromeFilter.inputImage = exposureFilter.outputImage;
    return monoChromeFilter.outputImage;
}


@end
