//
//  BCMMixGrainFilter.m
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 17/5/23.
//

#import "BCMMixGrainFilter.h"

@implementation BCMMixGrainFilter

- (NSString *)filterName
{
    return @"Mix Grain Filter";
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_mix_grain";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputAmount" minValue:0.0 maxValue:1.0 defaultValue:0.0],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputIntensity" minValue:0.0 maxValue:1.0 defaultValue:1.0],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputHighlight" minValue:-1.0 maxValue:1.0 defaultValue:0.0],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputSharpness" minValue:0.0 maxValue:2.0 defaultValue:0.0],
        [[BCMEnumParameter alloc] initWithParameterName:@"inputBlendMode"
                                        withStringEnums:MTIBlendModes.allModes],
        [[BCMBooleanParameter alloc]
            initWithParameterName:@"inputUniform"],
        [[BCMBooleanParameter alloc]
            initWithParameterName:@"inputSmoothness"]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputAmount = 0.0;
    self.inputIntensity = 1.0;
    self.inputHighlight = 0.0;
    self.inputSharpness = 0.0;
    
    self.inputBlendMode = MTIBlendModeSoftLight;
    self.inputUniform = YES;
    self.inputSmoothness = YES;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    
    CGFloat invert = self.inputUniform ? 1.0 : 0.0;
    
    MTIImage *grainImageLight = [self.class.kernel applyToInputImages:@[ self.inputImage]
                                      parameters:@{
        @"amount": @(1.0),
        @"grainType": @(4),
        @"shouldInvert": @(invert)
    }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
    
    MTIImage *grainImageDark = [self.class.kernel applyToInputImages:@[ self.inputImage]
                                      parameters:@{
        @"amount": @(1.0),
        @"grainType": @(0),
        @"shouldInvert": @(invert)
    }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
    
    MTIBlendFilter *grainBlendFilter = [[MTIBlendFilter alloc] initWithBlendMode:MTIBlendModeNormal];
    grainBlendFilter.inputBackgroundImage = grainImageLight;
    grainBlendFilter.inputImage = grainImageDark;
    grainBlendFilter.intensity = self.inputAmount;
    
    MTIImage *grainImage = grainBlendFilter.outputImage;

    if(self.inputSmoothness)
    {
        BCMSurfaceBlurFilter *surfaceBlurFilter = [[BCMSurfaceBlurFilter alloc] init];
        surfaceBlurFilter.inputImage = grainImage;
        surfaceBlurFilter.inputRadius = 5;
        surfaceBlurFilter.inputThreshold = 100.0;
        grainImage = surfaceBlurFilter.outputImage;
    }
    
    BCMContrastFilter *contrastFilter = [[BCMContrastFilter alloc] init];
    contrastFilter.inputImage = grainImage;
    contrastFilter.inputContrast = self.inputHighlight;
    
    BCMSharpenFilter *sharpenFilter = [[BCMSharpenFilter alloc] init];
    sharpenFilter.inputImage = contrastFilter.outputImage;
    sharpenFilter.inputWidth = 0.005;
    sharpenFilter.inputHeight = 0.005;
    sharpenFilter.inputSharpness = self.inputSharpness;
    
    MTIBlendFilter *blendFilter = [[MTIBlendFilter alloc] initWithBlendMode:self.inputBlendMode];
    blendFilter.inputBackgroundImage = self.inputImage;
    blendFilter.inputImage = sharpenFilter.outputImage;
    blendFilter.intensity = self.inputIntensity;
    return blendFilter.outputImage;
}

@end
