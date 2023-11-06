//
//  BCMScanPhotoFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 16/2/23.
//

#import "BCMScanPhotoFilter.h"

@implementation BCMScanPhotoFilter

- (NSString *)filterName
{
    return @"Scan Photo Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputWidth"
                                                 minValue:0
                                                 maxValue:1
                                             defaultValue:0.5],
        [[BCMEnumParameter alloc] initWithParameterName:@"inputDirection"
                                     withNumberEnumDict:@{
                                         @"left" : @(BCMScanLeft),
                                         @"right" : @(BCMScanRight),
                                         @"top" : @(BCMScanTop),
                                         @"bottom" : @(BCMScanBottom),
                                     }]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputWidth = 0.5;
    self.inputDirection = BCMScanLeft;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_scan_photo";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"inputWidth" : @(self.inputWidth),
                                          @"inputDirection" : @(self.inputDirection)

                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}


@end
