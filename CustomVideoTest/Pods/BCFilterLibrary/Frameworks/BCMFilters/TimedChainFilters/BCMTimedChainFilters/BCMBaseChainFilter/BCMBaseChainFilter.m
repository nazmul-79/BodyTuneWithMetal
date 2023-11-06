//
//  BCMBaseChainFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 20/7/20.
//  Copyright © 2020 Brain Craft. All rights reserved.
//

#import "BCMBaseChainFilter.h"
#import "BCMFilterDescriptorParameter.h"
#import "FilterHelper.h"

@implementation BCMBaseChainFilter

- (void)setDefaults
{
    [super setDefaults];
    self.inputFilters = @[];
    self.inputDuration = 5.0;
}

- (NSString *)filterName
{
    return @"BCM Base Chain Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    BCMNumberParameter *inputDuration = [[BCMNumberParameter alloc] initWithParameterName:@"inputDuration"];
    [parameters addObject:inputDuration];
    inputDuration.minimumValue = 0.0;
    inputDuration.maximumValue = fmaxf(1.0, self.inputDuration * 2);
    // TODO:: implement Parameter type for FilterDescriptor
    BCMFilterDescriptorParameter *filterDescParam = [[BCMFilterDescriptorParameter alloc]
        initWithParameterName:@"filterDescriptor"];
    BCMArrayParameter *filterDescriptor = [[BCMArrayParameter alloc] initWithParameterName:@"inputFilters"
                                                                                  itemType:filterDescParam];
    [parameters addObject:filterDescriptor];
    return parameters;
}

- (instancetype)initWith:(NSArray<BCMFilterDescriptor *> *)filters andDuration:(float)duration
{
    self = [super init];
    if (self) {
        self.inputFilters = filters;
        self.inputDuration = duration;
    }
    return self;
}

- (instancetype)initWith:(NSArray<BCMFilterDescriptor *> *)filters
{
    return [self initWith:filters andDuration:5.0];
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    MTIImage *outputImage = self.inputImage;
    for (int i = 0; i < self.inputFilters.count; i++) {
        BCMFilterDescriptor *currentDescriptor = self.inputFilters[i];
        if ([self isActiveFilter:currentDescriptor inputTime:self.inputTime]) {
            // Process if the current filter is TimedFilter
            [self processTimeFilter:currentDescriptor withInputTime:self.inputTime];
            // Apply Image
            if (currentDescriptor.allowChain) {
                currentDescriptor.filter.inputImage = outputImage;
            } else {
                currentDescriptor.filter.inputImage = self.inputImage;
            }
            outputImage = currentDescriptor.filter.outputImage;
        }
    }

    return outputImage;
}

- (void)processTimeFilter:(BCMFilterDescriptor *)descriptor withInputTime:(float)inputTime
{
    // TODO:: Following TimedFilter and MTITimeFilter should be removed after all the filter is re-written over BCMTimeFilter
    //    if ([descriptor.filter isKindOfClass:[TimedFilter class]]) {
    //        ((TimedFilter *)descriptor.filter).inputTime = [self normalizeInputTime:descriptor inputTime:inputTime];
    if ([descriptor.filter isKindOfClass:[MTITimeFilter class]]) {
        ((MTITimeFilter *)descriptor.filter).inputTime = [self normalizeInputTime:descriptor inputTime:inputTime];
    }
    if ([descriptor.filter isKindOfClass:[BCMTimeFilter class]]) {
        ((BCMTimeFilter *)descriptor.filter).inputTime = [self normalizeInputTime:descriptor inputTime:inputTime];
    }
}

- (bool)isActiveFilter:(BCMFilterDescriptor *)descriptor inputTime:(float)inputTime
{
    return inputTime > descriptor.activationTime.floatValue && inputTime < (descriptor.activationTime.floatValue + descriptor.duration.floatValue);
}

- (float)normalizeInputTime:(BCMFilterDescriptor *)descriptor inputTime:(float)inputTime
{
    return (inputTime - descriptor.activationTime.floatValue) / descriptor.duration.floatValue;
}

@end
