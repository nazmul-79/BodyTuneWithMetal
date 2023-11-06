//
//  BCMSimpleFishEyeFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 13/7/20.
//

#import "BCMSimpleFishEyeFilter.h"

@implementation BCMSimpleFishEyeFilter

{
    MTICropFilter *cropFilter;
}

- (NSString *)filterName
{
    return @"Simple Fish Eye Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"sphereRadius"],
        [[BCMNumberParameter alloc] initWithParameterName:@"concaveRadius"]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.sphereRadius = 0.5;
    self.concaveRadius = 0.5;
    cropFilter = [[MTICropFilter alloc] init];
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_simple_fish_eye";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    CGFloat size = MIN(self.inputImage.extent.size.height,
                       self.inputImage.extent.size.width * self.concaveRadius / 0.5);

    cropFilter.inputImage = self.inputImage;
    cropFilter.cropRegion = MTICropRegionMake(CGRectMake((self.inputImage.size.width - size) / 2.0, (self.inputImage.size.height - size) / 2.0, size, size), MTICropRegionUnitPixel);
    self.inputImage = cropFilter.outputImage;

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"concaveRadius" : @(self.concaveRadius),
                                          @"sphereRadius" : @(self.sphereRadius)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
