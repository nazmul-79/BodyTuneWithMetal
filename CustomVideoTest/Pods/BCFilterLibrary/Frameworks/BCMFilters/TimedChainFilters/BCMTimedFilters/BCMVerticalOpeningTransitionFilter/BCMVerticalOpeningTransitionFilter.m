//
//  BCMVerticalOpeningTransitionFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/27/20.
//

#import "BCMVerticalOpeningTransitionFilter.h"

@implementation BCMVerticalOpeningTransitionFilter

- (NSString *)filterName
{
    return @"Vertical Opening Transition Filter";
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    CGFloat height = self.inputImage.extent.size.height * self.inputTime;

    if (height < 1.0) {
        return [[MTIImage alloc] initWithColor:MTIColorBlack sRGB:false size:self.inputImage.size];
    }

    MTICropFilter *cropFilter = [[MTICropFilter alloc] init];
    cropFilter.inputImage = self.inputImage;
    cropFilter.cropRegion = MTICropRegionMake(CGRectMake(self.inputImage.extent.origin.x, self.inputImage.extent.origin.y + ((self.inputImage.extent.size.height - height) / 2.0), self.inputImage.extent.size.width, height), MTICropRegionUnitPixel);

    MTIImage *cropImage = cropFilter.outputImage;

    MTIMultilayerCompositingFilter *compositeFilter = [[MTIMultilayerCompositingFilter alloc] init];
    compositeFilter.inputBackgroundImage = [[MTIImage alloc] initWithColor:MTIColorBlack sRGB:false size:self.inputImage.size];

    compositeFilter.layers = @[
        [[MTILayer alloc] initWithContent:cropImage
                               layoutUnit:MTILayerLayoutUnitPixel
                                 position:CGPointMake(self.inputImage.size.width / 2, self.inputImage.size.height / 2)
                                     size:cropImage.size
                                 rotation:0.0
                                  opacity:1.0
                                blendMode:MTIBlendModeNormal],
    ];

    return compositeFilter.outputImage;
}

@end
