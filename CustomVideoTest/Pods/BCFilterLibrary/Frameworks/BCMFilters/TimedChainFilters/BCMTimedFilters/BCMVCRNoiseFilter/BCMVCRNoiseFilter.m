//
//  BCMVCRNoiseFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/11/19.
//  Copyright © 2019 Brain Craft. All rights reserved.
//

#import "BCMVCRNoiseFilter.h"

@implementation BCMVCRNoiseFilter

- (NSString *)filterName
{
    return @"VCR Noise Filter";
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_vcr_noise";
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    float time = self.inputTime;
    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"iTime" : @(time)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
