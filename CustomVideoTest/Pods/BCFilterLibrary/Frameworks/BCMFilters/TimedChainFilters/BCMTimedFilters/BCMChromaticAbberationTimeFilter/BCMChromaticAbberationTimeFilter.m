//
//  BCMChromaticAbberationTimeFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/25/20.
//

#import "BCMChromaticAbberationTimeFilter.h"

@interface BCMChromaticAbberationTimeFilter ()

@property (nonatomic, strong) BCMChromaticAbberationFilter *chromaticAbberation;

@end

@implementation BCMChromaticAbberationTimeFilter

- (NSString *)filterName
{
    return @"Chromatic Abberation Time Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];

    BCMNumberParameter *inputAngle = [[BCMNumberParameter alloc] initWithParameterName:@"inputAngle"];
    inputAngle.defaultValue = 0.0;
    inputAngle.minimumValue = -2.0 * M_PI;
    inputAngle.maximumValue = 2.0 * M_PI;

    BCMNumberParameter *inputRadius = [[BCMNumberParameter alloc] initWithParameterName:@"inputRadius"];
    inputRadius.defaultValue = 0.0;
    inputRadius.minimumValue = 0;
    inputRadius.maximumValue = 1000;

    [parameters addObjectsFromArray:@[
        inputRadius,
        inputAngle,
    ]];
    return parameters;
}

- (instancetype)initWithAngle:(float)angle radius:(float)radius
{
    self = [super init];
    if (self) {
        self.inputAngle = angle;
        self.inputRadius = radius;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.chromaticAbberation = [[BCMChromaticAbberationFilter alloc] init];
    self.inputAngle = 0.0;
    self.inputRadius = 20.0;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    float currentRadius = sin(self.inputTime * M_PI) * self.inputRadius;
    self.chromaticAbberation.inputAngle = self.inputAngle;
    self.chromaticAbberation.inputRadius = currentRadius;
    self.chromaticAbberation.inputImage = self.inputImage;

    return self.chromaticAbberation.outputImage;
}

@end
