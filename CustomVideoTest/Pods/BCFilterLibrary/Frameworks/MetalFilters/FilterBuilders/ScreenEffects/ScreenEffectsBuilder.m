//
//  ScreenEffects.m
//  OldCameraApp
//
//  Created by Farhad on 19/2/20.
//  Copyright © 2020 Brain Craft Ltd. All rights reserved.
//

#import "ScreenEffectsBuilder.h"
#import "BCMFilters.h"


#define CRT_WARP @"CRTWarp"
#define FISH_EYE_LENS @"FishEyeLens"
#define SOLID_COLOR_BLEND_GREEN @"SolidColorGreen"
#define SOLID_COLOR_BLEND_RED @"SolidColorRed"
#define SOLID_COLOR_BLEND_BLUE @"SolidColorBlue"
#define SOLID_COLOR_BLEND_YELLOW @"SolidColorYellow"

@implementation ScreenEffectsBuilder

+ (instancetype)sharedInstance {
    static ScreenEffectsBuilder *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[self.class alloc] init];
    });
    return sharedInstance;
}

- (NSArray<NSString *> *)childFilters {
    return @[
            CRT_WARP,
            FISH_EYE_LENS,
            SOLID_COLOR_BLEND_GREEN,
            SOLID_COLOR_BLEND_RED,
            SOLID_COLOR_BLEND_BLUE,
            SOLID_COLOR_BLEND_YELLOW,
    ];
}

- (BCMBaseFilter *)buildFilterWithName:(NSString *)name inputParameters:(nullable NSDictionary<NSString *,id> *)inputParameters {
    if ([name isEqualToString:CRT_WARP]) {
        return [self getCRTWarpEffect];
    } else if ([name isEqualToString:FISH_EYE_LENS]) {
        return [self getFishEyeLensEffect];
    } else if ([name isEqualToString:SOLID_COLOR_BLEND_GREEN]) {
        return [self getColorTouchWithColor:MTIColorMake(28 / 255.f, 176 / 255.f, 143 / 255.f, 1)];
    } else if ([name isEqualToString:SOLID_COLOR_BLEND_RED]) {
        return [self getColorTouchWithColor:MTIColorMake(162 / 255.f, 55 / 255.f, 58 / 255.f, 1)];
    } else if ([name isEqualToString:SOLID_COLOR_BLEND_BLUE]) {
        return [self getColorTouchWithColor:MTIColorMake(23 / 255.f, 243 / 255.f, 266 / 255.f, 1)];
    } else if ([name isEqualToString:SOLID_COLOR_BLEND_YELLOW]) {
        return [self getColorTouchWithColor:MTIColorMake(176 / 255.f, 157 / 255.f, 50 / 255.f, 1)];
    }
    return [super buildFilterWithName:name inputParameters:nil];
}

- (BCMBaseFilter *)getCRTWarpEffect {
    BCMCrtWrapFilter *crtWrap = [[BCMCrtWrapFilter alloc] init];
    [crtWrap setRoundness:CGPointMake(4.1, 4.1)];
    return crtWrap;
}

- (BCMBaseFilter *)getFishEyeLensEffect {
    BCMSimpleFishEyeFilter *simpleFishEyeFilter = [[BCMSimpleFishEyeFilter alloc] init];
    simpleFishEyeFilter.sphereRadius = .25;
    return simpleFishEyeFilter;
}

- (BCMBaseFilter *)getColorTouchWithColor:(MTIColor)mtiColor {
    BCMSolidColorBlendFilter *solidColorBlendFilter = [[BCMSolidColorBlendFilter alloc] initWithColor:mtiColor blendMode:MTIBlendModeMultiply];
    return solidColorBlendFilter;
}

@end
