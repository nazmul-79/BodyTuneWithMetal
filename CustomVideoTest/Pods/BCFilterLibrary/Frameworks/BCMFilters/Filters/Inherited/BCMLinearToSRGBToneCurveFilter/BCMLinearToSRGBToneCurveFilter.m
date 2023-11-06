//
//  BCMLinearToSRGBToneCurveFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 25/1/21.
//

#import "BCMLinearToSRGBToneCurveFilter.h"

@implementation BCMLinearToSRGBToneCurveFilter

- (NSString *)filterName
{
    return @"Linear To SRGB Tone Curve";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inheritedFilter = [[MTILinearToSRGBToneCurveFilter alloc] init];
}

- (MTIImage *)outputImage
{
    return [super outputImage];
}

@end
