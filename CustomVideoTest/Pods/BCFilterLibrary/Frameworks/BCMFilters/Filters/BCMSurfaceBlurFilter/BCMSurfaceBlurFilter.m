//
//  BCMSurfaceBlurFilter.m
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 27/2/23.
//

#import "BCMSurfaceBlurFilter.h"

@interface BCMSurfaceBlurFilter ()

@property (nonatomic, readonly, strong) MTIVector *weights;

@end

@implementation BCMSurfaceBlurFilter

- (NSString *)filterName
{
    return @"Surface blur filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputRadius"
                                                 minValue:1
                                                 maxValue:10
                                             defaultValue:3],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputThreshold"
                                                 minValue:0
                                                 maxValue:100
                                             defaultValue:20],
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputRadius = 3;
    self.inputThreshold = 20;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_surface_blur";
}

static float MTIGaussianDistributionPDF(float x, float sigma)
{
    return 1.0 / sqrt(2 * M_PI * sigma * sigma) * exp((-x * x) / (2 * sigma * sigma));
}

- (void)setInputRadius:(int)inputRadius
{
    inputRadius = fmax(1, inputRadius);
    _inputRadius = inputRadius;
    int weightsCount = inputRadius * 2 - 1;
    assert(weightsCount > 0);
    float weights[weightsCount];
    for (NSInteger i = 0; i < inputRadius; i += 1) {
        weights[inputRadius - 1 + i] = weights[inputRadius - 1 - i] = MTIGaussianDistributionPDF(i, inputRadius);
    }
    _weights = [MTIVector vectorWithFloatValues:weights count:weightsCount];
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"inputRadius" : @(self.inputRadius),
                                          @"weights" : _weights,
                                          @"bsigma" : @((float)(_inputThreshold / 255.0 * 2.0))
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
