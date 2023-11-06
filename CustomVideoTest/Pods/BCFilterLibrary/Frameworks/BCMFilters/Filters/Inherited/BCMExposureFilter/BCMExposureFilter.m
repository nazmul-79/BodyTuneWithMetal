//
//  BCMExposureFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 3/12/20.
//

#import "BCMExposureFilter.h"

@implementation BCMExposureFilter

- (NSString *)filterName
{
    return @"Exposure Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputExposure = [[BCMNumberParameter alloc] initWithParameterName:@"inputExposure"];
    inputExposure.minimumValue = -100;
    inputExposure.maximumValue = 100;
    inputExposure.defaultValue = 0;

    return @[ inputExposure ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inheritedFilter = [[MTIExposureFilter alloc] init];
    self.inputExposure = 0;
}

- (MTIImage *)outputImage
{
    ((MTIExposureFilter *)self.inheritedFilter).exposure = self.inputExposure / 100.0;

    return [super outputImage];
}

@end
