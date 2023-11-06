//
//  BCMWaveDistortionGlitchFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/31/20.
//

#import "BCMWaveDistortionGlitchFilter.h"

@implementation BCMWaveDistortionGlitchFilter

- (NSString *)filterName
{
    return @"Wave Distortion Glitch Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    [parameters addObjectsFromArray:@[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputAmount"],
    ]];
    return parameters;
}

- (instancetype)initWithAmount:(float)amount
{
    self = [super init];
    if (self) {
        self.inputAmount = amount;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputAmount = 0.0;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    double smoothValue = simd_smoothstep(0.0, 1.0, self.inputTime);
    float waveAmount = self.inputAmount;
    float waveLength = 0.1 - (smoothValue / 100.0);
    BCMWaveFilter *waveFilter = [[BCMWaveFilter alloc] init];
    waveFilter.inputImage = self.inputImage;
    waveFilter.inputAmount = CGSizeMake(0.0, waveAmount);
    waveFilter.inputWaveLength = CGSizeMake(1.0, waveLength);
    return waveFilter.outputImage;
}

@end
