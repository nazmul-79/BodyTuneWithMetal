//
//  BCMSolidColorBlendFilter.m
//  BCFilterLibrary
//
//  Created by Farhad on 19/2/20.
//  Copyright © 2020 Brain Craft Ltd. All rights reserved.
//

#import "BCMSolidColorBlendFilter.h"

@implementation BCMSolidColorBlendFilter

- (NSString *)filterName
{
    return @"Solid Color Blend";
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputBlendMode = MTIBlendModeNormal;
    self.inputOverlayColor = MTIColorMake(1.0, 0.0, 0.0, 0.5);
}

- (instancetype)initWithColor:(MTIColor)color blendMode:(MTIBlendMode)blendMode
{
    self = [super init];
    if (self) {
        self.inputOverlayColor = color;
        self.inputBlendMode = blendMode;
    }
    return self;
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMEnumParameter alloc] initWithParameterName:@"inputBlendMode"
                                        withStringEnums:MTIBlendModes.allModes],
        [[BCMMTIColorParameter alloc] initWithParameterName:@"inputOverlayColor"]
    ];
}


- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    MTIMultilayerCompositingFilter *layerCompositionFilter = [[MTIMultilayerCompositingFilter alloc] init];
    layerCompositionFilter.layers = @[
        [[MTILayer alloc] initWithContent:[[MTIImage alloc] initWithColor:self.inputOverlayColor sRGB:NO size:CGSizeMake(1, 1)]
                               layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                 position:CGPointMake(0.5, 0.5)
                                     size:CGSizeMake(1, 1)
                                 rotation:0.0
                                  opacity:1
                                blendMode:self.inputBlendMode]
    ];
    layerCompositionFilter.inputBackgroundImage = self.inputImage;
    return layerCompositionFilter.outputImage;
}

@end
