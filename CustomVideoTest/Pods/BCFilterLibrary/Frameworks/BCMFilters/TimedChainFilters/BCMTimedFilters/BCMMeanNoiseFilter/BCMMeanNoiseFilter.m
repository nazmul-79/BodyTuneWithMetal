//
//  BCMMeanNoiseFilter.m
//  BCFilterLibrary
//
//  Created by Tapos Datta on 15/2/20.
//

#import "BCMMeanNoiseFilter.h"

@implementation BCMMeanNoiseFilter

- (NSString *)filterName
{
    return @"Mean Noise Filter";
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputStrength = 0.16;
    self.inputOpacity = 1.0;
    self.isBlendModeOverlay = true;
}

- (instancetype)initWithStrength:(float)strength opacity:(float)opacity blendModeOverlay:(bool)blendMode
{
    self = [super init];
    if (self) {
        self.inputStrength = strength;
        self.inputOpacity = opacity;
        self.isBlendModeOverlay = blendMode;
    }
    return self;
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    [parameters addObjectsFromArray:@[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputStrength"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputOpacity"],
        [[BCMBooleanParameter alloc] initWithParameterName:@"isBlendModeOverlay"],
    ]];
    return parameters;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_mean_noise";
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"blendMode" : @(self.isBlendModeOverlay),
                                          @"strength" : @(self.inputStrength),
                                          @"opacity" : @(self.inputOpacity)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
