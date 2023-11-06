//
//  BCMOpacityFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 2/2/21.
//

#import "BCMOpacityFilter.h"

@implementation BCMOpacityFilter

- (NSString *)filterName
{
    return @"Opacity Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputOpacity = [[BCMNumberParameter alloc] initWithParameterName:@"inputOpacity"];
    inputOpacity.minimumValue = 0;
    inputOpacity.maximumValue = 1;
    inputOpacity.defaultValue = 0.5;

    return @[ inputOpacity ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inheritedFilter = [[MTIOpacityFilter alloc] init];
    self.inputOpacity = 0.5;
}

- (MTIImage *)outputImage
{
    ((MTIOpacityFilter *)self.inheritedFilter).opacity = self.inputOpacity;
    return [super outputImage];
}

@end
