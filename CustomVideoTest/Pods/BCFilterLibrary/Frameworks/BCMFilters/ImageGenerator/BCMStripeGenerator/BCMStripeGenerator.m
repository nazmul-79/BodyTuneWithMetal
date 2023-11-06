//
//  BCMStripeGenerator.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 5/31/21.
//

#import "BCMStripeGenerator.h"

@implementation BCMStripeGenerator

- (NSString *)filterName
{
    return @"Stripe Generator";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    BCMCGSizeParameter *inputGeneratedImageSize = [[BCMCGSizeParameter alloc] initWithParameterName:@"inputGeneratedImageSize"];
    BCMCGPointParameter *inputCenter = [[BCMCGPointParameter alloc] initWithParameterName:@"inputCenter"];
    BCMMTIColorParameter *inputColor0 = [[BCMMTIColorParameter alloc] initWithParameterName:@"inputColor0"];
    BCMMTIColorParameter *inputColor1 = [[BCMMTIColorParameter alloc] initWithParameterName:@"inputColor1"];
    BCMNumberParameter *inputWidth = [[BCMNumberParameter alloc] initWithParameterName:@"inputWidth"];
    BCMNumberParameter *inputAngle = [[BCMNumberParameter alloc] initWithParameterName:@"inputAngle"];
    [parameters addObjectsFromArray:@[ inputGeneratedImageSize, inputCenter, inputColor0, inputColor1, inputWidth, inputAngle ]];
    return parameters;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputGeneratedImageSize = CGSizeMake(300, 300);
    self.inputCenter = CGPointMake(150, 150);
    self.inputColor0 = MTIColorBlack;
    self.inputColor1 = MTIColorWhite;
    self.inputWidth = 80;
    self.inputAngle = 0.0;
}

- (instancetype)initWithSize:(CGSize)imageSize
                  stripWidth:(float)width
                      center:(CGPoint)center
                       angle:(float)angle
{
    return [self initWithSize:imageSize stripWidth:width center:center angle:angle color0:MTIColorBlack color1:MTIColorWhite];
}

- (instancetype)initWithSize:(CGSize)imageSize
                  stripWidth:(float)width
                      center:(CGPoint)center
                       angle:(float)angle
                      color0:(MTIColor)color0
                      color1:(MTIColor)color1
{
    if (self = [super init]) {
        self.inputGeneratedImageSize = imageSize;
        self.inputWidth = width;
        self.inputCenter = center;
        self.inputAngle = angle;
        self.inputColor0 = color0;
        self.inputColor1 = color1;
    }
    return self;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_stripes_generator";
}

- (MTIImage *)outputImage
{
    MTIVector *offset = [MTIVector vectorWithX:self.inputCenter.x Y:self.inputCenter.y];
    MTIVector *color0 = [MTIVector vectorWithFloat4:MTIColorToFloat4(self.inputColor0)];
    MTIVector *color1 = [MTIVector vectorWithFloat4:MTIColorToFloat4(self.inputColor1)];
    float imageWidth = self.inputGeneratedImageSize.width;
    float imageHeight = self.inputGeneratedImageSize.height;
    return [self.class.kernel applyToInputImages:@[]
                                      parameters:@{
                                          @"offset" : offset,
                                          @"color0" : color0,
                                          @"color1" : color1,
                                          @"width" : @(self.inputWidth),
                                          @"angle" : @(-self.inputAngle),
                                          @"imageWidth" : @(imageWidth),
                                          @"imageHeight" : @(imageHeight)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputGeneratedImageSize)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
