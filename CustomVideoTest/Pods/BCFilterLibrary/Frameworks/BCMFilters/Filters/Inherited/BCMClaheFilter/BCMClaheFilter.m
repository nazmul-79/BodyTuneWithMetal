//
//  BCMClaheFilter.m
//  BCFilterLibrary
//
//  Created by Erfan on 11/10/22.
//

#import "BCMClaheFilter.h"

@implementation BCMClaheFilter

- (NSString *)filterName
{
    return @"Clahe Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *clipLimit = [[BCMNumberParameter alloc] initWithParameterName:@"clipLimit"];
    clipLimit.minimumValue = 0;
    clipLimit.maximumValue = 256;
    clipLimit.defaultValue = 2;

    BCMCGSizeParameter *tileGridSize = [[BCMCGSizeParameter alloc] initWithParameterName:@"tileGridSize"];
    tileGridSize.maxWidth = 100;
    tileGridSize.maxHeight = 100;
    tileGridSize.minWidth = 8;
    tileGridSize.minHeight = 8;

    return @[ clipLimit, tileGridSize ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inheritedFilter = [[MTICLAHEFilter alloc] init];
    self.clipLimit = 2;
    self.tileGridSize = CGSizeMake(8, 8);
}

- (MTIImage *)outputImage
{
    ((MTICLAHEFilter *)self.inheritedFilter).clipLimit = self.clipLimit / 100.0;
    ((MTICLAHEFilter *)self.inheritedFilter).tileGridSize = MTICLAHESizeMake(self.tileGridSize.width, self.tileGridSize.height);

    return [super outputImage];
}

@end
