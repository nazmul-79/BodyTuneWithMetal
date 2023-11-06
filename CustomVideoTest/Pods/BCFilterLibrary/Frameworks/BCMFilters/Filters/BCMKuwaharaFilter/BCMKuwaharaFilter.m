//
//  BCMKuwaharaFilter.m
//  BCFilterLibrary
//
//  Created by Nafis Ahmed on 1/27/19.
//  Copyright © 2019 Nafis Ahmed. All rights reserved.
//

#import "BCMKuwaharaFilter.h"

@implementation BCMKuwaharaFilter

- (NSString *)filterName
{
    return @"Kuwahara Filter";
}

+ (MTIComputePipelineKernel *)kernel
{
    static MTIComputePipelineKernel *kernel;
    if (!kernel) {
        NSBundle *bundle = [NSBundle bundleForClass:[self class]];
        static dispatch_once_t onceToken;
        dispatch_once(&onceToken, ^{
            kernel = [[MTIComputePipelineKernel alloc] initWithComputeFunctionDescriptor:[[MTIFunctionDescriptor alloc]
                                                                                             initWithName:@"bcm_kuwahara"
                                                                                               libraryURL:[bundle URLForResource:@"default" withExtension:@"metallib"]]];
        });
    }
    return kernel;
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[ [[BCMNumberParameter alloc] initWithParameterName:@"inputRadius"
                                                       minValue:0
                                                       maxValue:25
                                                   defaultValue:10] ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputRadius = 15.0;
}

- (instancetype)initWithRadius:(float)radius
{
    self = [super init];
    if (self) {
        self.inputRadius = radius;
    }
    return self;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"radius" : @(self.inputRadius)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
