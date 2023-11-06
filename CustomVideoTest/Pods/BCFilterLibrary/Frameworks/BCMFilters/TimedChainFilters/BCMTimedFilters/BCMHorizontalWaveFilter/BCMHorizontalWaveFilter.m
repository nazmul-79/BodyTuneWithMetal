//
//  BCMHorizontalWaveFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/31/20.
//

#import "BCMHorizontalWaveFilter.h"

@implementation BCMHorizontalWaveFilter

- (NSString *)filterName
{
    return @"Horizontal Wave Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    [parameters addObjectsFromArray:@[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputStartWaveNumber"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputEndWaveNumber"],
    ]];
    return parameters;
}

- (instancetype)initWithStartWaveNumber:(float)startWaveNumber endWaveNumber:(float)endWaveNumber
{
    self = [super init];
    if (self) {
        self.inputStartWaveNumber = startWaveNumber;
        self.inputEndWaveNumber = endWaveNumber;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputStartWaveNumber = 10;
    self.inputEndWaveNumber = 20;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    double time = simd_smoothstep(0.0, 1.0, self.inputTime);
    CGFloat waveAmount = self.inputImage.extent.size.width * ((((1.0 / self.inputEndWaveNumber) - (1.0 / self.inputStartWaveNumber)) * time) + (1.0 / self.inputStartWaveNumber));
    CGFloat waveLength = waveAmount / (2.0 * M_PI);

    CGFloat offset = (self.inputImage.extent.size.width / 2.0) + (waveLength / 4.0);

    BCMWaveFilter *waveFilter = [[BCMWaveFilter alloc] init];
    waveFilter.inputWaveLength = CGSizeMake(waveLength, 1.0);
    waveFilter.inputAmount = CGSizeMake(waveAmount, 0.0);
    waveFilter.inputOffset = CGPointMake(offset, 0.0);
    waveFilter.inputImage = self.inputImage;

    return waveFilter.outputImage;
}

@end
