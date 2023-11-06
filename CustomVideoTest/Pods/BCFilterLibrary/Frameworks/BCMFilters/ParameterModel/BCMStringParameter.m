//
//  BCMStringParameter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/5/20.
//

#import "BCMStringParameter.h"

@implementation BCMStringParameter

- (BCMParameterType)parameterType
{
    return BCMParameterTypeString;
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
