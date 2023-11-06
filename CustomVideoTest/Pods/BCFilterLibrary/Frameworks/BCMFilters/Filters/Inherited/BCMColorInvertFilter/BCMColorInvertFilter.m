//
//  BCMColorInvertFilter.m
//  BCFilterLibrary
//
//  Created by Erfan on 1/11/22.
//

#import "BCMColorInvertFilter.h"

@implementation BCMColorInvertFilter

- (NSString *)filterName
{
    return @"Color Invert Filter";
}

- (void)setDefaults
{
    [super setDefaults];
    self.inheritedFilter = [[MTIColorInvertFilter alloc] init];
}

- (MTIImage *)outputImage
{
    return [super outputImage];
}

@end
