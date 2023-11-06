//
//  BCMWaveFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/31/20.
//

#import "BCMWaveFilter.h"

@implementation BCMWaveFilter

- (NSString *)filterName
{
    return @"Wave Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMCGSizeParameter alloc] initWithParameterName:@"inputWaveLength"],
        [[BCMCGSizeParameter alloc] initWithParameterName:@"inputAmount"],
        [[BCMCGPointParameter alloc] initWithParameterName:@"inputOffset"],
    ];
}

- (instancetype)initWithWaveLength:(CGSize)waveLength amount:(CGSize)amount offset:(CGPoint)offset
{
    self = [super init];
    if (self) {
        self.inputWaveLength = waveLength;
        self.inputAmount = amount;
        self.inputOffset = offset;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputWaveLength = CGSizeMake(10.0, 10.0);
    self.inputAmount = CGSizeMake(20.0, 20.0);
    self.inputOffset = CGPointMake(0.0, 0.0);
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_wave_wrap";
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"waveLength" : [MTIVector vectorWithCGSize:self.inputWaveLength],
                                          @"amount" : [MTIVector vectorWithCGSize:self.inputAmount],
                                          @"offset" : [MTIVector vectorWithCGPoint:self.inputOffset],
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
