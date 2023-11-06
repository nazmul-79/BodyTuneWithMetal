//
//  BCMImageOverlayFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 4/11/21.
//

#import "BCMImageOverlayFilter.h"

@interface BCMImageOverlayFilter ()

@property (nonatomic, strong) MTIImage *overlayImage;

@end

@implementation BCMImageOverlayFilter

- (NSString *)filterName
{
    return @"Image Overlay";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    [parameters addObjectsFromArray:@[
        [[BCMFileURLParameter alloc] initWithParameterName:@"inputImageURL"
                                                  fileType:BCMFileTypeImage],
        [[BCMEnumParameter alloc] initWithParameterName:@"inputBlendMode"
                                        withStringEnums:MTIBlendModes.allModes],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputOpacity"
                                                 minValue:0
                                                 maxValue:1
                                             defaultValue:1],
        [[BCMBooleanParameter alloc] initWithParameterName:@"blendWithOriginal"]
    ]];
    return parameters;
}

- (void)setDefaults
{
    self.inputBlendMode = MTIBlendModeNormal;
    self.inputOpacity = 1.0;
    self.blendWithOriginal = NO;
}

- (void)setInputImageURL:(NSURL *)inputImageURL
{
    _inputImageURL = inputImageURL;
    MTIImage *image = [[MTIImage alloc] initWithContentsOfURL:self.inputImageURL
                                                      options:@{
                                                          MTKTextureLoaderOptionSRGB : @(NO)
                                                      }];
    self.overlayImage = [image imageByUnpremultiplyingAlpha];
}

- (MTIImage *)outputImage
{
    if (!self.inputImage || !self.inputBlendMode) {
        return self.inputImage;
    }

    if (self.blendWithOriginal) {
        self.overlayImage = self.inputImage;
    } else {
        if (!self.inputImageURL || !self.overlayImage) {
            return self.inputImage;
        }
    }

    MTIBlendFilter *blendFilter = [[MTIBlendFilter alloc] initWithBlendMode:self.inputBlendMode];
    blendFilter.inputBackgroundImage = self.inputImage;
    blendFilter.inputImage = self.overlayImage;
    blendFilter.intensity = self.inputOpacity;
    return blendFilter.outputImage;
}

@end
