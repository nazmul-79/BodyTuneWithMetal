//
//  BCMDesaturateFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 15/1/23.
//

#import "BCMDesaturateFilter.h"

@implementation BCMDesaturateFilter

- (NSString *)filterName
{
    return @"Desaturate Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[ [[BCMNumberParameter alloc] initWithParameterName:@"inputFactor"
                                                       minValue:0
                                                       maxValue:1
                                                   defaultValue:0.5] ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputFactor = 0.5;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_desaturate";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel
             applyToInputImages:@[ self.inputImage ]
                     parameters:@{
                         @"inputFactor" : @(self.inputFactor)
                     }
        outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(
                                    self.inputImage.size)
              outputPixelFormat:self.outputPixelFormat];
}

@end
