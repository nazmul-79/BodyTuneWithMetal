//
//  BCMColorPosterizeFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 26/1/21.
//

#import "BCMColorPosterizeFilter.h"

@implementation BCMColorPosterizeFilter

- (NSString *)filterName
{
    return @"Color Posterize Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputLevel = [[BCMNumberParameter alloc] initWithParameterName:@"inputLevel"];
    inputLevel.minimumValue = 0;
    inputLevel.maximumValue = 30;
    inputLevel.defaultValue = 5;
    return @[
        inputLevel,
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputLevel = 6.0f;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_color_posterize";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"inputLevel" : @(self.inputLevel)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
