//
//  BCMTLGrayScaleFilter.m
//  AwesomeFilters
//
//  Created by Rafik Farhad on 21/6/20.
//  Copyright © 2020 BrainCraftApps. All rights reserved.
//

#import "BCMFilters.h"

@implementation BCMGrayScaleFilter

- (NSString *)filterName
{
    return @"Gray Scale Filter";
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputGrayTransform = MTIGrayColorTransformDefault;
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *number = [[BCMNumberParameter alloc] initWithParameterName:@"item"];
    number.minimumValue = 0;
    number.maximumValue = 1;

    BCMArrayParameter *grayTransfrom = [[BCMArrayParameter alloc] initWithParameterName:@"inputGrayTransform" itemType:number];
    grayTransfrom.minimumNumberOfItem = 3;
    grayTransfrom.maximumNumberOfItem = 3;

    return @[ grayTransfrom ];
}

- (void)setValue:(id)value forKey:(NSString *)key
{
    if ([key isEqualToString:@"inputGrayTransform"]) {
        NSArray<NSNumber *> *inputGrayTransformArraySIMD3 = value;
        NSAssert(inputGrayTransformArraySIMD3.count == 3, @"inputGrayTransformArray must have 3 float items");
        self.inputGrayTransform = (simd_float3){
            inputGrayTransformArraySIMD3[0].floatValue,
            inputGrayTransformArraySIMD3[1].floatValue,
            inputGrayTransformArraySIMD3[2].floatValue};
        return;
    }
    [super setValue:value forKey:key];
}

- (id)valueForKey:(NSString *)key
{
    if ([key isEqualToString:@"inputGrayTransform"]) {
        NSArray<NSNumber *> *inputGrayTransformArraySIMD3 = @[
            @(self.inputGrayTransform.r),
            @(self.inputGrayTransform.g),
            @(self.inputGrayTransform.b)
        ];
        return inputGrayTransformArraySIMD3;
    }
    return [super valueForKey:key];
}

- (MTIImage *)outputImage
{
    MTIColorMatrixFilter *colorFilter = [[MTIColorMatrixFilter alloc] init];
    colorFilter.inputImage = self.inputImage;
    colorFilter.colorMatrix = MTIColorMatrixMakeWithSaturation(0, self.inputGrayTransform);
    return colorFilter.outputImage;
}

@end
