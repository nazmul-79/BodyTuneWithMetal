//
//  BCMColorControlsTimeFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 24/4/19.
//  Copyright © 2019 Brain Craft. All rights reserved.
//

#import "BCMColorControlsTimeFilter.h"

@implementation BCMColorControlsTimeFilter

- (NSString *)filterName
{
    return @"Color Controls Time Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    [parameters addObjectsFromArray:@[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputStartSaturation"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputEndSaturation"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputStartBrightness"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputEndBrightness"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputStartContrast"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputEndContrast"],
    ]];
    return parameters;
}

- (instancetype)initWithStarSaturation:(float)startSaturation endSaturation:(float)endSaturation
{
    return [self initWithStarSaturation:startSaturation
                          endSaturation:endSaturation
                        startBrightness:0.0
                          endBrightness:0.0
                          startContrast:1.0
                            endContrast:1.0];
}

- (instancetype)initWithStartBrightness:(float)startBrightness endBrightness:(float)endBrightness
{
    return [self initWithStarSaturation:1.0
                          endSaturation:1.0
                        startBrightness:startBrightness
                          endBrightness:endBrightness
                          startContrast:1.0
                            endContrast:1.0];
}

- (instancetype)initWithStarStartContrast:(float)startContrast endContrast:(float)endContrast
{
    return [self initWithStarSaturation:1.0
                          endSaturation:1.0
                        startBrightness:0.0
                          endBrightness:0.0
                          startContrast:startContrast
                            endContrast:endContrast];
}

- (instancetype)initWithStarSaturation:(float)startSaturation
                         endSaturation:(float)endSaturation
                       startBrightness:(float)startBrightness
                         endBrightness:(float)endBrightness
                         startContrast:(float)startContrast
                           endContrast:(float)endContrast
{
    self = [super init];
    if (self) {
        self.inputStartSaturation = startSaturation;
        self.inputEndSaturation = endSaturation;

        self.inputStartBrightness = startBrightness;
        self.inputEndBrightness = endBrightness;

        self.inputStartContrast = startContrast;
        self.inputEndContrast = endContrast;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputStartSaturation = 1.0;
    self.inputEndSaturation = 1.0;

    self.inputStartBrightness = 0.0;
    self.inputEndBrightness = 0.0;

    self.inputStartContrast = 1.0;
    self.inputEndContrast = 1.0;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage || !self.inputTime) {
        return self.inputImage;
    }

    float saturation = self.inputStartSaturation + (self.inputEndSaturation - self.inputStartSaturation) * self.inputTime;
    float brightness = self.inputStartBrightness + (self.inputEndBrightness - self.inputStartBrightness) * self.inputTime;
    float contrast = self.inputStartContrast + (self.inputEndContrast - self.inputStartContrast) * self.inputTime;

    MTISaturationFilter *saturationFilter = [[MTISaturationFilter alloc] init];
    saturationFilter.inputImage = self.inputImage;
    saturationFilter.saturation = saturation;

    MTIBrightnessFilter *brightnessFilter = [[MTIBrightnessFilter alloc] init];
    brightnessFilter.inputImage = saturationFilter.outputImage;
    brightnessFilter.brightness = brightness;

    MTIContrastFilter *contrastFilter = [[MTIContrastFilter alloc] init];
    contrastFilter.inputImage = brightnessFilter.outputImage;
    contrastFilter.contrast = contrast;

    return contrastFilter.outputImage;
}

@end
