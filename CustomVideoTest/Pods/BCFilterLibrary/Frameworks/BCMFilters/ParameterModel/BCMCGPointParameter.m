//
//  BCMCGPointParameter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/23/20.
//

#import "BCMCGPointParameter.h"
#import <UIKit/UIKit.h>

@implementation BCMCGPointParameter

- (BCMParameterType)parameterType
{
    return BCMParameterTypeCGPoint;
}

- (instancetype)initWithParameterName:(NSString *)name
{
    self = [super initWithParameterName:name];
    self.maxX = 10;
    self.minX = -10;
    self.maxY = 10;
    self.minY = -10;
    return self;
}

-(instancetype)initWithParameterName:(NSString *)name
                                minX:(CGFloat)minX
                                maxX:(CGFloat)maxX
                                minY:(CGFloat)minY
                                maxY:(CGFloat)maxY{
    self = [super initWithParameterName:name];
    self.maxX = maxX;
    self.minX = minX;
    self.maxY = maxY;
    self.minY = minY;
    return self;
}

- (nonnull id)decode:(nonnull id)value withCoder:(nonnull id<BCMCoder>)coder
{
    CGPoint point = CGPointFromString((NSString *)value);
    return [NSValue valueWithCGPoint:point];
}

- (nonnull id)encode:(nonnull id)value withCoder:(nonnull id<BCMCoder>)coder
{
    CGPoint point = ((NSValue *)value).CGPointValue;
    return NSStringFromCGPoint(point);
}

@end
