//
//  BCMCAbbRotateTimeFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/25/20.
//

#import "BCMCAbbRotateTimeFilter.h"

@implementation BCMCAbbRotateTimeFilter

- (NSString *)filterName
{
    return @"CAbb Rotate Time Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];

    BCMNumberParameter *inputAngle = [[BCMNumberParameter alloc] initWithParameterName:@"inputAngle"];
    inputAngle.defaultValue = 0.0;
    inputAngle.minimumValue = -2.0 * M_PI;
    inputAngle.maximumValue = 2.0 * M_PI;

    BCMNumberParameter *inputRadius = [[BCMNumberParameter alloc] initWithParameterName:@"inputRadius"];
    inputRadius.defaultValue = 0.0;
    inputRadius.minimumValue = 0;
    inputRadius.maximumValue = 1000;

    [parameters addObjectsFromArray:@[
        inputRadius,
        inputAngle,
    ]];
    return parameters;
}

- (instancetype)initWithAngle:(float)angle radius:(float)radius
{
    self = [super init];
    if (self) {
        self.inputAngle = angle;
        self.inputRadius = radius;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputAngle = 0.0;
    self.inputRadius = 40;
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

    float currentRadius = sin(self.inputTime * M_PI) * self.inputRadius;
    float currentAngle = sin(self.inputTime * M_PI) * self.inputAngle;

    float tau = (M_PI * 2);
    float redAngle = currentAngle + tau;
    float greenAngle = currentAngle + (tau * 0.333);
    float blueAngle = currentAngle + (tau * 0.666);

    BCMMirrorTileFilter *redFilter = [[BCMMirrorTileFilter alloc] initWithScale:1.0 offset:CGPointMake(sin(redAngle) * currentRadius, cos(redAngle) * currentRadius) angle:currentAngle];
    redFilter.inputImage = self.inputImage;
    MTIImage *inputRedImage = redFilter.outputImage;

    BCMMirrorTileFilter *greenFilter = [[BCMMirrorTileFilter alloc] initWithScale:1.0 offset:CGPointMake(sin(greenAngle) * currentRadius, cos(greenAngle) * currentRadius) angle:currentAngle];
    greenFilter.inputImage = self.inputImage;
    MTIImage *inputGreenImage = greenFilter.outputImage;

    BCMMirrorTileFilter *blueFilter = [[BCMMirrorTileFilter alloc] initWithScale:1.0 offset:CGPointMake(sin(blueAngle) * currentRadius, cos(blueAngle) * currentRadius) angle:currentAngle];
    blueFilter.inputImage = self.inputImage;
    MTIImage *inputBlueImage = blueFilter.outputImage;

    return [self.class.kernel applyToInputImages:@[ inputRedImage, inputGreenImage, inputBlueImage ]
                                      parameters:@{}
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
