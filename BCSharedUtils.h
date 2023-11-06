//
//  BCFilterLibUtils.h
//  BCFilterLibraryDemo
//
//  Created by BCL Device 8 on 21/3/23.
//  Copyright © 2023 BrainCraft. All rights reserved.
//

#import <Foundation/Foundation.h>
@import BCFilterLibrary;

NS_ASSUME_NONNULL_BEGIN

@interface BCSharedUtils : NSObject

@property (nonatomic) MTIContext *mtiContext;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

+ (instancetype)sharedInstance;
- (BCMBaseFilter *)getFilterForName:(NSString *)filterPistName;
- (UIColor *)colorWithHexString:(NSString *)hexString;
- (BOOL)isBlendModeEnum:(BCMEnumParameter *)enumParam value:(NSString *)value;
- (NSString *)getUniqueID;

@end

NS_ASSUME_NONNULL_END
