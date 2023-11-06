//
//  BasicColorEffectsBuilder.m
//  OldCameraApp
//
//  Created by Farhad on 20/2/20.
//  Copyright © 2020 Brain Craft Ltd. All rights reserved.
//

#import "BasicColorEffectsBuilder.h"
#import "NSDictionary+InputParameterParser.h"
#import "BCMFilters.h"

#define kVALUE @"value"
#define kCOLOR @"color"

#define SEPIA @"Sepia"
#define COLOR_MONOCHROME @"ColorMonochrome"
#define BRIGHTNESS @"Brightness"
#define LIGHTNESS @"Lightness"
#define CONTRAST @"Contrast"
#define EXPOSURE @"Exposure"
#define HUE @"HueAdjust"
#define SATURATION @"Saturation"
#define LEVEL @"LevelControl"

@implementation BasicColorEffectsBuilder

+ (instancetype)sharedInstance {
    static BasicColorEffectsBuilder *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[self.class alloc] init];
    });
    return sharedInstance;
}

- (NSArray<NSString *> *)supportedEffects {
    return @[
            SEPIA,
            COLOR_MONOCHROME,
            BRIGHTNESS,
            LIGHTNESS,
            CONTRAST,
            EXPOSURE,
            HUE,
            SATURATION,
            LEVEL

    ];
}

- (BCMBaseFilter *)buildFilterWithName:(NSString *)name inputParameters:(nullable NSDictionary<NSString *, id> *)inputParameters {

    if ([name isEqualToString:SEPIA]
            || [name isEqualToString:COLOR_MONOCHROME]) {
        return [self getColorMonochromeWithInputParameters:inputParameters];
    } else if ([name isEqualToString:BRIGHTNESS]
               || [name isEqualToString:LIGHTNESS]) {
        return [self getBrightnessWithInputParameters:inputParameters];
    } else if ([name isEqualToString:CONTRAST]) {
        return [self getContrastWithInputParameters:inputParameters];
    } else if ([name isEqualToString:EXPOSURE]) {
        return [self getExposureWithInputParameters:inputParameters];
    } else if ([name isEqualToString:HUE]) {
        return [self getHueWithInputParameters:inputParameters];
    } else if ([name isEqualToString:SATURATION]) {
        return [self getSaturationWithInputParameters:inputParameters];
    } else if ([name isEqualToString:LEVEL]) {
        return [self getLevelControlWithInputParameters:inputParameters];
    }
    return [super buildFilterWithName:name inputParameters:nil];
}

- (BCMBaseFilter *)getColorMonochromeWithInputParameters:(NSDictionary *)inputParameters {
    BCMColorMonoChromeFilter *colorMonoChromeFilter = [[BCMColorMonoChromeFilter alloc] init];
    if (inputParameters[kVALUE]) {
        colorMonoChromeFilter.inputIntensity = [inputParameters getFloatForKey:kVALUE];
    }
    if (inputParameters[kCOLOR]) {
        colorMonoChromeFilter.inputChromaColor = [inputParameters getMTIColorForKey:kCOLOR];
    }
    return colorMonoChromeFilter;
}

- (BCMBaseFilter *)getBrightnessWithInputParameters:(NSDictionary *)inputParameters {
    BCMBrightnessFilter *brightnessFilter = [[BCMBrightnessFilter alloc] init];
    if (inputParameters[kVALUE]) {
        brightnessFilter.inputBrightness = [inputParameters getFloatForKey:kVALUE];
    }
    return brightnessFilter;
}

- (BCMBaseFilter *)getContrastWithInputParameters:(NSDictionary *)inputParameters {
    BCMContrastFilter *contrastFilter = [[BCMContrastFilter alloc] init];
    if (inputParameters[kVALUE]) {
        contrastFilter.inputContrast = [inputParameters getFloatForKey:kVALUE];
    }
    return contrastFilter;
}

- (BCMBaseFilter *)getExposureWithInputParameters:(NSDictionary *)inputParameters {
    BCMExposureFilter *exposureFilter = [[BCMExposureFilter alloc] init];
    if (inputParameters[kVALUE]) {
        exposureFilter.inputExposure = [inputParameters getFloatForKey:kVALUE];
    }
    return exposureFilter;
}

- (BCMBaseFilter *)getHueWithInputParameters:(NSDictionary *)inputParameters {
    BCMHueAdjustFilter *hueAdjust = [[BCMHueAdjustFilter alloc] init];
    if (inputParameters[kVALUE]) {
        hueAdjust.inputHueAdjust = [inputParameters getFloatForKey:kVALUE];
    }
    return hueAdjust;
}

- (BCMBaseFilter *)getSaturationWithInputParameters:(NSDictionary *)inputParameters {
    BCMSaturationFilter *saturationFilter = [[BCMSaturationFilter alloc] init];
    if (inputParameters[kVALUE]) {
        saturationFilter.inputSaturation = [inputParameters getFloatForKey:kVALUE];
    }
    return saturationFilter;
}

- (BCMBaseFilter *)getLevelControlWithInputParameters:(NSDictionary *)inputParameters {
    BCMLevelFilter *levelFilter = [[BCMLevelFilter alloc] init];
    if (inputParameters[kCOLOR]) {
        NSArray<NSNumber *> *values = [inputParameters getNumberArrayForKey:kCOLOR];
        levelFilter.minInputLevel = values[0].floatValue;
        levelFilter.maxInputLevel = values[1].floatValue;
        levelFilter.gammaValue = values[2].floatValue;
    }
    return levelFilter;
}

@end
