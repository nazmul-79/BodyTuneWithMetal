//
//  FilterBuilder.h
//  BCDazzCam
//
//  Created by Kazi Nayeem on 2/19/20.
//  Copyright © 2020 Brain Craft Ltd. All rights reserved.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@class FilterBuilder;

@protocol FilterBuilderProtocol <NSObject>

@property (nonatomic, readonly) NSArray<NSString *> *childFilters;
@property (nonatomic, readonly) NSArray<FilterBuilder *> *childFilterGroups;

- (instancetype)init NS_UNAVAILABLE;
- (instancetype)new NS_UNAVAILABLE;

+ (instancetype)sharedInstance;

- (BCMBaseFilter *)buildFilterWithName:(NSString *)name inputParameters:(nullable NSDictionary <NSString *, id>*)inputParameters;

@end

@interface FilterBuilder : NSObject <FilterBuilderProtocol>

@property (nonatomic, readonly) NSArray<NSString *> *supportedEffects;

- (BCMBaseFilter *)getFilterWithName:(NSString *)name inputParameters:(nullable NSDictionary <NSString *, id>*)inputParameters;

@end

NS_ASSUME_NONNULL_END
