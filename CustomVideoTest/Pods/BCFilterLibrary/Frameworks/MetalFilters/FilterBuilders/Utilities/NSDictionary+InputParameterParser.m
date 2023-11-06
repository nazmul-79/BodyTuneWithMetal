//
//  NSDictionary+InputParameterParser.m
//  BCDazzCam
//
//  Created by Kazi Nayeem on 2/20/20.
//  Copyright © 2020 Brain Craft Ltd. All rights reserved.
//

#import "NSDictionary+InputParameterParser.h"

@implementation NSDictionary (InputParameterParser)

- (float)getFloatForKey:(NSString *)key; {
    NSNumber *number = self[key];
    return number.floatValue;
}

- (NSArray<NSNumber *> *)getNumberArrayForKey:(NSString *)key {
    NSArray *array = self[key];
    return array;

}

- (MTIColor)getMTIColorForKey:(NSString *)key {
    NSArray<NSNumber *> *colorArray = [self getNumberArrayForKey:key];
    return MTIColorMake(colorArray[0].floatValue, colorArray[1].floatValue, colorArray[2].floatValue, colorArray[3].floatValue);
}

- (simd_float4)getSimdFloat4ForKey:(NSString *)key {
    NSArray<NSNumber *> *values = [self getNumberArrayForKey:key];
    return (simd_float4){values[0].floatValue,values[1].floatValue,values[2].floatValue,values[3].floatValue};
}

- (simd_float3)getSimdFloat3ForKey:(NSString *)key {
    NSArray<NSNumber *> *values = [self getNumberArrayForKey:key];
    return (simd_float3){values[0].floatValue,values[1].floatValue,values[2].floatValue};
}

@end
