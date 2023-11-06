//
//  BCMThresholdFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 5/8/20.
//

#import "BCMThresholdFilter.h"

@implementation BCMThresholdFilter

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputThreshold"]
    ];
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
                    MPSImageThresholdToZero *thresholdKernel = [[MPSImageThresholdToZero alloc]
                                  initWithDevice:device
                                  thresholdValue:self.inputThreshold
                        linearGrayColorTransform:nil];
                    thresholdKernel.edgeMode = MPSImageEdgeModeClamp;
                    return thresholdKernel;
                }];
        });
    }
    return kernel;
}


@end
