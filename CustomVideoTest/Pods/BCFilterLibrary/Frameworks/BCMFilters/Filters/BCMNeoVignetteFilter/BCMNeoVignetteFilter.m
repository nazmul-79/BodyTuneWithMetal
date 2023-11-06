//
//  BCMNeoVignetteFilter.m
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 3/5/23.
//

#import "BCMNeoVignetteFilter.h"

@implementation BCMNeoVignetteFilter{
    MTIBrightnessFilter *brightnessFilter;
    CGFloat inputX;
    CGFloat inputY;
}

- (NSString *)filterName
{
    return @"Neo Vignette Filter";
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_neo_vignette";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputVignette" minValue:-1.0 maxValue:1.0 defaultValue:-0.65],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputSize" minValue:0.0 maxValue:1.0 defaultValue:1.0],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputFeather" minValue:0.0 maxValue:1.0 defaultValue:0.4],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputRoundness" minValue:0 maxValue:1 defaultValue:0],
        [[BCMCGPointParameter alloc] initWithParameterName:@"inputCenter"
                                                      minX:0.0
                                                      maxX:1.0
                                                      minY:0.0
                                                      maxY:1.0],
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputCenter = CGPointMake(0.5, 0.5);
    self.inputVignette = -0.65;
    self.inputSize = 1.0;
    inputX = 0.5;
    inputY = 0.499;
    self.inputFeather = 0.4;
    self.inputRoundness = 0.5;
    brightnessFilter = [[MTIBrightnessFilter alloc] init];
    brightnessFilter.brightness = -0.65;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    brightnessFilter.brightness = self.inputVignette;
    brightnessFilter.inputImage = self.inputImage;
    MTIImage *maskImage = brightnessFilter.outputImage;
    
    return [self.class.kernel applyToInputImages:@[ self.inputImage, maskImage]
                                      parameters:@{
        @"inputX":@(inputX + inputX*_inputFeather),
        @"inputY": @(inputY - inputY*_inputFeather),
        @"inputSize": @(self.inputSize),
        @"inputRoundness": @(self.inputRoundness),
        @"inputCenter": [MTIVector vectorWithCGPoint:self.inputCenter],
    }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}


@end
