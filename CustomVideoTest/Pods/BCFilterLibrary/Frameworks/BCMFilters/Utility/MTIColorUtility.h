//
//  MTIColorUtility.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/7/20.
//

#import <MetalPetal/MetalPetal.h>

NS_ASSUME_NONNULL_BEGIN

@interface MTIColorUtility : NSObject

+ (MTIColor)colorFromString:(NSString *)hexColor;

+ (NSString *)hexStringFromColor:(MTIColor)color;

@end

NS_ASSUME_NONNULL_END
