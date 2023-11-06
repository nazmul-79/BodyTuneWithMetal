//
//  BCMSimpleHSVFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 8/8/22.
//

#import "BCMSimpleHSVFilter.h"
#import "FilterHelper.h"

const float HSV_HUE_SHIFT_MAX = 0.1;

@implementation BCMSimpleHSVFilter {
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
    return @"Simple HSV Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *index = [[BCMNumberParameter alloc] initWithParameterName:@"inputSelectedColorIndex"];
    index.minimumValue = 0;
    index.maximumValue = 7;

    BCMNumberParameter *hue = [[BCMNumberParameter alloc] initWithParameterName:@"inputHue"];
    hue.minimumValue = -1;
    hue.defaultValue = 0;
    hue.maximumValue = 1.0;

    BCMNumberParameter *saturation = [[BCMNumberParameter alloc] initWithParameterName:@"inputSaturation"];
    saturation.minimumValue = 0.0;
    saturation.defaultValue = 1.0;
    saturation.maximumValue = 2.0;

    BCMNumberParameter *lightness = [[BCMNumberParameter alloc] initWithParameterName:@"inputLightness"];
    lightness.minimumValue = 0.0;
    lightness.defaultValue = 1.0;
    lightness.maximumValue = 2.0;

    return @[ index, hue, saturation, lightness ];
}

- (UIColor *)colorWithR:(int)r G:(int)g B:(int)b
{
    return [UIColor colorWithRed:(float)r / 255.0 green:(float)g / 255.0 blue:(float)b / 255.0 alpha:1];
}

- (void)initializeColors
{
    NSMutableArray<UIColor *> *colorArray = [[NSMutableArray alloc] init];

    // red
    [colorArray addObject:[self colorWithR:255 G:0 B:0]];
    // orange
    [colorArray addObject:[self colorWithR:255 G:191 B:0]];
    // yellow
    [colorArray addObject:[self colorWithR:128 G:255 B:0]];
    // green
    [colorArray addObject:[self colorWithR:0 G:255 B:64]];
    // aqua
    [colorArray addObject:[self colorWithR:0 G:255 B:255]];
    // blue
    [colorArray addObject:[self colorWithR:0 G:64 B:255]];
    // purple
    [colorArray addObject:[self colorWithR:128 G:0 B:255]];
    // magenta
    [colorArray addObject:[self colorWithR:255 G:0 B:191]];
    colors = [NSArray arrayWithArray:colorArray];
    hueArray = @[ @0, @0.125, @0.25, @0.375, @0.5, @0.625, @0.75, @0.875 ];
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
    self.inputSelectedColorIndex = 0;
    self.inputHue = 0.1;
    self.inputSaturation = 1.0;
    self.inputLightness = 1.0;
    [self initializeColors];
    [self initializeDefaultColorShifts];
}

- (MTIVector *)convertCIVector:(CIVector *)cvec
{
    simd_float3 simdVector = {cvec.X, cvec.Y, cvec.Z};
    return [MTIVector vectorWithFloat3:simdVector];
}

- (void)updateShift:(CIVector *)shift forIndex:(NSInteger)index
{
    NSMutableArray *mutArray = [colorShifts mutableCopy];
    mutArray[index] = shift;
    colorShifts = [NSArray arrayWithArray:mutArray];
}

- (MTIImage *)outputImage
{
    float hue = _inputHue * HSV_HUE_SHIFT_MAX;
    float sat = _inputSaturation;
    float lum = _inputLightness;

    CIVector *hueVector = [CIVector vectorWithX:hue Y:sat Z:lum];
    [self updateShift:hueVector forIndex:_inputSelectedColorIndex];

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
