//
//  BCMMTIVectorParameter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 21/1/21.
//

#import "BCMMTIVectorParameter.h"
#import "MTIVector.h"
#import <UIKit/UIKit.h>

@implementation BCMMTIVectorParameter

- (BCMParameterType)parameterType
{
    return BCMParameterTypeMTIVector;
}

- (id)decode:(id)value withCoder:(id<BCMCoder>)coder
{
    CGPoint point = CGPointFromString((NSString *)value);
    return [MTIVector vectorWithCGPoint:point];
}

- (id)encode:(id)value withCoder:(id<BCMCoder>)coder
{
    CGPoint point = ((MTIVector *)value).CGPointValue;
    return NSStringFromCGPoint(point);
}

@end
