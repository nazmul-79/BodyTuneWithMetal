//
//  NSDictionary+InputParameterParser.h
//  BCDazzCam
//
//  Created by Kazi Nayeem on 2/20/20.
//  Copyright © 2020 Brain Craft Ltd. All rights reserved.
//

#import <Foundation/Foundation.h>
@import MetalPetal;

NS_ASSUME_NONNULL_BEGIN

@interface NSDictionary (InputParameterParser)

- (float)getFloatForKey:(NSString *)key;

- (NSArray<NSNumber *> *)getNumberArrayForKey:(NSString *)key;

- (MTIColor)getMTIColorForKey:(NSString *)key;

- (simd_float4)getSimdFloat4ForKey:(NSString *)key;

- (simd_float3)getSimdFloat3ForKey:(NSString *)key;

@end

NS_ASSUME_NONNULL_END
