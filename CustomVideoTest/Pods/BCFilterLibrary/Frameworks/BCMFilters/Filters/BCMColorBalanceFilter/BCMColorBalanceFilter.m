//
//  BCMColorBalanceFilter.m
//  BCFilterLibrary
//
//  Created by Tapos Datta on 18/2/20.
//

#import "BCMColorBalanceFilter.h"

@implementation BCMColorBalanceFilter

- (NSString *)filterName
{
    return @"Color Balance Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *number = [[BCMNumberParameter alloc] initWithParameterName:@"item"];
    number.minimumValue = 0;
    number.maximumValue = 1;

    BCMNumberParameter *inputShadowRed = [[BCMNumberParameter alloc] initWithParameterName:@"inputShadowRed"];
    number.minimumValue = 0;
    number.maximumValue = 1;
    BCMNumberParameter *inputShadowGreen = [[BCMNumberParameter alloc] initWithParameterName:@"inputShadowGreen"];
    number.minimumValue = 0;
    number.maximumValue = 1;
    BCMNumberParameter *inputShadowBlue = [[BCMNumberParameter alloc] initWithParameterName:@"inputShadowBlue"];
    number.minimumValue = 0;
    number.maximumValue = 1;
    BCMNumberParameter *inputShadowCombined = [[BCMNumberParameter alloc] initWithParameterName:@"inputShadowCombined"];
    number.minimumValue = 0;
    number.maximumValue = 1;

    BCMNumberParameter *inputMidtoneRed = [[BCMNumberParameter alloc] initWithParameterName:@"inputMidtoneRed"];
    number.minimumValue = 0;
    number.maximumValue = 1;
    BCMNumberParameter *inputMidtoneGreen = [[BCMNumberParameter alloc] initWithParameterName:@"inputMidtoneGreen"];
    number.minimumValue = 0;
    number.maximumValue = 1;
    BCMNumberParameter *inputMidtoneBlue = [[BCMNumberParameter alloc] initWithParameterName:@"inputMidtoneBlue"];
    number.minimumValue = 0;
    number.maximumValue = 1;
    BCMNumberParameter *inputMidtoneCombined = [[BCMNumberParameter alloc] initWithParameterName:@"inputMidtoneCombined"];
    number.minimumValue = 0;
    number.maximumValue = 1;

    BCMNumberParameter *inputHighlightRed = [[BCMNumberParameter alloc] initWithParameterName:@"inputHighlightRed"];
    number.minimumValue = 0;
    number.maximumValue = 1;
    BCMNumberParameter *inputHighlightGreen = [[BCMNumberParameter alloc] initWithParameterName:@"inputHighlightGreen"];
    number.minimumValue = 0;
    number.maximumValue = 1;
    BCMNumberParameter *inputHighlightBlue = [[BCMNumberParameter alloc] initWithParameterName:@"inputHighlightBlue"];
    number.minimumValue = 0;
    number.maximumValue = 1;
    BCMNumberParameter *inputHighlightCombined = [[BCMNumberParameter alloc] initWithParameterName:@"inputHighlightCombined"];
    number.minimumValue = 0;
    number.maximumValue = 1;

    BCMBooleanParameter *inputPreserveLuminosity = [[BCMBooleanParameter alloc]
        initWithParameterName:@"inputPreserveLuminosity"];

    return @[ inputShadowRed, inputShadowGreen, inputShadowBlue, inputShadowCombined, inputMidtoneRed, inputMidtoneGreen, inputMidtoneBlue, inputMidtoneCombined, inputHighlightRed, inputHighlightGreen, inputHighlightBlue, inputHighlightCombined, inputPreserveLuminosity ];
}

