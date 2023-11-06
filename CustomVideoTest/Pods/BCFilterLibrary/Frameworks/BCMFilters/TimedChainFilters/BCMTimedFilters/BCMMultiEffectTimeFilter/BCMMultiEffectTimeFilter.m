//
//  BCMMultiEffectTimeFilter.m
//  BCFilterLibrary
//
//  Created by Nafis Ahmed on 3/7/19.
//  Copyright © 2019 Nafis Ahmed. All rights reserved.
//

#import "BCMMultiEffectTimeFilter.h"
#import "FilterHelper.h"

@implementation BCMMultiEffectTimeFilter

- (NSString *)filterName
{
    return @"Multi-Effect Time Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    [parameters addObjectsFromArray:@[
        [[BCMArrayParameter alloc] initWithParameterName:@"inputFilterArray"
                                                itemType:[[BCMFilterParameter alloc] initWithParameterName:@"item"]],
    ]];
    return parameters;
}

- (instancetype)initWithFilterArray:(NSArray *)filterArray
{
    self = [super init];
    if (self) {
        self.inputFilterArray = filterArray;
    }
    return self;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage || !self.inputFilterArray || self.inputFilterArray.count == 0) {
        return self.inputImage;
    }
    int filterPos = MIN(MAX(0, (self.inputTime * self.inputFilterArray.count)), self.inputFilterArray.count - 1);
    BCMBaseFilter *curFilter = self.inputFilterArray[filterPos];
    if ([curFilter isKindOfClass:[BCMTimeFilter class]]) {
        double duration = 1.0 / self.inputFilterArray.count;
        double time = fmod(self.inputTime, duration) / duration;
        ((BCMTimeFilter *)curFilter).inputTime = time;
    }
    if ([curFilter isKindOfClass:[MTITimeFilter class]]) {
        double duration = 1.0 / self.inputFilterArray.count;
        double time = fmod(self.inputTime, duration) / duration;
        ((MTITimeFilter *)curFilter).inputTime = time;
    }
    curFilter.inputImage = self.inputImage;
    MTIImage *outputImage = curFilter.outputImage;
    if ((filterPos + 1) % 3 == 0) {
        CGAffineTransform transform = CGAffineTransformMakeScale(-1.0, 1.0);
        MTITransformFilter *transformFilter = [[MTITransformFilter alloc] init];
        transformFilter.inputImage = outputImage;
        transformFilter.transform = CATransform3DMakeAffineTransform(transform);
        outputImage = transformFilter.outputImage;
    }
    return outputImage;
}

@end
