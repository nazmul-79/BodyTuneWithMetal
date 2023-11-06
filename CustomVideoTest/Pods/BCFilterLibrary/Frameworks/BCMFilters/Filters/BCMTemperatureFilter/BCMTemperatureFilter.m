//
//  BCMTemperatureFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 10/12/20.
//

#import "BCMTemperatureFilter.h"

@implementation BCMTemperatureFilter

- (NSString *)filterName
{
    return @"Temperature Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputTemperature = [[BCMNumberParameter alloc] initWithParameterName:@"inputTemperature" minValue:4000 maxValue:7000 defaultValue:5000];
    return @[ inputTemperature ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputTemperature = 5000;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_temperature";
}

- (MTIImage *)outputImage
{
    if (self.inputImage == nil) {
        return self.inputImage;
    }
    CGFloat ctemp = self.inputTemperature < 5000.0 ? 0.0004 * (self.inputTemperature - 5000.0) : 0.00006 * (self.inputTemperature - 5000.0);
    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"temperature" : @(ctemp),
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
