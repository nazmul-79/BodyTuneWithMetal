//
//  BCMChromaticAbberation.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/25/20.
//

#import "BCMChromaticAbberationFilter.h"

@implementation BCMChromaticAbberationFilter

- (NSString *)filterName
{
    return @"Chromatic Abberation Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputAngle = [[BCMNumberParameter alloc] initWithParameterName:@"inputAngle"];
    inputAngle.defaultValue = 0.0;
    inputAngle.minimumValue = -2.0 * M_PI;
    inputAngle.maximumValue = 2.0 * M_PI;

    BCMNumberParameter *inputRadius = [[BCMNumberParameter alloc] initWithParameterName:@"inputRadius"];
    inputRadius.defaultValue = 0.0;
    inputRadius.minimumValue = 0;
    inputRadius.maximumValue = 1000;
    return @[ inputRadius, inputAngle ];
}

- (instancetype)initWithAngle:(float)angle radius:(float)radius
{
    self = [super init];
    if (self) {
        self.inputRadius = radius;
        self.inputAngle = angle;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputRadius = 10.0;
    self.inputAngle = 0.0;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_rgb_composite";
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    CGFloat tau = (M_PI * 2);
    CGFloat redAngle = self.inputAngle + tau;
    CGFloat greenAngle = self.inputAngle + (tau * 0.333);
    CGFloat blueAngle = self.inputAngle + (tau * 0.666);

    MTITransformFilter *transformFilterRed = [[MTITransformFilter alloc] init];
    MTITransformFilter *transformFilterGreen = [[MTITransformFilter alloc] init];
    MTITransformFilter *transformFilterBlue = [[MTITransformFilter alloc] init];

    transformFilterRed.transform = CATransform3DMakeTranslation(sin(redAngle) * self.inputRadius, cos(redAngle) * self.inputRadius, 0.0);
    transformFilterRed.inputImage = self.inputImage;

    transformFilterGreen.transform = CATransform3DMakeTranslation(sin(greenAngle) * self.inputRadius, cos(greenAngle) * self.inputRadius, 0.0);
    transformFilterGreen.inputImage = self.inputImage;

    transformFilterBlue.transform = CATransform3DMakeTranslation(sin(blueAngle) * self.inputRadius, cos(blueAngle) * self.inputRadius, 0.0);
    transformFilterBlue.inputImage = self.inputImage;

    return [self.class.kernel applyToInputImages:@[
        transformFilterRed.outputImage,
        transformFilterGreen.outputImage,
        transformFilterBlue.outputImage
    ]
                                      parameters:@{}
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
