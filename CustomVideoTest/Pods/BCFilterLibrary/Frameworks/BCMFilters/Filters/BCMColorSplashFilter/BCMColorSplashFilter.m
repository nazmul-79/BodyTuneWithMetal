//
//  BCMColorSplashFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 14/2/23.
//

#import "BCMColorSplashFilter.h"

@implementation BCMColorSplashFilter


- (NSString *)filterName
{
    return @"Color Splash Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMMTIColorParameter alloc] initWithParameterName:@"inputSelectedColor"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputMinHue"
                                                 minValue:0
                                                 maxValue:1
                                             defaultValue:0],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputMaxHue"
                                                 minValue:0
                                                 maxValue:1
                                             defaultValue:0]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputSelectedColor = MTIColorMake(1, 1, 1, 1);
    self.inputMinHue = 0.05;
    self.inputMaxHue = 0.05;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_color_splash";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"inputSelectedColor" : [MTIVector vectorWithFloat4:MTIColorToFloat4(self.inputSelectedColor)],
                                          @"inputMinHue" : @(self.inputMinHue),
                                          @"inputMaxHue" : @(self.inputMaxHue)

                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}


@end
