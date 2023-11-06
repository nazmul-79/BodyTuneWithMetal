//
//  BCMFilterParameter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/19/20.
//

#import "BCMFilterParameter.h"
#import "BCMBaseFilter.h"

@implementation BCMFilterParameter

- (BCMParameterType)parameterType
{
    return BCMParameterTypeFilter;
}

- (id)decode:(id)value withCoder:(id<BCMCoder>)coder
{
    BCMBaseFilter *filter = [BCMBaseFilter filterWithEncodedValue:value withCoder:coder];
    return filter;
}

- (id)encode:(id)value withCoder:(id<BCMCoder>)coder
{
    if (value == nil) {
        return nil;
    }
    BCMBaseFilter *filter = value;
    id encoded = [filter encodeWithCoder:coder];
    return encoded;
}

@end
