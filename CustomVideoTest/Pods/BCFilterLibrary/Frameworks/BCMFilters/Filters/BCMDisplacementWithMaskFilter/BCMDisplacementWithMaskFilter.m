//
//  BCMDisplacementWithMaskFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 31/5/21.
//

#import "BCMDisplacementWithMaskFilter.h"

@implementation BCMDisplacementWithMaskFilter

- (NSString *)filterName
{
    return @"Displacement With Mask";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMMTIImageParameter *inputMaskImg = [[BCMMTIImageParameter alloc] initWithParameterName:@"inputMaskImage"];
    BCMNumberParameter *inputMaxHorizontalDisplacement = [[BCMNumberParameter alloc] initWithParameterName:@"inputMaxHorizontalDisplacement"];
    BCMNumberParameter *inputMaxVerticalDisplacement = [[BCMNumberParameter alloc] initWithParameterName:@"inputMaxVerticalDisplacement"];
    return @[ inputMaskImg, inputMaxHorizontalDisplacement, inputMaxVerticalDisplacement ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputMaxHorizontalDisplacement = 50.0 / 720.0;
    self.inputMaxVerticalDisplacement = 50.0 / 1280.0;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_displacement_with_mask";
}

- (MTIImage *)outputImage
{
    if (!self.inputImage || !self.inputMaskImage) {
        return self.inputImage;
    }
    return [self.class.kernel applyToInputImages:@[ self.inputImage, self.inputMaskImage ]
                                      parameters:@{
                                          @"horizontalDisplacement" : @(self.inputMaxHorizontalDisplacement),
                                          @"verticalDisplacement" : @(self.inputMaxVerticalDisplacement),
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
