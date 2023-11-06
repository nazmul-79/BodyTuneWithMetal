//
//  BCMCGRectParameter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/5/20.
//

#import "BCMCGRectParameter.h"
#import <UIKit/UIKit.h>

@implementation BCMCGRectParameter

- (BCMParameterType)parameterType
{
    return BCMParameterTypeCGRect;
}

- (nonnull id)decode:(nonnull id)value withCoder:(nonnull id<BCMCoder>)coder
{
    CGRect rect = CGRectFromString((NSString *)value);
    return [NSValue valueWithCGRect:rect];
}

- (nonnull id)encode:(nonnull id)value withCoder:(nonnull id<BCMCoder>)coder
{
    CGRect rect = ((NSValue *)value).CGRectValue;
    return NSStringFromCGRect(rect);
}

@end
