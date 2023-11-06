//
//  BCMRetroPixelleteFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 22/2/23.
//

#import "BCMRetroPixelleteFilter.h"

@implementation BCMRetroPixelleteFilter

- (NSString *)filterName
{
    return @"Test Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputPixelSize"
                                                 minValue:0.0
                                                 maxValue:0.1
                                             defaultValue:0],
        [[BCMNumberParameter alloc] initWithParameterName:@"iputSubpixelSize"
                                                 minValue:0.0
                                                 maxValue:0.01
                                             defaultValue:0]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputPixelSize = 0.010826;
    self.iputSubpixelSize = 0.000579;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"test_shader";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    NSLog(@"pixel size %f subpixel size %f", self.inputPixelSize, self.iputSubpixelSize);

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"inputPixelSize" : @(self.inputPixelSize),
                                          @"iputSubpixelSize" : @(self.iputSubpixelSize)

                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
