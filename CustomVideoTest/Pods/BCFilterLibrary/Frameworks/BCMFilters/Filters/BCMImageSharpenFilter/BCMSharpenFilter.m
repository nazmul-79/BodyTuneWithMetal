//
//  BCMImageSharpenFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 2/12/20.
//

#import "BCMSharpenFilter.h"

@implementation BCMSharpenFilter

- (NSString *)filterName
{
    return @"Sharpen";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputWidth = [[BCMNumberParameter alloc] initWithParameterName:@"inputWidth"];
    inputWidth.minimumValue = 0;
    inputWidth.maximumValue = 0.005;
    inputWidth.defaultValue = 0.0001;

    BCMNumberParameter *inputHeight = [[BCMNumberParameter alloc] initWithParameterName:@"inputHeight"];
    inputHeight.minimumValue = 0;
    inputHeight.maximumValue = 0.005;
    inputHeight.defaultValue = 0.0001;

    BCMNumberParameter *inputSharpness = [[BCMNumberParameter alloc] initWithParameterName:@"inputSharpness"];
    inputSharpness.minimumValue = 0;
    inputSharpness.maximumValue = 5;
    inputSharpness.defaultValue = 0.5;
    return @[ inputWidth, inputHeight, inputSharpness ];
}
- (void)setDefaults
{
    [super setDefaults];
    self.inputWidth = self.inputHeight = 0.0001;
    self.inputSharpness = 0.5;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_sharpen";
}

- (MTIImage *)outputImage
{
    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"width" : @(self.inputWidth),
                                          @"height" : @(self.inputHeight),
                                          @"sharpness" : @(self.inputSharpness),
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
