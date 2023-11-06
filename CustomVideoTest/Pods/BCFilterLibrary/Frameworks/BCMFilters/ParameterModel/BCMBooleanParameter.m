//
//  BCMBooleanParameter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/5/20.
//

#import "BCMBooleanParameter.h"

@implementation BCMBooleanParameter

- (BCMParameterType)parameterType
{
    return BCMParameterTypeBoolean;
}

- (id)decode:(id)value withCoder:(id<BCMCoder>)coder
{
    return value;
}

- (id)encode:(id)value withCoder:(id<BCMCoder>)coder
{
    return value;
}

@end
