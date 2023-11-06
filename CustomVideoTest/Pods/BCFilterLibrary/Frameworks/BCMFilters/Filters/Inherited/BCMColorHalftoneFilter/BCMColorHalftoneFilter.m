//
//  BCMColorHalftoneFilter.m
//  BCFilterLibrary
//
//  Created by Erfan on 11/10/22.
//

#import "BCMColorHalftoneFilter.h"

@implementation BCMColorHalftoneFilter

- (NSString *)filterName
{
    return @"Color Halftone Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *scale = [[BCMNumberParameter alloc] initWithParameterName:@"scale"];
    scale.minimumValue = 0;
    scale.maximumValue = 10;
    scale.defaultValue = 5;

    BCMNumberParameter *angle1 = [[BCMNumberParameter alloc] initWithParameterName:@"angle1"];
    angle1.minimumValue = 0;
    angle1.maximumValue = M_PI;
    angle1.defaultValue = M_PI_4;

    BCMNumberParameter *angle2 = [[BCMNumberParameter alloc] initWithParameterName:@"angle2"];
    angle2.minimumValue = 0;
    angle2.maximumValue = M_PI;
    angle2.defaultValue = M_PI_4;

    BCMNumberParameter *angle3 = [[BCMNumberParameter alloc] initWithParameterName:@"angle3"];
    angle3.minimumValue = 0;
    angle3.maximumValue = M_PI;
    angle3.defaultValue = M_PI_4;

    BCMNumberParameter *angle4 = [[BCMNumberParameter alloc] initWithParameterName:@"angle4"];
    angle4.minimumValue = 0;
    angle4.maximumValue = M_PI;
    angle4.defaultValue = 0;

    return @[ scale, angle1, angle2, angle3, angle4 ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inheritedFilter = [[MTIColorHalftoneFilter alloc] init];
    self.scale = 5;
    self.angle1 = M_PI_4;
    self.angle2 = M_PI_4;
    self.angle3 = M_PI_4;
    self.angle4 = 0;
}

- (MTIImage *)outputImage
{
    ((MTIColorHalftoneFilter *)self.inheritedFilter).scale = self.scale;
    self.angles = (simd_float4){self.angle1, self.angle2, self.angle3, self.angle4};
    ((MTIColorHalftoneFilter *)self.inheritedFilter).angles = self.angles;

    return [super outputImage];
}

@end
