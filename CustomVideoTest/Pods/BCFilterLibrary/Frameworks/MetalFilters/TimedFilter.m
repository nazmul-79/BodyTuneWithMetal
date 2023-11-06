//
//  TimedFilter.m
//  Camera
//
//  Created by Kazi Nayeem on 10/6/19.
//  Copyright © 2019 Brain Craft. All rights reserved.
//

#import "TimedFilter.h"
#import "BCMTimeFilter.h"

@implementation TimeFilterPair

- (instancetype)initWithTime:(float)time filter:(FilterWithDuration *)filter {
    self = [super init];
    if (self) {
        self.time = time;
        self.filter = filter;
    }
    return self;
}

+ (instancetype)withTime:(float)time filter:(FilterWithDuration *)filter {
    return [[TimeFilterPair alloc] initWithTime:time filter:filter];
}

@end

@implementation TimedFilter

- (instancetype)initWithFilterArray:(NSArray<TimeFilterPair *> *) inputFilters
{
    self = [super init];
    if (self) {
        self.inputFilterArray = inputFilters;
    }
    return self;
}

+ (instancetype) withFilterArray:(NSArray<TimeFilterPair *> *) inputFilters {
    return [[TimedFilter alloc] initWithFilterArray:inputFilters];
}

- (MTIImage *)outputImage {
    if (!self.inputImage || !self.inputFilterArray) {
        return self.inputImage;
    }
    
    MTIImage *outputImage = self.inputImage;
    int maxConcurrentFilters = 2;
    int curAppliedFilters = 0;
    
    for (int i = 0; i < self.inputFilterArray.count; i++) {
        if (self.inputFilterArray[i].time>self.inputTime) {
            continue;
        }
        FilterWithDuration *filterWithDuration = self.inputFilterArray[i].filter;
        if ((!filterWithDuration.willAlwaysRun) && curAppliedFilters>=maxConcurrentFilters) {
            continue;
        }
        float relativeTime = self.inputTime - self.inputFilterArray[i].time;
        float curTime = fmodf(relativeTime, (filterWithDuration.duration+filterWithDuration.interval)) / filterWithDuration.duration;
        float applyCount = relativeTime/(filterWithDuration.duration+filterWithDuration.interval);
        if (curTime>1.0 || applyCount>filterWithDuration.maxApplyCount) {
            continue;
        }
        filterWithDuration.appliedCount = applyCount;
        id curFilter = [filterWithDuration getFilterForAppliedCount];
        if ([curFilter isKindOfClass:[MTIUnaryImageRenderingFilter class]]) {
            MTIUnaryImageRenderingFilter *magFilter = (MTIUnaryImageRenderingFilter *) curFilter;
            if([magFilter isKindOfClass:[MTITimeFilter class]]) {
                ((MTITimeFilter *) magFilter).inputTime = curTime;
            }
            if([magFilter isKindOfClass:[BCMTimeFilter class]]) {
                ((BCMTimeFilter *) magFilter).inputTime = curTime;
            }
            magFilter.inputImage = outputImage;
            MTIImage *betweenImage = magFilter.outputImage;
            if (betweenImage != nil) {
                outputImage = betweenImage;
                if (!filterWithDuration.willAlwaysRun) {
                    curAppliedFilters++;
                }
            }
        } else if ([curFilter isKindOfClass:[CIFilter class]]) {
            CIFilter *magFilter = (CIFilter *)curFilter;
            CIImage *outputCIImage = [[FilterHelper sharedInstance] convertMTIImageToCIImage:outputImage];
            [magFilter setValue:outputCIImage forKey:kCIInputImageKey];
            // Default CITransition filters needs a target image
            NSDictionary *attributeDict = [magFilter attributes];
            if (attributeDict[@"inputTime"]) {
                [magFilter setValue:@(curTime) forKey:@"inputTime"];
            }
            if (attributeDict[kCIInputTargetImageKey]) {
                [magFilter setValue:outputCIImage forKey:kCIInputTargetImageKey];
            }
            CIImage *betweenImage = magFilter.outputImage;
            if (betweenImage != nil) {
                outputImage = [[FilterHelper sharedInstance] convertCIImageToMTIImage:betweenImage];
                if (!filterWithDuration.willAlwaysRun) {
                    curAppliedFilters++;
                }
            }
        }
    }
    return outputImage;
}

@end
