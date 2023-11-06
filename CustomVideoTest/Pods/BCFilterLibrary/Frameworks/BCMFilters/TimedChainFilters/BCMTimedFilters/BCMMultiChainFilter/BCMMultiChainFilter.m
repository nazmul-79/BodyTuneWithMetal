//
//  BCMMultiChainFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 4/7/21.
//

#import "BCMMultiChainFilter.h"
#import "FilterHelper.h"

@implementation BCMMultiChainFilter

- (NSString *)filterName
{
    return @"Multi Chain Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    BCMArrayParameter *inputFilters = [[BCMArrayParameter alloc]
        initWithParameterName:@"inputFilters"
                     itemType:[[BCMFilterParameter alloc]
                                  initWithParameterName:@"filters"]];
    [parameters addObject:inputFilters];
    return parameters;
}

- (instancetype)initWithFilters:(NSArray<BCMBaseFilter *> *)filters
{
    self = [super init];
    if (self) {
        self.inputFilters = filters;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputFilters = nil;
}

- (MTIImage *)outputImage
{
    if (self.inputFilters == nil || self.inputImage == nil) {
        return self.inputImage;
    }

    MTIImage *output = self.inputImage;
    for (BCMBaseFilter *filter in self.inputFilters) {
        filter.inputImage = output;
        if ([filter isKindOfClass:[BCMTimeFilter class]]) {
            ((BCMTimeFilter *)filter).inputTime = self.inputTime;
        }
        if ([filter isKindOfClass:[MTITimeFilter class]]) {
            ((MTITimeFilter *)filter).inputTime = self.inputTime;
        }
        output = filter.outputImage;
    }
    return output;
}

@end
