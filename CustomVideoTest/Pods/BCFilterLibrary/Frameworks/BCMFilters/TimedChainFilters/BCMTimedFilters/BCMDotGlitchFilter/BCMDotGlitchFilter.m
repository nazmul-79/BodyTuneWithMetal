//
//  BCMDotGlitchFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/30/20.
//

#import "BCMDotGlitchFilter.h"

@implementation BCMDotGlitchFilter

- (NSString *)filterName
{
    return @"Dot Glitch Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    BCMNumberParameter *angleParameter = [[BCMNumberParameter alloc] initWithParameterName:@"inputAngle"];
    angleParameter.defaultValue = 0.0;
    angleParameter.minimumValue = -2.0 * M_PI;
    angleParameter.maximumValue = 2.0 * M_PI;

    [parameters addObjectsFromArray:@[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputRadius" minValue:0 maxValue:10 defaultValue:4],
        angleParameter,
        [[BCMNumberParameter alloc] initWithParameterName:@"inputDistance" minValue:0 maxValue:20 defaultValue:10],
    ]];
    return parameters;
}

- (instancetype)initWithRadius:(float)radius angle:(float)angle distance:(int)distance
{
    self = [super init];
    if (self) {
        self.inputRadius = radius;
        self.inputAngle = angle;
        self.inputDistance = distance;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputRadius = 2.0;
    self.inputAngle = 0.0;
    self.inputDistance = 10;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    MTIDotScreenFilter *dotFilter = [[MTIDotScreenFilter alloc] init];
    dotFilter.inputImage = self.inputImage;
    dotFilter.angle = self.inputAngle;
    dotFilter.scale = self.inputRadius * 2.0;

    BCMBinaryThresholdFilter *thresholdFilter = [[BCMBinaryThresholdFilter alloc] init];
    thresholdFilter.inputImage = dotFilter.outputImage;
    thresholdFilter.inputThreshold = 0.01;

    MTITransformFilter *shiftFilter = [[MTITransformFilter alloc] init];
    shiftFilter.inputImage = self.inputImage;
    shiftFilter.transform = CATransform3DMakeAffineTransform(CGAffineTransformMakeTranslation(self.inputDistance * self.inputTime, 0));

    MTIBlendWithMaskFilter *blendFilter = [[MTIBlendWithMaskFilter alloc] init];
    blendFilter.inputImage = self.inputImage;
    blendFilter.inputBackgroundImage = shiftFilter.outputImage;
    blendFilter.inputMask = [[MTIMask alloc] initWithContent:thresholdFilter.outputImage];

    return blendFilter.outputImage;
}

@end
