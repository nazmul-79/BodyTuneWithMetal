//
//  BCMHazeFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 14/11/22.
//

#import "BCMHazeFilter.h"

@implementation BCMHazeFilter

- (NSString *)filterName
{
    return @"Haze Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputDis = [[BCMNumberParameter alloc] initWithParameterName:@"inputDistance"
                                                                            minValue:-0.5
                                                                            maxValue:0.5
                                                                        defaultValue:0];
    BCMNumberParameter *inputSlop = [[BCMNumberParameter alloc] initWithParameterName:@"inputSlope"
                                                                             minValue:-0.5
                                                                             maxValue:0.5
                                                                         defaultValue:0];

    return @[
        inputDis,
        inputSlop,
    ];
}
- (void)setDefaults
{
    [super setDefaults];
    self.inputDistance = 0;
    self.inputSlope = 0;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_haze_filter";
}

- (MTIImage *)outputImage
{
    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"distance" : @(self.inputDistance),
                                          @"slope" : @(self.inputSlope),
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
