//
//  BCMDuoToneFilter.m
//  BCFilterLibraryDemo
//
//  Created by Rafik Farhad on 6/6/21.
//  Copyright © 2021 BrainCraft. All rights reserved.
//

#import "BCMDuoToneFilter.h"

@implementation BCMDuoToneFilter {
    MTIMultilayerCompositingFilter *compositeFilter;
    MTIImage *inputBlendImage;
}

- (NSString *)filterName
{
    return @"Duo Tone Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMFileURLParameter *inputBlendImageURL = [[BCMFileURLParameter alloc] initWithParameterName:@"inputBlendImageURL" fileType:BCMFileTypeImage];
    BCMEnumParameter *inputBlendMode = [[BCMEnumParameter alloc] initWithParameterName:@"inputBlendMode" withStringEnums:MTIBlendModes.allModes];
    BCMNumberParameter *inputOpacity = [[BCMNumberParameter alloc] initWithParameterName:@"inputOpacity" minValue:0.0 maxValue:1.0 defaultValue:1.0];
    return @[
        inputBlendImageURL,
        inputBlendMode,
        inputOpacity,
    ];
}

- (void)setDefaults
{
    self.inputImage = nil;
    self.inputBlendMode = MTIBlendModeMultiply;
    self.inputOpacity = 1.0;
    compositeFilter = [[MTIMultilayerCompositingFilter alloc] init];
}

- (void)setInputBlendImageURL:(NSURL *)inputBlendImageURL
{
    _inputBlendImageURL = inputBlendImageURL;
    inputBlendImage = [[MTIImage alloc] initWithContentsOfURL:inputBlendImageURL
                                                      options:@{
                                                          MTKTextureLoaderOptionSRGB : @(NO)
                                                      }];
}


- (MTIImage *)outputImage
{
    if (!self.inputImage || !inputBlendImage) {
        return self.inputImage;
    }
    compositeFilter.inputBackgroundImage = self.inputImage;
    compositeFilter.layers = @[
        [[MTILayer alloc] initWithContent:inputBlendImage
                               layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                 position:CGPointMake(0.5, 0.5)
                                     size:CGSizeMake(1, 1)
                                 rotation:0.0
                                  opacity:self.inputOpacity
                                blendMode:self.inputBlendMode],
    ];
    return compositeFilter.outputImage;
}

@end
