//
//  BCMBinaryThresholdFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 5/8/20.
//

#import "BCMBinaryThresholdFilter.h"

@implementation BCMBinaryThresholdFilter

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputThreshold = [[BCMNumberParameter alloc] initWithParameterName:@"inputThreshold"];
    inputThreshold.minimumValue = 0.25;
    inputThreshold.maximumValue = 0.45;
    inputThreshold.defaultValue = 0.35;

    return @[ inputThreshold ];
}

- (NSString *)filterName
{
    return @"Binary Threshold Filter";
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputThreshold = 0.5;
}

- (instancetype)initWithThreshold:(float)threshold
{
    self = [super init];
    if (self) {
        self.inputThreshold = threshold;
    }
    return self;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return nil;
    }
    return [self.kernel
             applyToInputImages:@[ self.inputImage ]
                     parameters:@{}
        outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
              outputPixelFormat:self.outputPixelFormat];
}

- (MTIMPSKernel *)kernel
{
    static MTIMPSKernel *kernel;
    if (!kernel) {
        static dispatch_once_t onceToken;
        dispatch_once(&onceToken, ^{
            kernel = [[MTIMPSKernel alloc]
                initWithMPSKernelBuilder:^MPSKernel *_Nonnull(id<MTLDevice> _Nonnull device) {
                    MPSImageThresholdBinary *binaryKernel = [[MPSImageThresholdBinary alloc]
                                  initWithDevice:device
                                  thresholdValue:self.inputThreshold
                                    maximumValue:1.0
                        linearGrayColorTransform:nil];
                    binaryKernel.edgeMode = MPSImageEdgeModeClamp;
                    return binaryKernel;
                }];
        });
    }
    return kernel;
}
@end
