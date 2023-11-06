//
//  BCMBorderLayerFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 9/7/20.
//

#import "BCMBorderLayerFilter.h"

@implementation BCMBorderLayerFilter

- (NSString *)filterName
{
    return @"Border Layer Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputBorderWidth"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputCornerRadius"],
        [[BCMMTIColorParameter alloc] initWithParameterName:@"inputBorderColor"]
    ];
}

- (instancetype)initWithBorderWidth:(float)borderWidth
                       cornerRadius:(float)cornerRadius
                        borderColor:(MTIColor)borderColor
{
    self = [super init];
    if (self) {
        self.inputBorderWidth = borderWidth;
        self.inputCornerRadius = cornerRadius;
        self.inputBorderColor = borderColor;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputBorderWidth = 0.1;
    self.inputCornerRadius = 0.1;
    self.inputBorderColor = MTIColorBlack;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_border_layer";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    float borderTotalWidth = (self.inputBorderWidth + self.inputCornerRadius) * self.inputImage.size.width;
    float cornerRadius = self.inputCornerRadius * self.inputImage.size.width;
    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"borderColor" : [MTIVector vectorWithFloat4:MTIColorToFloat4(self.inputBorderColor)],
                                          @"borderWidth" : @(borderTotalWidth),
                                          @"cornerRadius" : @(cornerRadius)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
