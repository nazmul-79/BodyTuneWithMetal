//
//  BCMSaturationFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 9/12/20.
//

#import "BCMSaturationFilter.h"

@implementation BCMSaturationFilter

- (NSString *)filterName
{
    return @"Saturation Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputSaturation = [[BCMNumberParameter alloc] initWithParameterName:@"inputSaturation"];
    inputSaturation.minimumValue = 0;
    inputSaturation.maximumValue = 200;
    inputSaturation.defaultValue = 0;

    return @[ inputSaturation ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inheritedFilter = [[MTISaturationFilter alloc] init];
    // TODO:: Following parameter should be bind with a BCMParameterModel instance
    ((MTISaturationFilter *)self.inheritedFilter).grayColorTransform = MTIGrayColorTransformDefault;
    self.inputSaturation = 0;
}

- (MTIImage *)outputImage
{
    ((MTISaturationFilter *)self.inheritedFilter).saturation = self.inputSaturation / 100.0;

    return [super outputImage];
}

@end
