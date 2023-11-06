//
//  BCMMaximumComponentFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 25/1/21.
//

#import "BCMMaximumComponentFilter.h"

@implementation BCMMaximumComponentFilter

- (NSString *)filterName
{
    return @"Maximum Component";
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_maximum_component";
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
