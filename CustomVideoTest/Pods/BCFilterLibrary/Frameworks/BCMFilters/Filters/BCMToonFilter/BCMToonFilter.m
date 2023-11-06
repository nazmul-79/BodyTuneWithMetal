//
//  BCMToonFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 15/9/22.
//

#import "BCMToonFilter.h"

@implementation BCMToonFilter {
    BCMGaussBlurFilter *gaussBlurFilter;
}

- (NSString *)filterName
{
    return @"Toon Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray *params = [[super inputParameters] mutableCopy];
    BCMNumberParameter *threshold = [[BCMNumberParameter alloc] initWithParameterName:@"inputThreshold"
                                                                             minValue:0
                                                                             maxValue:1
                                                                         defaultValue:0.2];
    BCMNumberParameter *qlevel = [[BCMNumberParameter alloc] initWithParameterName:@"quantizationLevels"
                                                                          minValue:0
                                                                          maxValue:15
                                                                      defaultValue:5];
    BCMNumberParameter *tlevel = [[BCMNumberParameter alloc] initWithParameterName:@"inputToonLevel"
                                                                          minValue:0
                                                                          maxValue:15
                                                                      defaultValue:2];
    BCMNumberParameter *step = [[BCMNumberParameter alloc] initWithParameterName:@"inputStep"
                                                                        minValue:0
                                                                        maxValue:1
                                                                    defaultValue:0.5];
    [params addObject:threshold];
    [params addObject:qlevel];
    [params addObject:tlevel];
    [params addObject:step];
    return params;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputThreshold = 0.2;
    self.quantizationLevels = 10.0;
    self.inputToonLevel = 2.0;
    self.inputStep = 0.5;
    gaussBlurFilter = [[BCMGaussBlurFilter alloc] init];
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_toon";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }
    gaussBlurFilter.inputBlurRadius = self.inputToonLevel;
    gaussBlurFilter.inputImage = self.inputImage;
    MTIImage *blurImage = gaussBlurFilter.outputImage;

    return [self.class.kernel applyToInputImages:@[ blurImage ]
                                      parameters:@{
                                          @"threshold" : @(self.inputThreshold),
                                          @"quantLevel" : @(self.quantizationLevels),
                                          @"outlineStep" : @(self.inputStep / 500)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
