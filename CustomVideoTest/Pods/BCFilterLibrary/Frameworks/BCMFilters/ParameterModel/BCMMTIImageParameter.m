//
//  BCMMTIImageParameter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/20/20.
//

#import "BCMMTIImageParameter.h"

@implementation BCMMTIImageParameter

- (BCMParameterType)parameterType
{
    return BCMParameterTypeMTIImage;
}

- (id)encode:(id)value withCoder:(id<BCMCoder>)coder
{
    return nil;
}

- (id)decode:(id)value withCoder:(id<BCMCoder>)coder
{
    return nil;
}

@end
