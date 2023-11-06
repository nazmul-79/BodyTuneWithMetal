//
//  BCMBlendInvertFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 1/7/20.
//

#import "BCMBlendInvertFilter.h"

@implementation BCMBlendInvertFilter

{
    BCMGrayScaleFilter *photoEffectMono;
    MTIBrightnessFilter *brightnessFilter;
    MTIMultilayerCompositingFilter *compositeFilter;
    MTIContrastFilter *contrastFilter;
    MTICropFilter *crop;
}

- (NSString *)filterName
{
    return @"Blend Invert Filter";
}

- (void)setDefaults
{
    [super setDefaults];
    photoEffectMono = [[BCMGrayScaleFilter alloc] init];
    brightnessFilter = [[MTIBrightnessFilter alloc] init];
    compositeFilter = [[MTIMultilayerCompositingFilter alloc] init];
    contrastFilter = [[MTIContrastFilter alloc] init];
    crop = [[MTICropFilter alloc] init];
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    photoEffectMono.inputImage = self.inputImage;
    MTIImage *image = photoEffectMono.outputImage;

    brightnessFilter.brightness = 0.15;
    brightnessFilter.inputImage = image;
    contrastFilter.contrast = 1.5;
    contrastFilter.inputImage = brightnessFilter.outputImage;
    MTIImage *invertImage = contrastFilter.outputImage;

    compositeFilter.inputBackgroundImage = image;
    compositeFilter.layers = @[
        [[MTILayer alloc] initWithContent:invertImage
                               layoutUnit:MTILayerLayoutUnitPixel
                                 position:CGPointMake((invertImage.size.width / 2) + 60, (invertImage.size.height / 2) + 30)
                                     size:invertImage.size
                                 rotation:0.0
                                  opacity:1.0
                                blendMode:MTIBlendModeColorBurn],
        [[MTILayer alloc] initWithContent:invertImage
                               layoutUnit:MTILayerLayoutUnitPixel
                                 position:CGPointMake((invertImage.size.width / 2) + 30, (invertImage.size.height / 2) + 15)
                                     size:invertImage.size
                                 rotation:0.0
                                  opacity:0.75
                                blendMode:MTIBlendModeColorBurn],
    ];

    crop.inputImage = compositeFilter.outputImage;
    crop.cropRegion = MTICropRegionMake(self.inputImage.extent, MTICropRegionUnitPixel);
    return crop.outputImage;
}

@end
