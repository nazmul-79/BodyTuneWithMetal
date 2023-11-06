//
//  BCMVignetteFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 9/7/20.
//

#import "BCMVignetteFilter.h"

@implementation BCMVignetteFilter

- (NSString *)filterName
{
    return @"Vignette Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputStart = [[BCMNumberParameter alloc] initWithParameterName:@"inputStart"];
    inputStart.minimumValue = 0.0;
    inputStart.maximumValue = 1.0;
    inputStart.defaultValue = 0.2;

    BCMNumberParameter *inputEnd = [[BCMNumberParameter alloc] initWithParameterName:@"inputEnd"];
    inputEnd.minimumValue = 0.0;
    inputEnd.maximumValue = 1.0;
    inputEnd.defaultValue = 0.4;

    BCMNumberParameter *inputDiaFactor = [[BCMNumberParameter alloc] initWithParameterName:@"inputDiaFactor"];
    inputDiaFactor.minimumValue = 1.0;
    inputDiaFactor.maximumValue = 2.0;
    inputDiaFactor.defaultValue = 1.0;

    return @[
        [[BCMCGPointParameter alloc] initWithParameterName:@"inputCenter"],
        [[BCMMTIColorParameter alloc] initWithParameterName:@"inputColor"],
        inputStart,
        inputEnd,
        inputDiaFactor
    ];
}

- (instancetype)initWithCenter:(CGPoint)center
                         color:(MTIColor)color
                         start:(float)start
                           end:(float)end
{
    self = [super init];
    if (self) {
        self.inputCenter = center;
        self.inputColor = color;
        self.inputStart = start;
        self.inputEnd = end;
        self.inputDiaFactor = 1.0;
    }
    return self;
}

- (instancetype)initWithStart:(float)start end:(float)end
{
    return [self initWithCenter:CGPointMake(0.5, 0.5)
                          color:MTIColorBlack
                          start:start
                            end:end];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputCenter = CGPointMake(0.5, 0.5);
    self.inputColor = MTIColorBlack;
    self.inputStart = 0.2;
    self.inputEnd = 0.4;
    self.inputDiaFactor = 1.0;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_vignette";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    simd_float2 center = (simd_float2){
        (self.inputCenter.x * self.inputImage.size.width),
        (self.inputCenter.y * self.inputImage.size.height)};

    float diameter = sqrt(self.inputImage.size.width * self.inputImage.size.width + self.inputImage.size.height * self.inputImage.size.height) * self.inputDiaFactor;

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"center" : [MTIVector vectorWithFloat2:center],
                                          @"color" : [MTIVector vectorWithFloat4:MTIColorToFloat4(self.inputColor)],
                                          @"start" : @(self.inputStart * diameter),
                                          @"end" : @(self.inputEnd * diameter)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