//- (void)setValue:(id)value forKey:(NSString *)key
//{
//    if ([key isEqualToString:@"inputShadows"]) {
//        self.inputShadows = ((NSArray *)value).float4Value;
//        return;
//    }
//    if ([key isEqualToString:@"inputMidtones"]) {
//        self.inputMidtones = ((NSArray *)value).float4Value;
//        return;
//    }
//    if ([key isEqualToString:@"inputHighlights"]) {
//        self.inputHighlights = ((NSArray *)value).float4Value;
//        return;
//    }
//    [super setValue:value forKey:key];
//}
//
//- (id)valueForKey:(NSString *)key
//{
//    if ([key isEqualToString:@"inputShadows"]) {
//        return [NSArray arrayWithSIMDFloat4:self.inputShadows];
//    }
//    if ([key isEqualToString:@"inputMidtones"]) {
//        return [NSArray arrayWithSIMDFloat4:self.inputMidtones];
//    }
//    if ([key isEqualToString:@"inputHighlights"]) {
//        return [NSArray arrayWithSIMDFloat4:self.inputHighlights];
//    }
//    return [super valueForKey:key];
//}

- (void)setDefaults
{
    [super setDefaults];
    //    self.inputShadows = (simd_float4){0.0, 0.0, 0.0, 1.0};
    //    self.inputMidtones = (simd_float4){0.0, 0.0, 0.0, 1.0};
    //    self.inputHighlights = (simd_float4){0.0, 0.0, 0.0, 1.0};
    self.inputShadowRed = 0.0;
    self.inputShadowGreen = 0.0;
    self.inputShadowBlue = 0.0;
    self.inputShadowCombined = 0.0;

    self.inputMidtoneRed = 0.0;
    self.inputMidtoneGreen = 0.0;
    self.inputMidtoneBlue = 0.0;
    self.inputMidtoneCombined = 0.0;

    self.inputHighlightRed = 0.0;
    self.inputHighlightGreen = 0.0;
    self.inputHighlightBlue = 0.0;
    self.inputHighlightCombined = 0.0;

    self.inputShadows = (simd_float4){self.inputShadowRed, self.inputShadowGreen, self.inputShadowBlue, self.inputShadowCombined};
    self.inputMidtones = (simd_float4){self.inputMidtoneRed, self.inputMidtoneGreen, self.inputMidtoneBlue, self.inputMidtoneCombined};
    self.inputHighlights = (simd_float4){self.inputHighlightRed, self.inputHighlightGreen, self.inputHighlightBlue, self.inputHighlightCombined};

    self.inputPreserveLuminosity = YES;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_color_balance";
}

- (void)setInputShadowCombined:(CGFloat)inputShadowLeft
{
    _inputShadowCombined = inputShadowLeft;
    self.inputShadowRed = inputShadowLeft;
    self.inputShadowGreen = inputShadowLeft;
    self.inputShadowBlue = inputShadowLeft;
}

- (void)setInputHighlightCombined:(CGFloat)inputHighlightLeft
{
    _inputHighlightCombined = inputHighlightLeft;
    self.inputHighlightRed = inputHighlightLeft;
    self.inputHighlightGreen = inputHighlightLeft;
    self.inputHighlightBlue = inputHighlightLeft;
}

- (void)setInputMidtoneCombined:(CGFloat)inputMidtoneLeft
{
    _inputMidtoneCombined = inputMidtoneLeft;
    self.inputMidtoneRed = inputMidtoneLeft;
    self.inputMidtoneGreen = inputMidtoneLeft;
    self.inputMidtoneBlue = inputMidtoneLeft;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    self.inputShadows = (simd_float4){self.inputShadowRed, self.inputShadowGreen, self.inputShadowBlue, _inputShadowCombined};
    self.inputMidtones = (simd_float4){self.inputMidtoneRed, self.inputMidtoneGreen, self.inputMidtoneBlue, _inputMidtoneCombined};
    self.inputHighlights = (simd_float4){self.inputHighlightRed, self.inputHighlightGreen, self.inputHighlightBlue, _inputHighlightCombined};

    MTIVector *shadowVector = [MTIVector vectorWithFloat4:self.inputShadows];
    MTIVector *midtoneVector = [MTIVector vectorWithFloat4:self.inputMidtones];
    MTIVector *highlightVector = [MTIVector vectorWithFloat4:self.inputHighlights];

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"shadowsShift" : shadowVector,
                                          @"midtonesShift" : midtoneVector,
                                          @"highlightsShift" : highlightVector,
                                          @"preserveLuminosity" : @(self.inputPreserveLuminosity)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}
@end
