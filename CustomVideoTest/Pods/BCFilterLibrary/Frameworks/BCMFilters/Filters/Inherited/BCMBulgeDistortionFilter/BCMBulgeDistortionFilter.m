//
//  BCMBulgeDistortionFilter.m
//  BCFilterLibrary
//
//  Created by Erfan on 11/10/22.
//

#import "BCMBulgeDistortionFilter.h"

@implementation BCMBulgeDistortionFilter

- (NSString *)filterName
{
    return @"Bulge Distortion Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *scale = [[BCMNumberParameter alloc] initWithParameterName:@"scale"];
    scale.minimumValue = 0;
    scale.maximumValue = 100;
    scale.defaultValue = 50;

    BCMNumberParameter *radius = [[BCMNumberParameter alloc] initWithParameterName:@"radius"];
    radius.minimumValue = 0;
    radius.maximumValue = 100;
    radius.defaultValue = 50;

    BCMCGPointParameter *center = [[BCMCGPointParameter alloc] initWithParameterName:@"center"];
    center.minX = 0.0;
    center.minY = 0.0;
    center.maxX = 100.0;
    center.maxY = 100.0;

    return @[ scale, radius, center ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inheritedFilter = [[MTIBulgeDistortionFilter alloc] init];
    self.scale = 50;
    self.radius = 50;
    self.center = CGPointMake(50, 50);
}

- (MTIImage *)outputImage
{
    ((MTIBulgeDistortionFilter *)self.inheritedFilter).scale = self.scale / 100.0;
    ((MTIBulgeDistortionFilter *)self.inheritedFilter).radius = self.radius / 100.0;
    simd_float2 center = (simd_float2){self.center.x, self.center.y};
    ((MTIBulgeDistortionFilter *)self.inheritedFilter).center = center;

    return [super outputImage];
}

@end
