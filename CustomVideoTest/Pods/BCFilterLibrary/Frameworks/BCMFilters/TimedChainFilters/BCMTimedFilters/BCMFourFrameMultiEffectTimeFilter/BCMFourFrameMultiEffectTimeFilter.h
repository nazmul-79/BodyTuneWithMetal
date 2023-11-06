//
//  BCMFourFrameMultiEffectTimeFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/14/20.
//  Copyright © 2020 Brain Craft. All rights reserved.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMFourFrameMultiEffectTimeFilter : BCMTimeFilter

@property (nonatomic, copy) NSArray<BCMBaseFilter *> *inputFilterArray;
@property (nonatomic, copy) NSArray<NSNumber *> *inputFilterToggleArray;

- (instancetype)initWithFilterArray:(NSArray<BCMBaseFilter *> *)filterArray toggleArray:(NSArray<NSNumber *> *)toggleArray;

@end

NS_ASSUME_NONNULL_END
