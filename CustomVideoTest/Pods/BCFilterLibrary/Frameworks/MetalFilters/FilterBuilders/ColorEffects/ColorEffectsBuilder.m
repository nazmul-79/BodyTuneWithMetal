//
//  ColorEffectsBuilder.m
//  BCDazzCam
//
//  Created by Kazi Nayeem on 2/19/20.
//  Copyright © 2020 Brain Craft Ltd. All rights reserved.
//

#import "ColorEffectsBuilder.h"
#import "BlackAndWhiteFilterBuilder.h"

@implementation ColorEffectsBuilder

+ (instancetype)sharedInstance {
    static ColorEffectsBuilder *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[self.class alloc] init];
    });
    return sharedInstance;
}

- (NSArray<FilterBuilder *> *)childFilterGroups {
    return @[
        BlackAndWhiteFilterBuilder.sharedInstance
    ];
}

@end
