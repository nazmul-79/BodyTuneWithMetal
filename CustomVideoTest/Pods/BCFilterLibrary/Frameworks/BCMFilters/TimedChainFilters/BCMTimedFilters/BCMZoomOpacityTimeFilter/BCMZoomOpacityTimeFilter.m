//
//  BCMZoomOpacityTimeFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 9/8/20.
//

#import "BCMZoomOpacityTimeFilter.h"

@implementation BCMZoomOpacityTimeFilter

- (NSString *)filterName
{
    return @"Zoom Opacity Time Filter";
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    float changeValue = 1.0 + simd_smoothstep(0.0, 1.0, self.inputTime);
    float maxChangeValue = 2.0;

    MTIMultilayerCompositingFilter *compFilter = [[MTIMultilayerCompositingFilter alloc] init];
    compFilter.inputBackgroundImage = self.inputImage;
    compFilter.layers = @[
        [[MTILayer alloc] initWithContent:self.inputImage
                               layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                 position:CGPointMake(0.5, 0.5)
                                     size:CGSizeMake(changeValue, changeValue)
                                 rotation:0
                                  opacity:((maxChangeValue - changeValue) / maxChangeValue)
                                blendMode:MTIBlendModeDarken],
    ];
    return compFilter.outputImage;
}


@end
