//
//  BCMHighPassSkinSmoothingFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 21/01/21.
//

#import "BCMHighPassSkinSmoothingFilter.h"

@implementation BCMHighPassSkinSmoothingFilter

- (NSString *)filterName
{
    return @"High Pass Skin Smoothing Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputRadius = [[BCMNumberParameter alloc] initWithParameterName:@"inputRadius"];
    inputRadius.minimumValue = -1;
    inputRadius.maximumValue = 1;
    inputRadius.defaultValue = 0.6;

    BCMNumberParameter *inputAmount = [[BCMNumberParameter alloc] initWithParameterName:@"inputAmount"];
    inputAmount.minimumValue = -15;
    inputAmount.maximumValue = 30;
    inputAmount.defaultValue = 0;

    BCMMTIVectorParameter *mtiVectorItem = [[BCMMTIVectorParameter alloc] initWithParameterName:@"inputVector"];

    BCMCurveParameter *inputToneCurvePoints = [[BCMCurveParameter alloc] initWithParameterName:@"inputToneCurvePoints" itemType:mtiVectorItem];
    inputToneCurvePoints.minimumNumberOfItem = 3;

    return @[ inputRadius, inputAmount, inputToneCurvePoints ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inheritedFilter = [[MTIHighPassSkinSmoothingFilter alloc] init];
    self.inputAmount = 0.6;
    self.inputRadius = 10.5;
    self.inputToneCurvePoints = @[
        [MTIVector vectorWithCGPoint:CGPointMake(0, 0)],
        [MTIVector vectorWithCGPoint:CGPointMake(120 / 255.0, 146 / 255.0)],
        [MTIVector vectorWithCGPoint:CGPointMake(1, 1)],
    ];
}

- (MTIImage *)outputImage
{
    ((MTIHighPassSkinSmoothingFilter *)self.inheritedFilter).radius = self.inputRadius;
    ((MTIHighPassSkinSmoothingFilter *)self.inheritedFilter).amount = self.inputAmount;
    ((MTIHighPassSkinSmoothingFilter *)self.inheritedFilter).toneCurveControlPoints = self.inputToneCurvePoints;

    return [super outputImage];
}

@end
