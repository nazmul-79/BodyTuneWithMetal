//
//  MultibandHSVFilter.m
//
//

#import "BCMHSVBlurBandFilter.h"
#import "FilterHelper.h"
#import <CoreImage/CoreImage.h>
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

const float HUE_SHIFT_MAX = 0.1;

@implementation BCMHSVBlurBandFilter {
    NSArray<UIColor *> *colors;
    NSArray<NSNumber *> *hueArray;
    NSArray<CIVector *> *colorShifts;
}


+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_mhsv";
}

- (NSString *)filterName
{
    return @"HSL Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMStringParameter *strParameter = [[BCMStringParameter alloc] initWithParameterName:@"strParameter"];
    BCMNumberParameter *numParameter = [[BCMNumberParameter alloc] initWithParameterName:@"numParameter"];


    BCMDictionaryParameter *dictParameter = [[BCMDictionaryParameter alloc] initWithParameterName:@"inputColorShiftInfo" andKeyType:strParameter andValueType:numParameter];

    BCMArrayParameter *colorShiftInfoList = [[BCMArrayParameter alloc] initWithParameterName:@"inputColorShiftInfoList" itemType:dictParameter];
    colorShiftInfoList.minimumNumberOfItem = 1;
    colorShiftInfoList.maximumNumberOfItem = 100;
    return @[ colorShiftInfoList ];
}

- (UIColor *)colorWithR:(int)r G:(int)g B:(int)b
{
    return [UIColor colorWithRed:(float)r / 255.0 green:(float)g / 255.0 blue:(float)b / 255.0 alpha:1];
}

- (void)initializeColors
{
    NSMutableArray<UIColor *> *colorArray = [[NSMutableArray alloc] init];
    // red
    [colorArray addObject:[self colorWithR:234 G:51 B:35]];
    // orange
    [colorArray addObject:[self colorWithR:253 G:153 B:0]];
    // yellow
    [colorArray addObject:[self colorWithR:220 G:230 B:74]];
    // green
    [colorArray addObject:[self colorWithR:101 G:206 B:86]];
    // aqua
    [colorArray addObject:[self colorWithR:102 G:216 B:227]];
    // blue
    [colorArray addObject:[self colorWithR:45 G:106 B:246]];
    // purple
    [colorArray addObject:[self colorWithR:152 G:63 B:246]];
    // magenta
    [colorArray addObject:[self colorWithR:211 G:45 B:211]];
    colors = [NSArray arrayWithArray:colorArray];

    NSMutableArray *hueList = [[NSMutableArray alloc] initWithCapacity:colors.count];
    for (int index = 0; index < colors.count; index++) {
        CGFloat hue;
        [colors[index] getHue:&hue saturation:nil brightness:nil alpha:nil];
        [hueList addObject:[NSNumber numberWithFloat:hue]];
    }
    hueArray = [NSArray arrayWithArray:hueList];

    //    hueArray = @[ @0, @0.125, @0.25, @0.375, @0.5, @0.625, @0.75, @0.875 ];
}

- (void)initializeDefaultColorShifts
{
    // set the color shifts to defaults
    NSMutableArray<CIVector *> *initialColorShifts = [[NSMutableArray alloc] init];
    for (int index = 0; index < colors.count; index++) {
        initialColorShifts[index] = [CIVector vectorWithX:0 Y:1 Z:1];
    }
    colorShifts = [NSMutableArray arrayWithArray:initialColorShifts];
}

- (void)setDefaults
{
    [super setDefaults];
    [self initializeColors];
    [self initializeDefaultColorShifts];
}

- (void)setInputColorShiftInfoList:(NSArray<NSDictionary *> *)inputColorShiftInfoList
{
    NSMutableArray *copyArray = [[NSMutableArray alloc] init];
    for (NSDictionary *item in inputColorShiftInfoList) {
        NSDictionary *newItem = [item copy];
        [copyArray addObject:newItem];
    }
    _inputColorShiftInfoList = copyArray;
    [self updateColorShifts];
}

- (void)updateColorShifts
{
    for (int i = 0; i < _inputColorShiftInfoList.count; i++) {
        NSDictionary *dict = [_inputColorShiftInfoList objectAtIndex:i];
        float hue = ([[dict objectForKey:@"inputHue"] floatValue] - 0.5) * 2 * HUE_SHIFT_MAX;
        float sat = [[dict objectForKey:@"inputSaturation"] floatValue] * 2;
        float lum = [[dict objectForKey:@"inputLuminous"] floatValue] * 2;

        CIVector *newVector = [CIVector vectorWithX:hue Y:sat Z:lum];
        [self updateShift:newVector forIndex:i];
    }
}

- (void)updateShift:(CIVector *)shift forIndex:(NSInteger)index
{
    NSMutableArray *mutArray = [colorShifts mutableCopy];
    mutArray[index] = shift;
    colorShifts = [NSArray arrayWithArray:mutArray];
}

- (MTIVector *)convertCIVector:(CIVector *)cvec
{
    simd_float3 simdVector = {cvec.X, cvec.Y, cvec.Z};
    return [MTIVector vectorWithFloat3:simdVector];
}

- (MTIImage *)outputImage
{

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"red" : hueArray[0],
                                          @"orange" : hueArray[1],
                                          @"yellow" : hueArray[2],
                                          @"green" : hueArray[3],
                                          @"aqua" : hueArray[4],
                                          @"blue" : hueArray[5],
                                          @"purple" : hueArray[6],
                                          @"magenta" : hueArray[7],

                                          @"redShift" : [self convertCIVector:colorShifts[0]],
                                          @"orangeShift" : [self convertCIVector:colorShifts[1]],
                                          @"yellowShift" : [self convertCIVector:colorShifts[2]],
                                          @"greenShift" : [self convertCIVector:colorShifts[3]],
                                          @"aquaShift" : [self convertCIVector:colorShifts[4]],
                                          @"blueShift" : [self convertCIVector:colorShifts[5]],
                                          @"purpleShift" : [self convertCIVector:colorShifts[6]],
                                          @"magentaShift" : [self convertCIVector:colorShifts[7]],
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}


@end
