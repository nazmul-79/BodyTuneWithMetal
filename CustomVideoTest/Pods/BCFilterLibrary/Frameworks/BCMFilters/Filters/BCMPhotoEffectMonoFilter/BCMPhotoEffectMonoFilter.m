//
//  BCMPhotoEffectMonoFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 26/1/21.
//

#import "BCMPhotoEffectMonoFilter.h"

@implementation BCMPhotoEffectMonoFilter

- (NSString *)filterName
{
    return @"Photo Effect Mono";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[];
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_photo_effect_mono";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{}
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
