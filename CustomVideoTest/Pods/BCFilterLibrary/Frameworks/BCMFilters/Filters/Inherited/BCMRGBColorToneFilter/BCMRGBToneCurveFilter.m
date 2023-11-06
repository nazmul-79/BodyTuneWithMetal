//
//  BCMRGBColorToneFilter.m
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 21/9/22.
//

#import "BCMRGBToneCurveFilter.h"

@implementation BCMRGBToneCurveFilter {
    MTIRGBToneCurveFilter *inheritedFilter;
}

- (NSString *)filterName
{
    return @"RGB ColorTone Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *number = [[BCMNumberParameter alloc] initWithParameterName:@"item"];
    number.minimumValue = 0;
    number.maximumValue = 1;

    BCMArrayParameter *red = [[BCMArrayParameter alloc] initWithParameterName:@"inputRedControlPoints" itemType:number];
    red.minimumNumberOfItem = 5;
    red.maximumNumberOfItem = 5;

    BCMArrayParameter *green = [[BCMArrayParameter alloc] initWithParameterName:@"inputGreenControlPoints" itemType:number];
    green.minimumNumberOfItem = 5;
    green.maximumNumberOfItem = 5;

    BCMArrayParameter *blue = [[BCMArrayParameter alloc] initWithParameterName:@"inputBlueControlPoints" itemType:number];
    blue.minimumNumberOfItem = 5;
    blue.maximumNumberOfItem = 5;

    BCMArrayParameter *rgb = [[BCMArrayParameter alloc] initWithParameterName:@"inputRGBCompositeControlPoints" itemType:number];
    rgb.minimumNumberOfItem = 5;
    rgb.maximumNumberOfItem = 5;

    BCMNumberParameter *inten = [[BCMNumberParameter alloc] initWithParameterName:@"inputIntensity"];
    inten.minimumValue = 0;
    inten.maximumValue = 1;

    return @[ red, green, blue, rgb, inten ];
}

- (NSArray *)fromPlaintoMTVectorArray:(NSArray *)arr
{
    NSMutableArray *retArray = [[NSMutableArray alloc] init];
    for (int i = 0; i < arr.count; i += 2) {
        [retArray addObject:[MTIVector vectorWithX:[arr[i] floatValue] Y:[arr[i + 1] floatValue]]];
    }
    return retArray;
}

- (NSArray *)fromMTVectorArrayToPlainArray:(NSArray<MTIVector *> *)arr
{
    NSMutableArray *ret = [[NSMutableArray alloc] init];
    for (int i = 0; i < arr.count; i++) {
        CGPoint pt = [arr[i] CGPointValue];
        [ret addObject:@(pt.x)];
        [ret addObject:@(pt.y)];
    }
    return ret;
}

- (void)setValue:(id)value forKey:(NSString *)key
{
    [super setValue:value forKey:key];
    if ([key isEqualToString:@"inputRedControlPoints"]) {
        NSArray *ptarray = ((NSArray *)value);
        self.inputRedControlPoints = [self fromPlaintoMTVectorArray:ptarray];
        return;
    }
    if ([key isEqualToString:@"inputGreenControlPoints"]) {
        NSArray *ptarray = ((NSArray *)value);
        self.inputGreenControlPoints = [self fromPlaintoMTVectorArray:ptarray];
        return;
    }
    if ([key isEqualToString:@"inputBlueControlPoints"]) {
        NSArray *ptarray = ((NSArray *)value);
        self.inputBlueControlPoints = [self fromPlaintoMTVectorArray:ptarray];
        return;
    }
    if ([key isEqualToString:@"inputRGBCompositeControlPoints"]) {
        NSArray *ptarray = ((NSArray *)value);
        self.inputRGBCompositeControlPoints = [self fromPlaintoMTVectorArray:ptarray];
        return;
    }
    if ([key isEqualToString:@"inputIntensity"]) {
        self.inputIntensity = [value floatValue];
        return;
    }
}

- (id)valueForKey:(NSString *)key
{
    if ([key isEqualToString:@"inputRedControlPoints"]) {
        return [self fromMTVectorArrayToPlainArray:_inputRedControlPoints];
    }
    if ([key isEqualToString:@"inputGreenControlPoints"]) {
        return [self fromMTVectorArrayToPlainArray:_inputGreenControlPoints];
    }
    if ([key isEqualToString:@"inputBlueControlPoints"]) {
        return [self fromMTVectorArrayToPlainArray:_inputBlueControlPoints];
    }
    if ([key isEqualToString:@"inputRGBCompositeControlPoints"]) {
        return [self fromMTVectorArrayToPlainArray:_inputRGBCompositeControlPoints];
    }
    if ([key isEqualToString:@"inputIntensity"]) {
        return @(self.inputIntensity);
    }
    return [super valueForKey:key];
}

- (void)setDefaults
{
    [super setDefaults];
    inheritedFilter = [[MTIRGBToneCurveFilter alloc] init];
    self.inputIntensity = 1.0;
    NSMutableArray *array = [[NSMutableArray alloc] init];
    NSArray *points = @[ @0, @0.25, @0.5, @0.75, @1 ];
    for (int i = 0; i < 5; i++) {
        simd_float2 pt = (simd_float2){[points[i] floatValue], [points[i] floatValue]};
        MTIVector *vpt = [MTIVector vectorWithFloat2:pt];
        [array addObject:vpt];
    }
    self.inputRedControlPoints = [array mutableCopy];
    self.inputGreenControlPoints = [array mutableCopy];
    self.inputBlueControlPoints = [array mutableCopy];
    self.inputRGBCompositeControlPoints = [array mutableCopy];
}

- (MTIImage *)outputImage
{
    inheritedFilter.inputImage = self.inputImage;

    inheritedFilter.redControlPoints = self.inputRedControlPoints;
    inheritedFilter.greenControlPoints = self.inputGreenControlPoints;
    inheritedFilter.blueControlPoints = self.inputBlueControlPoints;
    inheritedFilter.RGBCompositeControlPoints = self.inputRGBCompositeControlPoints;
    inheritedFilter.intensity = self.inputIntensity;

    return inheritedFilter.outputImage;
}

@end
