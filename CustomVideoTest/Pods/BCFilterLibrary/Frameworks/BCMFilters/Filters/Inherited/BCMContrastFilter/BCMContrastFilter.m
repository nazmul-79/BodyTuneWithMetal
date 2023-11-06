//
//  BCMContrastFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 3/12/20.
//

#import "BCMContrastFilter.h"

@implementation BCMContrastFilter

- (NSString *)filterName
{
    return @"Contrast Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputContrast = [[BCMNumberParameter alloc] initWithParameterName:@"inputContrast"];
    inputContrast.minimumValue = -40;
    inputContrast.maximumValue = 100;
    inputContrast.defaultValue = 0;

    return @[ inputContrast ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inheritedFilter = [[MTIContrastFilter alloc] init];
    self.inputContrast = 5;
}

- (MTIImage *)outputImage
{
    ((MTIContrastFilter *)self.inheritedFilter).contrast = (self.inputContrast + 100) / 100.0;

    return [super outputImage];
}

@end
