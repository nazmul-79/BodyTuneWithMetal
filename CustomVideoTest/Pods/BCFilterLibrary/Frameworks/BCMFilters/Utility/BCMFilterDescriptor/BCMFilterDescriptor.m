//
//  BCMFilterDescriptor.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 20/7/20.
//  Copyright © 2020 Brain Craft. All rights reserved.
//

#import "BCMFilterDescriptor.h"

@implementation BCMFilterDescriptor

- (instancetype)initWithFilter:(BCMBaseFilter *)filter duration:(float)duration activationTime:(float)activationTime
{
    self = [super init];
    if (self) {
        self.filter = filter;
        self.duration = @(duration);
        self.activationTime = @(activationTime);
        self.allowChain = true;
    }
    return self;
}

- (instancetype)initWithFilter:(BCMBaseFilter *)filter
                      duration:(float)duration
                activationTime:(float)activationTime
                    allowChain:(bool)allowChain
{
    self = [super init];
    if (self) {
        self.filter = filter;
        self.duration = @(duration);
        self.activationTime = @(activationTime);
        self.allowChain = allowChain;
    }
    return self;
}


@end
