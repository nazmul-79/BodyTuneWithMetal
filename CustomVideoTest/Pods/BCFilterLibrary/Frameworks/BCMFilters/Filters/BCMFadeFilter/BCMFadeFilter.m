//
//  BCMFadeFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 8/11/22.
//


#import "BCMFadeFilter.h"

@implementation BCMFadeFilter {
    BCMContrastFilter *contrastFilter;
}

- (NSString *)filterName
{
    return @"Fade Filter";
}


- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputIntensity = [[BCMNumberParameter alloc] initWithParameterName:@"inputIntensity"
                                                                                  minValue:0
                                                                                  maxValue:30
                                                                              defaultValue:10];

    return @[ inputIntensity ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputIntensity = 10;
    contrastFilter = [[BCMContrastFilter alloc] init];
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    contrastFilter.inputImage = self.inputImage;
    contrastFilter.inputContrast = -1 * self.inputIntensity;

    return contrastFilter.outputImage;
}

@end
