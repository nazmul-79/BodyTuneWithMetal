//
//  BCMWhiteBalanceFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 14/11/22.
//

#import "BCMWhiteBalanceFilter.h"

@implementation BCMWhiteBalanceFilter

- (NSString *)filterName
{
    return @"White Balance Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *temperature = [[BCMNumberParameter alloc] initWithParameterName:@"inputTemperature"
                                                                               minValue:4000
                                                                               maxValue:7000
                                                                           defaultValue:5000];
    BCMNumberParameter *tint = [[BCMNumberParameter alloc] initWithParameterName:@"inputTint"
                                                                        minValue:-200
                                                                        maxValue:200
                                                                    defaultValue:0];
    return @[ temperature, tint ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputTemperature = 5000.0;
    self.inputTint = 0.0;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_white_balance";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    CGFloat ctemp = self.inputTemperature < 5000.0 ? 0.0004 * (self.inputTemperature - 5000.0) : 0.00006 * (self.inputTemperature - 5000.0);
    CGFloat ctint = self.inputTint / 100.0;

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"inputTemperature" : @(ctemp),
                                          @"inputTint" : @(ctint)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
