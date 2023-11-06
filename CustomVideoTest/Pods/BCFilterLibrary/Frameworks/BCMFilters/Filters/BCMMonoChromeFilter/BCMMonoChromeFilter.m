//
//  BCMMonoChromeFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 7/7/20.
//

#import "BCMMonoChromeFilter.h"

@implementation BCMMonoChromeFilter

- (NSString *)filterName
{
    return @"Mono Chrome Filter";
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_monochrome";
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
