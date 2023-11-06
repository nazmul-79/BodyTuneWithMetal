//
//  BCMLevelFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 13/7/20.
//

#import "BCMLevelFilter.h"

@implementation BCMLevelFilter

- (NSString *)filterName
{
    return @"Level Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"minInputLevel"],
        [[BCMNumberParameter alloc] initWithParameterName:@"maxInputLevel"],
        [[BCMNumberParameter alloc] initWithParameterName:@"gammaValue"
                                                 minValue:0
                                                 maxValue:1
                                             defaultValue:0.3]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.minInputLevel = 0.0;
    self.maxInputLevel = 1.0;
    self.gammaValue = 0.3;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_level";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"minInputLevel" : @(self.minInputLevel),
                                          @"maxInputLevel" : @(self.maxInputLevel),
                                          @"gammaValue" : @(self.gammaValue)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
