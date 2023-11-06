//
//  BCMHighlightShadowTintFilter.m
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 8/11/22.
//

#import "BCMHighlightShadowTintFilter.h"

@implementation BCMHighlightShadowTintFilter

- (NSString *)filterName
{
    return @"Highlight Shadow Tint Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *shadowIntensity = [[BCMNumberParameter alloc] initWithParameterName:@"inputShadowTintIntensity"
                                                                                   minValue:0
                                                                                   maxValue:1
                                                                               defaultValue:0.5];
    BCMNumberParameter *highlightIntensity = [[BCMNumberParameter alloc] initWithParameterName:@"inputHighlightTintIntensity"
                                                                                      minValue:0
                                                                                      maxValue:1.0
                                                                                  defaultValue:0.5];
    BCMMTIColorParameter *shadowColor = [[BCMMTIColorParameter alloc] initWithParameterName:@"inputShadowTintColor"];
    BCMMTIColorParameter *highlightColor = [[BCMMTIColorParameter alloc] initWithParameterName:@"inputHighlightTintColor"];
    return @[ shadowColor, highlightColor, shadowIntensity, highlightIntensity ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputShadowTintIntensity = 0.0;
    self.inputHighlightTintIntensity = 0.0;
    self.inputShadowTintColor = MTIColorBlack;
    self.inputHighlightTintColor = MTIColorWhite;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"highlight_shadow_tint";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }


    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"shadowIntensity" : @(self.inputShadowTintIntensity),
                                          @"highlightIntensity" : @(self.inputHighlightTintIntensity),
                                          @"shadowColor" : [MTIVector vectorWithFloat4:MTIColorToFloat4(self.inputShadowTintColor)],
                                          @"highlightColor" : [MTIVector vectorWithFloat4:MTIColorToFloat4(self.inputHighlightTintColor)]
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
