//
//  BCMPhotoEffectTonalFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 26/1/21.
//

#import "BCMPhotoEffectTonalFilter.h"

@implementation BCMPhotoEffectTonalFilter

{
    BCMPhotoEffectMonoFilter *monoFilter;
    BCMContrastFilter *contrastFilter;
}

- (NSString *)filterName
{
    return @"Photo Effect Tonal";
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputContrast = 0;

    monoFilter = [[BCMPhotoEffectMonoFilter alloc] init];
    contrastFilter = [[BCMContrastFilter alloc] init];
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputContrast"
                                                 minValue:-100
                                                 maxValue:100
                                             defaultValue:0]
    ];
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    monoFilter.inputImage = self.inputImage;

    contrastFilter.inputImage = monoFilter.outputImage;
    contrastFilter.inputContrast = self.inputContrast;

    return contrastFilter.outputImage;
}


@end
