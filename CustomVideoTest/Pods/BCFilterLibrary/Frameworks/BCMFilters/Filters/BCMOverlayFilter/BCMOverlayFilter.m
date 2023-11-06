//
//  BCMOverlayFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 4/8/20.
//

#import "BCMOverlayFilter.h"

@interface BCMOverlayFilter ()

@property (nonatomic, strong) BCMGreyThresholdFilter *greyThresholdFilter;
@property (nonatomic, strong) MTIBlendWithMaskFilter *blendWithMaskFilter;
@property (nonatomic, strong) MTIMultilayerCompositingFilter *compositingFilter;

@end

@implementation BCMOverlayFilter

- (NSString *)filterName
{
    return @"overlay filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMMTIImageParameter alloc] initWithParameterName:@"inputOverlayImage"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputThreshold"
                                                 minValue:0
                                                 maxValue:1
                                             defaultValue:0.5],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputOpacity"
                                                 minValue:0
                                                 maxValue:1
                                             defaultValue:0.5],
        [[BCMEnumParameter alloc] initWithParameterName:@"inputOverlayBlendMode"
                                        withStringEnums:MTIBlendModes.allModes],
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputThreshold = 0.2;
    self.inputOverlayBlendMode = MTIBlendModeNormal;
    self.inputOpacity = 1.0;
    _greyThresholdFilter = [[BCMGreyThresholdFilter alloc] initWithThreshold:self.inputThreshold];
    _blendWithMaskFilter = [[MTIBlendWithMaskFilter alloc] init];
    _compositingFilter = [[MTIMultilayerCompositingFilter alloc] init];
}

- (MTIImage *)outputImage
{
    if (!self.inputOverlayImage || !self.inputImage) {
        return self.inputImage;
    }
    _greyThresholdFilter.inputImage = self.inputOverlayImage;
    _greyThresholdFilter.inputThreshold = self.inputThreshold;
    MTIImage *maskImage = _greyThresholdFilter.outputImage;

    if ([self.inputOverlayBlendMode isEqualToString:MTIBlendModeNormal]) {
        _blendWithMaskFilter.inputBackgroundImage = self.inputImage;
        _blendWithMaskFilter.inputImage = self.inputOverlayImage;
        _blendWithMaskFilter.inputMask = [[MTIMask alloc] initWithContent:maskImage];
        return _blendWithMaskFilter.outputImage;
    }

    _compositingFilter.inputBackgroundImage = self.inputImage;
    _compositingFilter.layers = @[
        [[MTILayer alloc] initWithContent:self.inputOverlayImage
                            contentRegion:self.inputImage.extent
                          compositingMask:[[MTIMask alloc] initWithContent:maskImage]
                               layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                 position:CGPointMake(0.5, 0.5)
                                     size:CGSizeMake(1.0, 1.0)
                                 rotation:0.0
                                  opacity:self.inputOpacity
                                blendMode:self.inputOverlayBlendMode]
    ];
    return _compositingFilter.outputImage;
}

@end
