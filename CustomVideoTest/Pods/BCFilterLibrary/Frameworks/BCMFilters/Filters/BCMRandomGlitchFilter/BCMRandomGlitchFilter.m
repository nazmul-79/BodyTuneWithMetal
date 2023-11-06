//
//  BCMRandomGlitchFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/30/20.
//

#import "BCMRandomGlitchFilter.h"

@implementation BCMRandomGlitchFilter

+ (MTIComputePipelineKernel *)kernel
{
    static MTIComputePipelineKernel *kernel;
    if (!kernel) {
        NSBundle *bundle = [NSBundle bundleForClass:[self class]];
        static dispatch_once_t onceToken;
        dispatch_once(&onceToken, ^{
            kernel = [[MTIComputePipelineKernel alloc] initWithComputeFunctionDescriptor:[[MTIFunctionDescriptor alloc]
                                                                                             initWithName:@"bcm_random_glitch"
                                                                                               libraryURL:[bundle URLForResource:@"default" withExtension:@"metallib"]]];
        });
    }
    return kernel;
}

// TODO: Use this instead, when the filter is working properly!
//+ (NSString *)fragmentFunctionForShader
//{
//    return @"bcm_random_glitch_fragment";
//}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *imageHeight = [[BCMNumberParameter alloc] initWithParameterName:@"inputImageHeight"];
    imageHeight.minimumValue = 1;
    imageHeight.defaultValue = 1280;

    BCMNumberParameter *amount = [[BCMNumberParameter alloc] initWithParameterName:@"inputAmount"];
    amount.minimumValue = 0;
    amount.defaultValue = 10;

    BCMNumberParameter *glitchHeight = [[BCMNumberParameter alloc] initWithParameterName:@"inputGlitchHeight"];
    glitchHeight.minimumValue = 1;
    glitchHeight.defaultValue = 20;

    return @[ imageHeight, amount, glitchHeight ];
}

- (instancetype)initWithImageHeight:(int)imageHeight amount:(float)amount glitchHeight:(int)glitchHeight
{
    self = [super init];
    if (self) {
        self.inputImageHeight = imageHeight;
        self.inputAmount = amount;
        self.inputGlitchHeight = glitchHeight;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputImageHeight = 1280;
    self.inputAmount = 10;
    self.inputGlitchHeight = 20;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return nil;
    }
    int arrSize = ceil(self.inputImageHeight / self.inputGlitchHeight);
    float amountArray[arrSize];
    const int precision = 1000000;
    for (int i = 0; i < arrSize; i++) {
        float amount = (float)arc4random_uniform(precision + 1) / precision;
        amount *= 2.0;
        amount -= 1.0;
        amountArray[i] = amount * self.inputAmount;
    }

    MTIDataBuffer *amount = [[MTIDataBuffer alloc] initWithBytes:amountArray length:(arrSize * sizeof(float)) options:MTLResourceOptionCPUCacheModeDefault];

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"width" : @(self.inputGlitchHeight),
                                          @"amount" : amount,
                                          @"arraySize" : @(arrSize)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
