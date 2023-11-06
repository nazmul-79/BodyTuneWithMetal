//
//  TimedFilter.h
//  Camera
//
//  Created by Kazi Nayeem on 10/6/19.
//  Copyright © 2019 Brain Craft. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "FilterHelper.h"
#import "BCMTimeFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface TimeFilterPair : NSObject

@property(nonatomic) float time;
@property(nonatomic, strong) FilterWithDuration *filter;

+ (instancetype)withTime:(float)time filter:(FilterWithDuration *)filter;

@end

// TODO: Properly implement TimedFilter
@interface TimedFilter : BCMTimeFilter

@property (nonatomic, strong) NSArray<TimeFilterPair *> *inputFilterArray;

+ (instancetype) withFilterArray:(NSArray<TimeFilterPair *> *) inputFilters;

@end

NS_ASSUME_NONNULL_END
