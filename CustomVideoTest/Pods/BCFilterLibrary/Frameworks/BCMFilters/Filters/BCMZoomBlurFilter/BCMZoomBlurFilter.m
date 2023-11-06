//
//  BCMZoomBlurFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 6/7/20.
//

#import "BCMZoomBlurFilter.h"

@implementation BCMZoomBlurFilter

- (NSString *)filterName
{
    return @"Zoom Blur Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputBlurRadius = [[BCMNumberParameter alloc] initWithParameterName:@"inputBlurRadius"];
    inputBlurRadius.minimumValue = 0;
    inputBlurRadius.maximumValue = 1000;
    inputBlurRadius.defaultValue = 50;
    return @[
        [[BCMCGPointParameter alloc] initWithParameterName:@"inputBlurCenter"],
        inputBlurRadius
    ];
}

- (instancetype)initWithCenter:(CGPoint)center blurRadius:(float)blurRadius
{
    self = [super init];
    if (self) {
        self.inputBlurCenter = center;
        self.inputBlurRadius = blurRadius;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputBlurCenter = CGPointMake(0.5, 0.5);
    self.inputBlurRadius = 5;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_zoom_blur";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"blurCenter" : [MTIVector vectorWithCGPoint:self.inputBlurCenter],
                                          @"blurSize" : @(self.inputBlurRadius)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
