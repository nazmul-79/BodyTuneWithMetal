//
//  BCMMinimumComponentFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 26/1/21.
//

#import "BCMMinimumComponentFilter.h"

@implementation BCMMinimumComponentFilter

- (NSString *)filterName
{
    return @"Minimum Component";
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_minimum_component";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[];
}


- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    MTIImage *outputImage = self.inputImage;


    outputImage = [self.class.kernel applyToInputImages:@[ outputImage ]
                                             parameters:@{}
                                outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(outputImage.size)
                                      outputPixelFormat:self.outputPixelFormat];

    return outputImage;
}


@end
