//
//  BCMGrainFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 20/12/20.
//

#import "BCMGrainFilter.h"
@interface BCMGrainFilter ()

@property (nonatomic, strong) MTIBlendFilter *internalBlendFilter;

@end

@implementation BCMGrainFilter

- (NSString *)filterName
{
    return @"Grain Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputSize = [[BCMNumberParameter alloc] initWithParameterName:@"inputSize"];
    inputSize.minimumValue = 0;
    inputSize.maximumValue = 0.002;
    inputSize.defaultValue = 0.001;
    BCMNumberParameter *inputRoughness = [[BCMNumberParameter alloc] initWithParameterName:@"inputRoughness"];
    inputRoughness.minimumValue = 0;
    inputRoughness.maximumValue = 1;
    inputRoughness.defaultValue = 0.1;

    BCMNumberParameter *inputAmount = [[BCMNumberParameter alloc] initWithParameterName:@"inputAmount"];
    inputAmount.minimumValue = 0;
    inputAmount.maximumValue = 1;
    inputAmount.defaultValue = 0.1;
    return @[ inputSize, inputRoughness, inputAmount ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputSize = 0.001;
    self.inputRoughness = 0.1;
    self.inputAmount = 0.1;
    self.internalBlendFilter = [[MTIBlendFilter alloc] initWithBlendMode:MTIBlendModeNormal];
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_grain";
}

- (MTIImage *)outputImage
{
    if (self.inputImage == nil) {
        return self.inputImage;
    }
    // TODO :: can be converted to BCMChainFilter
    MTIImage *noiseImage = [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                                      parameters:@{
                                                          @"size" : @(self.inputSize),
                                                          @"roughness" : @(self.inputRoughness),
                                                      }
                                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                                               outputPixelFormat:self.outputPixelFormat];

    self.internalBlendFilter.intensity = self.inputAmount;
    self.internalBlendFilter.inputBackgroundImage = self.inputImage;
    self.internalBlendFilter.inputImage = noiseImage;
    return self.internalBlendFilter.outputImage;
}

@end
