//
//  BCMSRGBToneCurveToLinearFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 25/1/21.
//

#import "BCMSRGBToneCurveToLinearFilter.h"

@implementation BCMSRGBToneCurveToLinearFilter

- (NSString *)filterName
{
    return @"SRGB Tone Curve To Linear";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inheritedFilter = [[MTISRGBToneCurveToLinearFilter alloc] init];
}

- (MTIImage *)outputImage
{
    return [super outputImage];
}

@end
