//
//  BCMBaseChainFilter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 20/7/20.
//  Copyright © 2020 Brain Craft. All rights reserved.
//

#import "BCMFilterDescriptor.h"
#import "BCMFilters.h"
#import "BCMTimeFilter.h"


NS_ASSUME_NONNULL_BEGIN

@interface BCMBaseChainFilter : BCMTimeFilter

@property (nonatomic, strong) NSArray<BCMFilterDescriptor *> *inputFilters;

@property (nonatomic) float inputDuration;

- (instancetype)initWith:(NSArray<BCMFilterDescriptor *> *)filters andDuration:(float)duration;

- (instancetype)initWith:(NSArray<BCMFilterDescriptor *> *)filters;

@end

NS_ASSUME_NONNULL_END
