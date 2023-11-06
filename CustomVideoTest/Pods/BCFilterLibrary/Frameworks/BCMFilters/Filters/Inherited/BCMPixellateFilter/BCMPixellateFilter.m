//
//  BCMPixellateFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 11/4/21.
//

#import "BCMPixellateFilter.h"

@implementation BCMPixellateFilter

- (NSString *)filterName
{
    return @"Pixellate Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMCGSizeParameter *inputScale = [[BCMCGSizeParameter alloc] initWithParameterName:@"inputScale"];
    return @[ inputScale ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inheritedFilter = [[MTIPixellateFilter alloc] init];
    self.inputScale = CGSizeMake(10, 10);
}

- (MTIImage *)outputImage
{
    ((MTIPixellateFilter *)self.inheritedFilter).scale = self.inputScale;

    return [super outputImage];
}

@end
