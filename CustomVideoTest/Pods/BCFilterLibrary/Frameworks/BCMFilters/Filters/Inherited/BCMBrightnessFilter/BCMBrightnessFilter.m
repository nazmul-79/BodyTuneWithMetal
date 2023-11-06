//
//  BCMBrightnessFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 3/12/20.
//

#import "BCMBrightnessFilter.h"

@implementation BCMBrightnessFilter

- (NSString *)filterName
{
    return @"Brightness Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputBrightness = [[BCMNumberParameter alloc] initWithParameterName:@"inputBrightness"];
    inputBrightness.minimumValue = -35;
    inputBrightness.maximumValue = 50;
    inputBrightness.defaultValue = 0;

    return @[ inputBrightness ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inheritedFilter = [[MTIBrightnessFilter alloc] init];
    self.inputBrightness = 0;
}

- (MTIImage *)outputImage
{
    ((MTIBrightnessFilter *)self.inheritedFilter).brightness = self.inputBrightness / 100.0;

    return [super outputImage];
}

@end
