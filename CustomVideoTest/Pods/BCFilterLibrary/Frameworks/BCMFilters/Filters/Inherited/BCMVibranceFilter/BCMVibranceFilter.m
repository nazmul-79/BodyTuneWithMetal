//
//  BCMVibranceFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 3/12/20.
//

#import "BCMVibranceFilter.h"

@implementation BCMVibranceFilter

- (NSString *)filterName
{
    return @"Vibrance Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *number = [[BCMNumberParameter alloc] initWithParameterName:@"item"];
    number.minimumValue = 0;
    number.maximumValue = 1;

    BCMNumberParameter *inputAmount = [[BCMNumberParameter alloc] initWithParameterName:@"inputAmount"];
    inputAmount.minimumValue = -100;
    inputAmount.maximumValue = 100;
    inputAmount.defaultValue = 0;

    BCMArrayParameter *inputGrayColorTransform = [[BCMArrayParameter alloc]
        initWithParameterName:@"inputGrayColorTransform"
                     itemType:number];
    inputGrayColorTransform.minimumNumberOfItem = 3;
    inputGrayColorTransform.maximumNumberOfItem = 3;

    BCMBooleanParameter *inputAvoidsSaturatingSkinTones = [[BCMBooleanParameter alloc]
        initWithParameterName:@"inputAvoidsSaturatingSkinTones"];
    return @[ inputAmount, inputGrayColorTransform, inputAvoidsSaturatingSkinTones ];
}

- (void)setValue:(id)value forKey:(NSString *)key
{
    if ([key isEqualToString:@"inputGrayColorTransform"]) {
        self.inputGrayColorTransform = ((NSArray *)value).float3Value;
        return;
    }
    [super setValue:value forKey:key];
}

- (id)valueForKey:(NSString *)key
{
    if ([key isEqualToString:@"inputGrayColorTransform"]) {
        return [NSArray arrayWithSIMDFloat3:self.inputGrayColorTransform];
    }
    return [super valueForKey:key];
}
- (void)setDefaults
{
    [super setDefaults];
    self.inheritedFilter = [[MTIVibranceFilter alloc] init];
    self.inputAmount = 0;
    self.inputAvoidsSaturatingSkinTones = false;
    self.inputGrayColorTransform = MTIGrayColorTransformDefault;
}

- (MTIImage *)outputImage
{
    ((MTIVibranceFilter *)self.inheritedFilter).amount = self.inputAmount / 100.0;
    ((MTIVibranceFilter *)self.inheritedFilter).avoidsSaturatingSkinTones = self.inputAvoidsSaturatingSkinTones;
    ((MTIVibranceFilter *)self.inheritedFilter).grayColorTransform = self.inputGrayColorTransform;

    return [super outputImage];
}

@end
