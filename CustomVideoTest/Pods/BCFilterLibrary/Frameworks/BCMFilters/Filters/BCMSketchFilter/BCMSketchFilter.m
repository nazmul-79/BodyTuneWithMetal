//
//  BCMSketchFilter.m
//  BCFilterLibrary
//
//  Created by BCL Build Upload on 27/2/23.
//

#import "BCMSketchFilter.h"
#import "BCMClaheFilter.h"
#import "BCMColorInvertFilter.h"

@implementation BCMSketchFilter {
    BCMGrayScaleFilter *grayscaleFilter;
    BCMColorInvertFilter *colorInvertFilter;
    BCMGaussBlurFilter *blurFilter;
    MTIBlendFilter *blendFilter;
    BCMClaheFilter *claheFilter;
    BCMSharpenFilter *sharpenFilter;
    MTIBlendFilter *opacityFilter;
}

- (NSString *)filterName
{
    return @"Sketch Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray *filterParams = [[super inputParameters] mutableCopy];
    [filterParams addObjectsFromArray:@[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputIntensity"
                                                 minValue:0
                                                 maxValue:1
                                             defaultValue:1]
    ]];
    return filterParams;
}

- (void)setDefaults
{
    [super setDefaults];
    grayscaleFilter = [[BCMGrayScaleFilter alloc] init];
    colorInvertFilter = [[BCMColorInvertFilter alloc] init];
    blurFilter = [[BCMGaussBlurFilter alloc] init];
    blendFilter = [[MTIBlendFilter alloc] initWithBlendMode:MTIBlendModeColorDodge];
    claheFilter = [[BCMClaheFilter alloc] init];
    sharpenFilter = [[BCMSharpenFilter alloc] init];

    opacityFilter = [[MTIBlendFilter alloc] initWithBlendMode:MTIBlendModeNormal];
    opacityFilter.intensity = 1.0;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    grayscaleFilter.inputImage = self.inputImage;
    colorInvertFilter.inputImage = grayscaleFilter.outputImage;

    blurFilter.inputImage = colorInvertFilter.outputImage;
    blurFilter.inputBlurRadius = 22.0;

    blendFilter.inputBackgroundImage = grayscaleFilter.outputImage;
    blendFilter.inputImage = blurFilter.outputImage;

    claheFilter.inputImage = blendFilter.outputImage;
    claheFilter.clipLimit = 256;

    sharpenFilter.inputImage = claheFilter.outputImage;
    sharpenFilter.inputWidth = 0.002;
    sharpenFilter.inputHeight = 0.002;
    sharpenFilter.inputSharpness = 0.5;

    opacityFilter.inputBackgroundImage = self.inputImage;
    opacityFilter.inputImage = sharpenFilter.outputImage;
    opacityFilter.intensity = self.inputIntensity;

    MTIImage *finalImage = opacityFilter.outputImage;

    return finalImage;
}


@end
