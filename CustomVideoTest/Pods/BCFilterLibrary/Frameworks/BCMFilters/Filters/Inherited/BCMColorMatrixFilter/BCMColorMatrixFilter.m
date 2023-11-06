//
//  BCMColorMatrixFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 5/26/21.
//

#import "BCMColorMatrixFilter.h"
#import "NSArray+SIMD.h"

@implementation BCMColorMatrixFilter

- (NSString *)filterName
{
    return @"Color Matrix Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *item = [[BCMNumberParameter alloc] initWithParameterName:@"item"];
    item.minimumValue = -5;
    item.maximumValue = 5;
    BCMArrayParameter *array = [[BCMArrayParameter alloc] initWithParameterName:@"item" itemType:item];
    array.minimumNumberOfItem = 4;
    array.maximumNumberOfItem = 4;

    BCMArrayParameter *colorMatrix = [[BCMArrayParameter alloc] initWithParameterName:@"inputColorMatrix" itemType:array];
    colorMatrix.minimumNumberOfItem = 5;
    colorMatrix.maximumNumberOfItem = 5;

    return @[ colorMatrix ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inheritedFilter = [[MTIColorMatrixFilter alloc] init];
    self.inputColorMatrix = MTIColorMatrixIdentity;
}

- (void)setValue:(id)value forKey:(NSString *)key
{
    if ([key isEqualToString:@"inputColorMatrix"]) {
        self.inputColorMatrix = ((NSArray *)value).colorMatrix;
        return;
    }
    [super setValue:value forKey:key];
}

- (id)valueForKey:(NSString *)key
{
    if ([key isEqualToString:@"inputColorMatrix"]) {
        return [NSArray arrayWithMTIColorMatrix:self.inputColorMatrix];
    }
    return [super valueForKey:key];
}

- (MTIImage *)outputImage
{
    ((MTIColorMatrixFilter *)self.inheritedFilter).colorMatrix = self.inputColorMatrix;

    return [super outputImage];
}

@end
