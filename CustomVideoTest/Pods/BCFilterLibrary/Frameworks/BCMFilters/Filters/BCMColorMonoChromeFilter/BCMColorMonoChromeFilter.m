//
//  BCMColorMonoChromeFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 13/7/20.
//

#import "BCMColorMonoChromeFilter.h"

@implementation BCMColorMonoChromeFilter

- (NSString *)filterName
{
    return @"Color Mono Chrome Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputIntensity = [[BCMNumberParameter alloc] initWithParameterName:@"inputIntensity"];
    inputIntensity.defaultValue = 1;
    inputIntensity.minimumValue = -1;
    inputIntensity.maximumValue = 1;
    return @[
        [[BCMMTIColorParameter alloc] initWithParameterName:@"inputChromaColor"],
        inputIntensity
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputChromaColor = MTIColorMake(0.6, 0.45, 0.3, 1.0);
    self.inputIntensity = 1.0;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_color_mono_chrome";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    MTIVector *colorVector = [MTIVector vectorWithFloat4:MTIColorToFloat4(self.inputChromaColor)];

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"color" : colorVector,
                                          @"intensity" : @(self.inputIntensity)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
