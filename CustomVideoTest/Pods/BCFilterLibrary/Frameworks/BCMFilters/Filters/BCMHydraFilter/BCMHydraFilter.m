//
//  BCMHydraFilter.m
//  BCFilterLibrary
//
//  Created by Dey Device 6 on 1/3/22.
//

#import "BCMHydraFilter.h"

@implementation BCMHydraFilter {
    BCMMirrorFilter *mirrorFilter;
    MTIMultilayerCompositingFilter *compFilter;
    MTIColorMatrixFilter *colorMatFilter;
    MTIContrastFilter *contrastFilter;
    MTIImage *mirrorImage;
}

- (NSString *)filterName
{
    return @"hydra filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    BCMNumberParameter *inputInvertImage = [[BCMNumberParameter alloc] initWithParameterName:@"inputInvertImage"];
    BCMNumberParameter *inputCMYK = [[BCMNumberParameter alloc] initWithParameterName:@"inputCMYK"];
    [parameters addObject:inputInvertImage];
    [parameters addObject:inputCMYK];
    return parameters;
}

- (void)setDefaults
{
    [super setDefaults];
    mirrorFilter = [[BCMMirrorFilter alloc] init];
    compFilter = [[MTIMultilayerCompositingFilter alloc] init];
    colorMatFilter = [[MTIColorMatrixFilter alloc] init];
    contrastFilter = [[MTIContrastFilter alloc] init];
    contrastFilter.contrast = 1.35;
    self.inputInvertImage = false;
    self.inputCMYK = false;
}

- (instancetype)initWithIsInvert:(bool)invert isCMYK:(bool)cmyk
{
    self = [super init];
    if (self) {
        self.inputInvertImage = invert;
        self.inputCMYK = cmyk;
    }
    return self;
}

- (MTIImage *)applycolorMatrix:(MTIImage *)image withR:(int)r andG:(int)g andB:(int)b
{
    colorMatFilter.inputImage = image;
    MTIColorMatrix matrix = MTIColorMatrixIdentity;
    matrix.bias[0] += r;
    matrix.bias[1] += g;
    matrix.bias[2] += b;
    colorMatFilter.colorMatrix = matrix;
    return colorMatFilter.outputImage;
}

- (MTIImage *)getRGBHydra:(MTIImage *)inputImg mirrorImage:(MTIImage *)mirrImg
{
    compFilter.inputBackgroundImage = [[MTIImage alloc] initWithColor:MTIColorClear sRGB:false size:self.inputImage.size];

    compFilter.layers = @[
        [[MTILayer alloc] initWithContent:[self applycolorMatrix:inputImg withR:1 andG:0 andB:0]
                               layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                 position:CGPointMake(.5, .5)
                                     size:CGSizeMake(1, 1)
                                 rotation:0.0
                                  opacity:1
                                blendMode:MTIBlendModeDarken],
        [[MTILayer alloc] initWithContent:[self applycolorMatrix:mirrImg withR:0 andG:1 andB:1]
                               layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                 position:CGPointMake(.5, .5)
                                     size:CGSizeMake(1, 1)
                                 rotation:0.0
                                  opacity:1
                                blendMode:MTIBlendModeDarken],
    ];
    return compFilter.outputImage;
}

- (MTIImage *)getCYMKHydra:(MTIImage *)inputImg mirrorImage:(MTIImage *)mirrImg
{
    compFilter.inputBackgroundImage = [[MTIImage alloc] initWithColor:MTIColorClear sRGB:false size:self.inputImage.size];

    compFilter.layers = @[
        [[MTILayer alloc] initWithContent:[self applycolorMatrix:inputImg withR:1 andG:1 andB:0]
                               layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                 position:CGPointMake(.5, .5)
                                     size:CGSizeMake(1, 1)
                                 rotation:0.0
                                  opacity:1
                                blendMode:MTIBlendModeDarken],
        [[MTILayer alloc] initWithContent:[self applycolorMatrix:inputImg withR:0 andG:1 andB:1]
                               layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                 position:CGPointMake(.5, .5)
                                     size:CGSizeMake(1, 1)
                                 rotation:0.0
                                  opacity:1
                                blendMode:MTIBlendModeDarken],
        [[MTILayer alloc] initWithContent:[self applycolorMatrix:mirrImg withR:1 andG:0 andB:1]
                               layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                 position:CGPointMake(.5, .5)
                                     size:CGSizeMake(1, 1)
                                 rotation:0.0
                                  opacity:1
                                blendMode:MTIBlendModeDarken],
    ];
    return compFilter.outputImage;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    contrastFilter.inputImage = self.inputImage;
    self.inputImage = contrastFilter.outputImage;
    mirrorFilter.inputImage = self.inputImage;
    mirrorImage = mirrorFilter.outputImage;
    if (self.inputInvertImage) {
        MTIImage *temp = self.inputImage;
        self.inputImage = mirrorImage;
        mirrorImage = temp;
    }
    if (self.inputCMYK) {
        return [self getCYMKHydra:self.inputImage mirrorImage:mirrorImage];
    }
    return [self getRGBHydra:self.inputImage mirrorImage:mirrorImage];
}

@end
