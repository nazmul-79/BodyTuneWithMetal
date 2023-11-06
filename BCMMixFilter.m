//
//  BCMMixFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 3/9/23.
//

#import "BCMMixFilter.h"

@implementation BCMMixFilter

- (NSString *)filterName
{
    return @"Mix Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMMTIImageParameter alloc] initWithParameterName:@"inputBgImage"],
        [[BCMMTIImageParameter alloc] initWithParameterName:@"inputMaskImage"]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputBgImage = [[MTIImage alloc] initWithColor:MTIColorBlack
                                                   sRGB:YES
                                                   size:CGSizeZero];
    self.inputMaskImage = [[MTIImage alloc] initWithColor:MTIColorWhite
                                                     sRGB:YES
                                                     size:CGSizeZero];
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_mix";
}

- (MTIImage *)outputImage
{
    
    if (self.inputImage == nil || self.inputBgImage == nil || self.inputMaskImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage,
                                                    self.inputBgImage,
                                                    self.inputMaskImage ]
                                      parameters:@{}
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
