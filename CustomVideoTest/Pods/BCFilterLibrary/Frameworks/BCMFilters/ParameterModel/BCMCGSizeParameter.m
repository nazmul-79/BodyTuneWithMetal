//
//  BCMCGSizeParameter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/5/20.
//

#import "BCMCGSizeParameter.h"
#import <UIKit/UIKit.h>

@implementation BCMCGSizeParameter

- (BCMParameterType)parameterType
{
    return BCMParameterTypeCGSize;
}

- (instancetype)initWithParameterName:(NSString *)name
{
    self = [super initWithParameterName:name];
    self.minWidth = 0;
    self.minHeight = 0;
    self.maxWidth = 100;
    self.maxHeight = 100;
    return self;
}

- (nonnull id)decode:(nonnull id)value withCoder:(nonnull id<BCMCoder>)coder
{
    CGSize size = CGSizeFromString((NSString *)value);
    return [NSValue valueWithCGSize:size];
}

- (nonnull id)encode:(nonnull id)value withCoder:(nonnull id<BCMCoder>)coder
{
    CGSize size = ((NSValue *)value).CGSizeValue;
    return NSStringFromCGSize(size);
}

@end
