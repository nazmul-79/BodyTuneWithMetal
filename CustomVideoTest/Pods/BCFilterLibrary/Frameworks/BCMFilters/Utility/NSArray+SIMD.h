//
//  NSArray+SIMD.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 9/6/20.
//

#import <Foundation/Foundation.h>
#import <MetalPetal/MetalPetal.h>
#import <simd/simd.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSArray (SIMD)

+ (NSArray *)arrayWithSIMDFloat4:(simd_float4)value;
- (simd_float4)float4Value;

+ (NSArray *)arrayWithSIMDFloat3:(simd_float3)value;
- (simd_float3)float3Value;

+ (NSArray *)arrayWithSIMDInt3:(simd_int3)value;
- (simd_int3)int3Value;

+ (NSArray *)arrayWithMTIColorMatrix:(MTIColorMatrix)colorMatrix;
- (MTIColorMatrix)colorMatrix;

@end

NS_ASSUME_NONNULL_END
