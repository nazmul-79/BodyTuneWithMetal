//
//  NoiseEffectsBuilder.m
//  FilterCamera
//
//  Created by Tapos Datta on 20/2/20.
//

#import "NoiseEffectsBuilder.h"
#import "NSDictionary+InputParameterParser.h"
#import "BCMFilters.h"

#define kVALUE @"value"

#define GAUSSIAN_NOISE @"GaussianNoise"
#define MEAN_NOISE @"MeanNoise"

@implementation NoiseEffectsBuilder

+ (instancetype)sharedInstance {
    static NoiseEffectsBuilder *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[self.class alloc] init];
    });
    return sharedInstance;
}

- (NSArray<NSString *> *)supportedEffects {
    return @[
            GAUSSIAN_NOISE,
            MEAN_NOISE
    ];
}

- (BCMBaseFilter *)buildFilterWithName:(NSString *)name inputParameters:(nullable NSDictionary<NSString *, id> *)inputParameters {
    if ([name isEqualToString:GAUSSIAN_NOISE]) {
        return [self getGaussianNoiseWithInputParameters:inputParameters];
    } else if ([name isEqualToString:MEAN_NOISE]) {
        return [self getMeanNoiseWithInputParameters:inputParameters];
    }
    return [super buildFilterWithName:name inputParameters:nil];
}

- (BCMBaseFilter *)getGaussianNoiseWithInputParameters:(NSDictionary *)inputParameters {
    BCMGaussNoiseFilter *gaussianNoise = [[BCMGaussNoiseFilter alloc] init];
    if (inputParameters[kVALUE]) {
        gaussianNoise.inputSTDDeviation = [inputParameters getFloatForKey:kVALUE];
    }
    return gaussianNoise;
}

- (BCMBaseFilter *)getMeanNoiseWithInputParameters:(NSDictionary *)inputParameters {
    BCMMeanNoiseFilter *meanNoise = [[BCMMeanNoiseFilter alloc] init];
    if (inputParameters[kVALUE]) {
        meanNoise.inputStrength = [inputParameters getFloatForKey:kVALUE]/3.0;
    }
    return meanNoise;
}

@end
