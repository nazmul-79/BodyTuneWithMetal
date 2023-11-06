//
//  NSArray+SIMD.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 9/6/20.
//

#import "NSArray+SIMD.h"

@implementation NSArray (SIMD)

+ (NSArray *)arrayWithSIMDFloat4:(simd_float4)value
{
    return @[
        [NSNumber numberWithFloat:value[0]],
        [NSNumber numberWithFloat:value[1]],
        [NSNumber numberWithFloat:value[2]],
        [NSNumber numberWithFloat:value[3]]
    ];
}

- (simd_float4)float4Value
{
    simd_float4 value = {0};
    if (self.count == 4 && [self[0] isKindOfClass:[NSNumber class]]) {
        NSArray<NSNumber *> *array = self;
        value = (simd_float4){
            array[0].floatValue,
            array[1].floatValue,
            array[2].floatValue,
            array[3].floatValue,
        };
    } else {
        NSAssert(NO, @"Cannot get a simd_float4 value from %@", self);
    }
    return value;
}

+ (NSArray *)arrayWithSIMDFloat3:(simd_float3)value
{
    return @[
        [NSNumber numberWithFloat:value[0]],
        [NSNumber numberWithFloat:value[1]],
        [NSNumber numberWithFloat:value[2]]
    ];
}

- (simd_float3)float3Value
{
    simd_float3 value = {0};
    if (self.count == 3 && [self[0] isKindOfClass:[NSNumber class]]) {
        NSArray<NSNumber *> *array = self;
        value = (simd_float3){
            array[0].floatValue,
            array[1].floatValue,
            array[2].floatValue};
    } else {
        NSAssert(NO, @"Cannot get a simd_float3 value from %@", self);
    }
    return value;
}

+ (NSArray *)arrayWithSIMDInt3:(simd_int3)value
{
    return @[
        [NSNumber numberWithInt:value[0]],
        [NSNumber numberWithInt:value[1]],
        [NSNumber numberWithInt:value[2]]
    ];
}

- (simd_int3)int3Value
{
    simd_int3 value = {0};
    if (self.count == 3 && [self[0] isKindOfClass:[NSNumber class]]) {
        NSArray<NSNumber *> *array = self;
        value = (simd_int3){
            array[0].intValue,
            array[1].intValue,
            array[2].intValue};
    } else {
        NSAssert(NO, @"Cannot get a simd_float3 value from %@", self);
    }
    return value;
}

+ (NSArray *)arrayWithMTIColorMatrix:(MTIColorMatrix)colorMatrix
{
    return @[
        [NSArray arrayWithSIMDFloat4:colorMatrix.matrix.columns[0]],
        [NSArray arrayWithSIMDFloat4:colorMatrix.matrix.columns[1]],
        [NSArray arrayWithSIMDFloat4:colorMatrix.matrix.columns[2]],
        [NSArray arrayWithSIMDFloat4:colorMatrix.matrix.columns[3]],
        [NSArray arrayWithSIMDFloat4:colorMatrix.bias]
    ];
}
- (MTIColorMatrix)colorMatrix
{
    NSArray<NSArray *> *array = self;
    MTIColorMatrix matrix;
    matrix.matrix.columns[0] = array[0].float4Value;
    matrix.matrix.columns[1] = array[1].float4Value;
    matrix.matrix.columns[2] = array[2].float4Value;
    matrix.matrix.columns[3] = array[3].float4Value;
    matrix.bias = array[4].float4Value;
    return matrix;
}

@end
