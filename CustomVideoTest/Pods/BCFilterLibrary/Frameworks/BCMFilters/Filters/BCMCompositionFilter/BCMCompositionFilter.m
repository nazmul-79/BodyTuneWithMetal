//
//  BCMCompositionFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 29/8/22.
//

#import "BCMCompositionFilter.h"

@implementation BCMCompositionFilter

- (NSString *)filterName
{
    return @"Composition Filter";
}

- (instancetype)initWithFilters:(NSArray<BCMBaseFilter *> *)filters
{
    self = [super init];
    if (self) {
        self.inputFilters = filters;
    }
    return self;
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

- (void)setDefaults
{
    [super setDefaults];
    self.inputFilters = @[];
}

- (MTIImage *)outputImage
{
    if (self.inputFilters.count == 0 || self.inputImage == nil) {
        return self.inputImage;
    }

    MTIImage *output = self.inputImage;
    for (BCMBaseFilter *filter in self.inputFilters) {
        filter.inputImage = output;
        output = filter.outputImage;
    }
    return output;
}

@end
