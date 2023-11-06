//
//  BCMParameterModel.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/23/20.
//  Copyright © 2020 kazi-nayeem. All rights reserved.
//

#import "BCMParameterModel.h"

@interface BCMParameterModel ()

@property (nonatomic, strong) NSString *parameterName;

@end


@implementation BCMParameterModel

- (BCMParameterType)parameterType
{
    NSAssert(false, @"Model can't be without type");
    return BCMParameterTypeUnknown;
}

- (instancetype)initWithParameterName:(NSString *)name
{
    self = [super init];
    if (self) {
        self.parameterName = name;
    }
    return self;
}

- (id)decode:(id)value withCoder:(id<BCMCoder>)coder
{
    NSAssert(false, @"Model didn't implement decoder");
    return value;
}

- (id)encode:(id)value withCoder:(nonnull id<BCMCoder>)coder
{
    NSAssert(false, @"Model didn't implement encoder");
    return value;
}

@end
