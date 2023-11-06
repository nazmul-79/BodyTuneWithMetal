//
//  BCMDuoToneColorFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/5/21.
//

#import "BCMDuoToneColorFilter.h"

@interface BCMDuoToneColorFilter ()

@property (nonatomic, strong) MTIMultilayerCompositingFilter *compositeFilter;

@end

@implementation BCMDuoToneColorFilter

- (NSString *)filterName
{
    return @"Duo Tone Color Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMMTIColorParameter *inputBlendColor = [[BCMMTIColorParameter alloc] initWithParameterName:@"inputBlendColor"];
    BCMEnumParameter *inputBlendMode = [[BCMEnumParameter alloc] initWithParameterName:@"inputBlendMode" withStringEnums:MTIBlendModes.allModes];
    BCMNumberParameter *inputOpacity = [[BCMNumberParameter alloc] initWithParameterName:@"inputOpacity" minValue:0.0 maxValue:1.0 defaultValue:1.0];
    return @[
        inputBlendColor,
        inputBlendMode,
        inputOpacity,
    ];
}

- (void)setDefaults
{
    self.inputBlendColor = MTIColorBlack;
    self.inputBlendMode = MTIBlendModeSoftLight;
    self.inputOpacity = 1.0;
    self.compositeFilter = [[MTIMultilayerCompositingFilter alloc] init];
}


- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    self.compositeFilter.inputBackgroundImage = self.inputImage;
    self.compositeFilter.layers = @[
        [[MTILayer alloc] initWithContent:[[MTIImage alloc] initWithColor:self.inputBlendColor sRGB:NO size:CGSizeMake(1, 1)]
                               layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                 position:CGPointMake(0.5, 0.5)
                                     size:CGSizeMake(1, 1)
                                 rotation:0.0
                                  opacity:self.inputOpacity
                                blendMode:self.inputBlendMode],
    ];
    return self.compositeFilter.outputImage;
}

@end
