//
//  BlackAndWhiteFilterBuilder.m
//  BCDazzCam
//
//  Created by Kazi Nayeem on 2/17/20.
//  Copyright © 2020 Brain Craft Ltd. All rights reserved.
//

#import "BlackAndWhiteFilterBuilder.h"
#import "NSDictionary+InputParameterParser.h"
#import "BCMFilters.h"

#define MT_GRAY_DEFAULT @"Gray"
#define MT_GRAY_709 @"Gray_709"
#define MT_GRAY_NOIR @"Noir"
#define MT_GRAY_MONOCHROME @"Monochrome"

#define kCOLOR @"color"
#define kVIBRANCE @"vibrance"

@implementation BlackAndWhiteFilterBuilder

+ (instancetype)sharedInstance {
    static BlackAndWhiteFilterBuilder *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[self.class alloc] init];
    });
    return sharedInstance;
}

- (NSArray<NSString *> *)childFilters {
    return @[
        MT_GRAY_DEFAULT,
        MT_GRAY_709,
        MT_GRAY_NOIR,
        MT_GRAY_MONOCHROME
    ];
}

- (BCMBaseFilter *)buildFilterWithName:(NSString *)name inputParameters:(nullable NSDictionary<NSString *,id> *)inputParameters {
    if ([name isEqualToString:MT_GRAY_DEFAULT]) {
        
        if(inputParameters[kVIBRANCE]){
            BCMVibranceFilter *vibrance = [[BCMVibranceFilter alloc] init];
            vibrance.inputAmount = [inputParameters getFloatForKey:kVIBRANCE];
            if(inputParameters[kCOLOR]){
                vibrance.inputGrayColorTransform = [inputParameters getSimdFloat3ForKey:kCOLOR];
            }
            return vibrance;
        }
            
        BCMGrayScaleFilter *grayFilter = [[BCMGrayScaleFilter alloc] init];
        if (inputParameters[kCOLOR]) {
            grayFilter.inputGrayTransform = [inputParameters getSimdFloat3ForKey:kCOLOR];
        }
        return grayFilter;
        
    }
    if ([name isEqualToString:MT_GRAY_709]) {
        BCMGrayScaleFilter *grayFilter = [[BCMGrayScaleFilter alloc] init];
        grayFilter.inputGrayTransform = MTIGrayColorTransform_ITU_R_709;
        return grayFilter;
    }
    if ([name isEqualToString:MT_GRAY_NOIR]) {
        BCMNoirFilter *grayFilter = [[BCMNoirFilter alloc] init];
        return grayFilter;
    }
    if ([name isEqualToString:MT_GRAY_MONOCHROME]) {
        BCMMonoChromeFilter *grayFilter = [[BCMMonoChromeFilter alloc] init];
        return grayFilter;
    }
    return [super buildFilterWithName:name inputParameters:inputParameters];
}

@end
