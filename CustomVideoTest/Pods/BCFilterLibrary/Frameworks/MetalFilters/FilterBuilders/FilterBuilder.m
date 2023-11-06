//
//  FilterBuilder.m
//  BCDazzCam
//
//  Created by Kazi Nayeem on 2/19/20.
//  Copyright © 2020 Brain Craft Ltd. All rights reserved.
//

#import "FilterBuilder.h"

@implementation FilterBuilder

+ (instancetype)sharedInstance {
    static FilterBuilder *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[self.class alloc] init];
    });
    return sharedInstance;
}

- (NSArray<NSString *> *)childFilters {
    return @[];
}

- (NSArray<FilterBuilder *> *)childFilterGroups {
    return @[];
}

- (BCMBaseFilter *)buildFilterWithName:(NSString *)name inputParameters:(nullable NSDictionary<NSString *,id> *)inputParameters {
    NSLog(@"%@  didn't implement bulilder for name %@", NSStringFromClass([self class]), name);
    return nil;
}

- (NSArray<NSString *> *)supportedEffects {
    NSMutableArray<NSString *> *effectList = [[NSMutableArray alloc] init];
    [effectList addObjectsFromArray:self.childFilters];
    NSArray<FilterBuilder *> *filterGroup = self.childFilterGroups;
    for(int i = 0; i < filterGroup.count; i++) {
        [effectList addObjectsFromArray:filterGroup[i].supportedEffects];
    }
    return effectList;
}

- (BCMBaseFilter *)getFilterWithName:(NSString *)name inputParameters:(nullable NSDictionary<NSString *,id> *)inputParameters {
//    NSLog(@"- (MTIUnaryImageRenderingFilter *)getFilterWithName:(NSString *)%@ class %@", name, NSStringFromClass([self class]));
    NSArray<FilterBuilder *> *filterGroup = self.childFilterGroups;
    for(int i = 0; i < filterGroup.count; i++) {
        if ([self findInAarray:filterGroup[i].supportedEffects string:name]) {
            return [filterGroup[i] getFilterWithName:name inputParameters:inputParameters];
        };
    }
    return [self buildFilterWithName:name inputParameters:inputParameters];
}

- (BOOL)findInAarray:(NSArray<NSString *> *)array string:(NSString *)string {
    for (int i = 0; i < array.count; i++) {
        if ([string isEqualToString:array[i]]) {
            return YES;
        }
    }
    return NO;
}

@end
