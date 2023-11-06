//
//  BCMOldTemperature.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 7/12/22.
//

#import "BCMOldTemperature.h"

@implementation BCMOldTemperature

- (NSString *)filterName
{
    return @"Old Temperature Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputTemperature = [[BCMNumberParameter alloc] initWithParameterName:@"inputTemperature"];
    inputTemperature.minimumValue = -1;
    inputTemperature.maximumValue = 1;
    inputTemperature.defaultValue = 0;

    return @[ inputTemperature ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputTemperature = 0;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_old_temperature";
}

- (MTIImage *)outputImage
{
    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"temperature" : @(self.inputTemperature),
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
