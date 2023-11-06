//
//  BCMGaussNoiseFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 2/15/20.
//

#import "BCMGaussNoiseFilter.h"

@implementation BCMGaussNoiseFilter

- (NSString *)filterName
{
    return @"Gauss Noise Filter";
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputMean = 0.1;
    self.inputSTDDeviation = 0.01;
}

- (instancetype)initWithMean:(float)mean stdDeviation:(float)stdDeviation
{
    self = [super init];
    if (self) {
        self.inputMean = mean;
        self.inputSTDDeviation = stdDeviation;
    }
    return self;
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    [parameters addObjectsFromArray:@[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputMean" minValue:-1 maxValue:1 defaultValue:0],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputSTDDeviation" minValue:0 maxValue:1 defaultValue:0.2],
    ]];
    return parameters;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_gauss_noise";
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"iTime" : @((float)self.inputTime),
                                          @"stdDev" : @(self.inputSTDDeviation),
                                          @"mean" : @(self.inputMean)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}


@end
