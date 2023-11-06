//
//  BCMFilterDescriptorParameter.m
//  BCFilterLibrary
//
//  Created by Dey Device 6 on 28/2/22.
//

#import "BCMFilterDescriptorParameter.h"
#import "BCMBaseFilter.h"
#import "BCMFilterDescriptor.h"
#import "BCMFilterParameter.h"

@implementation BCMFilterDescriptorParameter

- (BCMParameterType)parameterType
{
    return BCMParameterTypeFilterDescriptor;
}

- (id)decode:(id)value withCoder:(id<BCMCoder>)coder
{
    NSDictionary *dict = ((NSDictionary *)value);
    BCMFilterDescriptor *descriptor = [[BCMFilterDescriptor alloc] init];
    BCMFilterParameter *filterParam = [[BCMFilterParameter alloc] initWithParameterName:@"filter"];
    descriptor.filter = [filterParam decode:dict[@"filter"] withCoder:coder];
    descriptor.duration = [[NSNumber alloc] initWithFloat:[dict[@"duration"] floatValue]];
    descriptor.activationTime = [[NSNumber alloc] initWithFloat:[dict[@"activationTime"] floatValue]];
    descriptor.allowChain = [dict[@"allowChain"] boolValue];
    return descriptor;
}

- (id)encode:(id)value withCoder:(id<BCMCoder>)coder
{
    BCMFilterDescriptor *descriptor = (BCMFilterDescriptor *)value;
    NSMutableDictionary *encodedValue = [[NSMutableDictionary alloc] init];
    BCMFilterParameter *filterParam = [[BCMFilterParameter alloc] initWithParameterName:@"filter"];
    [encodedValue setObject:[filterParam encode:descriptor.filter withCoder:coder] forKey:@"filter"];
    [encodedValue setObject:descriptor.duration forKey:@"duration"];
    [encodedValue setObject:descriptor.activationTime forKey:@"activationTime"];
    [encodedValue setObject:[[NSNumber alloc] initWithBool:descriptor.allowChain] forKey:@"allowChain"];
    return encodedValue;
}

@end
