//
//  BCMNumberParameter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/23/20.
//

#import "BCMNumberParameter.h"
#import "BCMParameters.h"

@implementation BCMNumberParameter

- (BCMParameterType)parameterType
{
    return BCMParameterTypeNumber;
}

- (instancetype)initWithParameterName:(NSString *)name
{
    return [self initWithParameterName:name minValue:-1 maxValue:1 defaultValue:0];
}

- (instancetype)initWithParameterName:(NSString *)name
                             minValue:(float)minValue
                             maxValue:(float)maxValue
                         defaultValue:(float)defaultValue
{
    self = [super initWithParameterName:name];
    if (self) {
        self.defaultValue = defaultValue;
        self.minimumValue = minValue;
        self.maximumValue = maxValue;
    }
    return self;
}

- (nonnull id)decode:(nonnull id)value withCoder:(nonnull id<BCMCoder>)coder
{
    return value;
}

- (nonnull id)encode:(nonnull id)value withCoder:(nonnull id<BCMCoder>)coder
{
    return value;
}

@end
