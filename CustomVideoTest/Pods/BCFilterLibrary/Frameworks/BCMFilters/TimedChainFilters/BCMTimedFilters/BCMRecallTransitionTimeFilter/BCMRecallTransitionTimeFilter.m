//
//  BCMRecallTransitionTimeFilter.m
//  BCFilterLibrary
//
//  Created by Dey Device 6 on 1/3/22.
//

#import "BCMRecallTransitionTimeFilter.h"

@implementation BCMRecallTransitionTimeFilter

- (NSString *)filterName
{
    return @"Recall Transition Time Filter";
}

- (instancetype)initWithSpeed:(float)speed andAmplitude:(float)amplitude
{
    self = [super init];
    if (self) {
        self.inputSpeed = speed;
        self.inputAmplitude = amplitude;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputAmplitude = 15.0f;
    self.inputSpeed = 10.0f;
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray *parameter = [[super inputParameters] mutableCopy];
    BCMNumberParameter *amplitude = [[BCMNumberParameter alloc]
        initWithParameterName:@"inputAmplitude"
                     minValue:0.0
                     maxValue:30.0f
                 defaultValue:15.0f];
    BCMNumberParameter *speed = [[BCMNumberParameter alloc]
        initWithParameterName:@"inputSpeed"
                     minValue:5.0f
                     maxValue:15.0f
                 defaultValue:10.0f];
    [parameter addObject:speed];
    [parameter addObject:amplitude];
    return parameter;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    float ratio = self.inputImage.size.width / self.inputImage.size.height;
    return [self.class.kernel applyToInputImages:@[ self.inputImage, self.inputImage ]
                                      parameters:@{
                                          @"speed" : @(self.inputSpeed),
                                          @"amplitude" : @(self.inputAmplitude),
                                          @"ratio" : @(ratio),
                                          @"progress" : @((float)self.inputTime),
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_recall";
}

@end
