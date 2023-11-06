//
//  BCMUnsharpMaskFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 25/1/21.
//

#import "BCMUnsharpMaskFilter.h"

@implementation BCMUnsharpMaskFilter {
    MTIMPSUnsharpMaskFilter *internalFilter;
}

- (NSString *)filterName
{
    return @"Unsharp Mask";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputRadius = [[BCMNumberParameter alloc] initWithParameterName:@"inputRadius"];
    inputRadius.minimumValue = 0;
    inputRadius.maximumValue = 100;
    inputRadius.defaultValue = 10;
    BCMNumberParameter *inputThreshold = [[BCMNumberParameter alloc] initWithParameterName:@"inputThreshold"];
    inputThreshold.minimumValue = 0;
    inputThreshold.maximumValue = 1;
    inputThreshold.defaultValue = 0;
    BCMNumberParameter *inputScale = [[BCMNumberParameter alloc] initWithParameterName:@"inputScale"];
    inputScale.minimumValue = 0;
    inputScale.maximumValue = 1;
    inputScale.defaultValue = 0.5;

    return @[ inputRadius, inputScale, inputThreshold ];
}

- (void)setDefaults
{
    [super setDefaults];
    internalFilter = [[MTIMPSUnsharpMaskFilter alloc] init];
    self.inputRadius = 10;
    self.inputScale = 0.5;
    self.inputThreshold = 0;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return nil;
    }
    internalFilter.inputImage = self.inputImage;
    internalFilter.radius = self.inputRadius;
    internalFilter.scale = self.inputScale;
    internalFilter.threshold = self.inputThreshold;
    return internalFilter.outputImage;
}


@end
