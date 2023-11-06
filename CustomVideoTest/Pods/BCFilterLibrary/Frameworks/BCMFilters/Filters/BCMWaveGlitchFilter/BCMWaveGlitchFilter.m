//
//  BCMWaveGlitchFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/31/20.
//

#import "BCMWaveGlitchFilter.h"

@implementation BCMWaveGlitchFilter

- (NSString *)filterName
{
    return @"Wave Glitch Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMCGSizeParameter alloc] initWithParameterName:@"inputWaveLength"],
        [[BCMCGSizeParameter alloc] initWithParameterName:@"inputAmount"],
        [[BCMCGPointParameter alloc] initWithParameterName:@"inputOffset"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputAngle"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputImageHeight"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputHeight"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputGlitchAmount"],
    ];
}

- (void)setDefaults
{
    self.inputWaveLength = CGSizeMake(10.0, 10.0);
    self.inputAmount = CGSizeMake(20.0, 20.0);
    self.inputOffset = CGPointMake(0.0, 0.0);
    self.inputAngle = 0.0;
    self.inputImageHeight = 400;
    self.inputHeight = 10;
    self.inputGlitchAmount = 10.0;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_wave_glitch";
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    int arrSize = ceil(self.inputImageHeight / self.inputHeight);
    float amountArray[arrSize];
    const int precision = 1000000;
    for (int i = 0; i < arrSize; i++) {
        float randamount = (float)arc4random_uniform(precision + 1) / precision;
        randamount *= 2.0;
        randamount -= 1.0;
        amountArray[i] = randamount * self.inputGlitchAmount;
    }

    MTIDataBuffer *amountVector = [[MTIDataBuffer alloc] initWithBytes:amountArray length:(arrSize * sizeof(float)) options:MTLResourceOptionCPUCacheModeDefault];

    MTIImage *image = [self.inputImage imageWithSamplerDescriptor:[MTISamplerDescriptor defaultSamplerDescriptorWithAddressMode:MTLSamplerAddressModeClampToEdge]];

    return [self.class.kernel applyToInputImages:@[ image ]
                                      parameters:@{
                                          @"waveLength" : [MTIVector vectorWithCGSize:self.inputWaveLength],
                                          @"amount" : [MTIVector vectorWithCGSize:self.inputAmount],
                                          @"offset" : [MTIVector vectorWithCGPoint:self.inputOffset],
                                          @"angle" : @(self.inputAngle),
                                          @"width" : @(self.inputHeight),
                                          @"amountArr" : amountVector,
                                          @"arraySize" : @(arrSize)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
