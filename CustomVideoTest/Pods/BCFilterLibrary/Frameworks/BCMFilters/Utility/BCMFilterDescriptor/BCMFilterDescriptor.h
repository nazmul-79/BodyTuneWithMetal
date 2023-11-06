//
//  BCMFilters.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 20/7/20.
//  Copyright © 2020 Brain Craft. All rights reserved.
//

#import "BCMBaseFilter.h"

@interface BCMFilterDescriptor : NSObject

@property (nonatomic, strong) BCMBaseFilter *filter;
@property (nonatomic, strong) NSNumber *duration;
@property (nonatomic, strong) NSNumber *activationTime;
@property (nonatomic) bool allowChain;

- (instancetype)initWithFilter:(BCMBaseFilter *)filter duration:(float)duration activationTime:(float)activationTime;

- (instancetype)initWithFilter:(BCMBaseFilter *)filter
                      duration:(float)duration
                activationTime:(float)activationTime
                    allowChain:(bool)allowChain;

@end
