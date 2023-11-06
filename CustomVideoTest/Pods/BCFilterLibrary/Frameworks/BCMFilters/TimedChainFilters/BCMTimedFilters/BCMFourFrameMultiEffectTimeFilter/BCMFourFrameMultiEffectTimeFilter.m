//
//  BCMFourFrameMultiEffectTimeFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/14/20.
//  Copyright © 2020 Brain Craft. All rights reserved.
//

#import "BCMFourFrameMultiEffectTimeFilter.h"
#import "FilterHelper.h"

@implementation BCMFourFrameMultiEffectTimeFilter

- (NSString *)filterName
{
    return @"Four-Frame Multi-Effect Time Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    [parameters addObjectsFromArray:@[
        [[BCMArrayParameter alloc] initWithParameterName:@"inputFilterArray"
                                                itemType:[[BCMFilterParameter alloc] initWithParameterName:@"item"]],
        [[BCMArrayParameter alloc] initWithParameterName:@"inputFilterToggleArray"
                                                itemType:[[BCMNumberParameter alloc] initWithParameterName:@"item"]],
    ]];
    return parameters;
}

- (instancetype)initWithFilterArray:(NSArray<BCMBaseFilter *> *)filterArray toggleArray:(NSArray<NSNumber *> *)toggleArray
{
    self = [super init];
    if (self) {
        self.inputFilterArray = filterArray;
        self.inputFilterToggleArray = toggleArray;
    }
    return self;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage || !self.inputFilterArray || !self.inputFilterToggleArray) {
        return self.inputImage;
    }
    int filterMaskPos = MIN(MAX(0, (self.inputTime * self.inputFilterToggleArray.count)), self.inputFilterToggleArray.count - 1);
    int filterMask = self.inputFilterToggleArray[filterMaskPos].intValue;
    // Create filtered images
    MTIImage *curImage = self.inputImage;
    NSMutableArray<MTIImage *> *imageArray = [[NSMutableArray alloc] init];
    for (int i = 0; i < 4; i++) {
        if ((i < self.inputFilterArray.count) && (filterMask & (1 << i))) {
            BCMBaseFilter *curFilter = self.inputFilterArray[i];
            if ([curFilter isKindOfClass:[BCMTimeFilter class]]) {
                ((BCMTimeFilter *)curFilter).inputTime = self.inputTime;
            }
            if ([curFilter isKindOfClass:[MTITimeFilter class]]) {
                ((MTITimeFilter *)curFilter).inputTime = self.inputTime;
            }

            curFilter.inputImage = self.inputImage;
            [imageArray addObject:curFilter.outputImage];
        } else {
            [imageArray addObject:curImage];
        }
    }

    // Create Four-frame grid
    BCMFourFrameAddFilter *fourFrameFilter = [[BCMFourFrameAddFilter alloc] init];
    fourFrameFilter.inputImageArray = imageArray;
    return fourFrameFilter.outputImage;
}

@end
