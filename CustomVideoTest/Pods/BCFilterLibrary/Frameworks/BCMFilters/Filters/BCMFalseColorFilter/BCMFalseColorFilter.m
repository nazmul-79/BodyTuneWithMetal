//
//  BCMFalseColorFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 9/7/20.
//

#import "BCMFalseColorFilter.h"

@implementation BCMFalseColorFilter

- (NSString *)filterName
{
    return @"False Color Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMMTIColorParameter alloc] initWithParameterName:@"firstColor"],
        [[BCMMTIColorParameter alloc] initWithParameterName:@"secondColor"]
    ];
}

- (instancetype)initFilterWithFirstColor:(MTIColor)firstColor
                             secondColor:(MTIColor)secondColor
{
    self = [super init];
    if (self) {
        self.firstColor = firstColor;
        self.secondColor = secondColor;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.firstColor = MTIColorMake(1, 0, 0, 1);
    self.secondColor = MTIColorMake(0, 0, 1, 1);
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_false_color";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    MTIVector *firstColorVector = [MTIVector vectorWithFloat4:MTIColorToFloat4(self.firstColor)];
    MTIVector *secondColorVector = [MTIVector vectorWithFloat4:MTIColorToFloat4(self.secondColor)];
    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"firstColor" : firstColorVector,
                                          @"secondColor" : secondColorVector,
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
