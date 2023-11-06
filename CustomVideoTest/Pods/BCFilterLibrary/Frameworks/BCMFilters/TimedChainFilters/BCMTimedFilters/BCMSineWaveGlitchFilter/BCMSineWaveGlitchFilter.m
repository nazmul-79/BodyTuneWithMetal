//
//  BCMSineWaveGlitchFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 13/7/20.
//

#import "BCMFilters.h"

@implementation BCMSineWaveGlitchFilter

- (NSString *)filterName
{
    return @"Sine Wave Glitch Filter";
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputHorizontalSpread = 0.06;
    self.inputVerticalSpread = 7.0;
}

- (instancetype)initWithHorizontalSpread:(float)horizontalSpread
                          verticalSpread:(float)verticalSpread
{
    self = [super init];
    if (self) {
        self.inputHorizontalSpread = horizontalSpread;
        self.inputVerticalSpread = verticalSpread;
    }
    return self;
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    [parameters addObjectsFromArray:@[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputHorizontalSpread"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputVerticalSpread"],
    ]];
    return parameters;
}

- (MTIImage *)outputImage
{
    if (self.inputImage == nil) {
        return self.inputImage;
    }
    float dY = sinf(self.inputTime * M_PI);
    return [self.class.kernel
             applyToInputImages:@[ self.inputImage ]
                     parameters:@{
                         @"dY" : @(dY),
                         @"horizontalSpread" : @(self.inputHorizontalSpread),
                         @"verticalSpread" : @(self.inputVerticalSpread),
                     }
        outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
              outputPixelFormat:self.outputPixelFormat];
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_sine_wave_glitch";
}

@end
