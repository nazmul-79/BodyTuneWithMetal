//
//  BCMMTIColorParameter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/7/20.
//

#import "BCMMTIColorParameter.h"
#import "MTIColorUtility.h"

@implementation BCMMTIColorParameter

- (BCMParameterType)parameterType
{
    return BCMParameterTypeMTIColor;
}

- (id)decode:(id)value withCoder:(id<BCMCoder>)coder
{
    MTIColor color = [MTIColorUtility colorFromString:value];
    NSValue *colorValue = [NSValue value:&color withObjCType:@encode(MTIColor)];
    return colorValue;
}

- (id)encode:(id)value withCoder:(id<BCMCoder>)coder
{
    MTIColor color;
    [value getValue:&color];
    NSString *hexColor = [MTIColorUtility hexStringFromColor:color];
    return hexColor;
}

@end
