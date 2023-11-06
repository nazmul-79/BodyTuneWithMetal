//
//  BCMEmbossFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 9/4/23.
//

#import "BCMEmbossFilter.h"

@implementation BCMEmbossFilter

- (NSString *)filterName
{
    return @"Emboss Filter";
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_emboss_filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputIntensity"
                                                 minValue:0
                                                 maxValue:1
                                             defaultValue:0.5]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputIntensity = 0.5;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"inputIntensity" : @(self.inputIntensity)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}


@end
