//
//  BCMLineScreen.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 2/7/20.
//

#import "BCMLinedScreenFilter.h"

@implementation BCMLinedScreenFilter

- (NSString *)filterName
{
    return @"Line Screen";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputAngle"
                                                 minValue:0
                                                 maxValue:3
                                             defaultValue:0],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputScale"
                                                 minValue:0
                                                 maxValue:5
                                             defaultValue:2],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputAmount"
                                                 minValue:0
                                                 maxValue:10
                                             defaultValue:0],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputSaturation"],
        [[BCMBooleanParameter alloc] initWithParameterName:@"inputGrayscale"],
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputAngle = M_PI_4;
    self.inputScale = 1.0f;
    self.inputAmount = 4.0f;
    self.inputSaturation = 1.2f;
    self.inputGrayscale = true;
}

- (instancetype)initWithAngle:(float)angle
                        scale:(float)scale
                       amount:(float)amount
                   saturation:(float)saturation
                  isGrayscale:(bool)grayscale
{
    self = [super init];
    if (self) {
        self.inputAngle = angle;
        self.inputScale = scale;
        self.inputAmount = amount;
        self.inputSaturation = saturation;
        self.inputGrayscale = grayscale;
    }
    return self;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_lined_screen";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"angle" : @(self.inputAngle),
                                          @"scale" : @(self.inputScale),
                                          @"amount" : @(self.inputAmount),
                                          @"saturation" : @(self.inputSaturation),
                                          @"isGrayscale" : @(self.inputGrayscale)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}


@end
