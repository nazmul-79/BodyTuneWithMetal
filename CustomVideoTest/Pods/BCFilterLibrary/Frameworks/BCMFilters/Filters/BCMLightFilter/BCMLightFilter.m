//
//  BCMOnboardFilter.m
//  BCFilterLibraryDemo
//
//  Created by Rafik Farhad on 3/12/20.
//  Copyright © 2020 kazi-nayeem. All rights reserved.
//

#import "BCMLightFilter.h"

@implementation BCMLightFilter

- (NSString *)filterName
{
    return @"Light Filter";
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_light";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputLight = [[BCMNumberParameter alloc] initWithParameterName:@"inputLight"];
    inputLight.minimumValue = -100;
    inputLight.maximumValue = 100;
    inputLight.defaultValue = 0;

    return @[ inputLight ];
}
- (void)setDefaults
{
    [super setDefaults];
    self.inputLight = 0;
}

- (MTIImage *)outputImage
{
    if (self.inputImage == nil) {
        return self.inputImage;
    }

    float relativeLight = (self.inputLight + 100) / 100.0;

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"light" : @(relativeLight),
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
