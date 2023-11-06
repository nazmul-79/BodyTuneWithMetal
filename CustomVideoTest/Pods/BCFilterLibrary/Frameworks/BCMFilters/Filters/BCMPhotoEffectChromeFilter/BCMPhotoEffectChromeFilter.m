//
//  BCMPhotoEffectChromeFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 27/1/21.
//

#import "BCMPhotoEffectChromeFilter.h"

@implementation BCMPhotoEffectChromeFilter

{
    MTIImage *lookupImage;
    BCMContrastFilter *contrastFilter;
    BCMExposureFilter *exposureFilter;
}

- (NSString *)filterName
{
    return @"Photo Effect Chrome";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputExposure = [[BCMNumberParameter alloc] initWithParameterName:@"inputExposure"];
    inputExposure.minimumValue = -100;
    inputExposure.maximumValue = 100;
    inputExposure.defaultValue = 13;
    BCMNumberParameter *inputContrast = [[BCMNumberParameter alloc] initWithParameterName:@"inputContrast"];
    inputContrast.minimumValue = -100;
    inputContrast.maximumValue = 100;
    inputContrast.defaultValue = 35;
    return @[ inputExposure, inputContrast ];
}

- (MTIImage *)getLookupImage
{
    NSURL *frameworkBundle = [NSBundle bundleForClass:[self class]].resourceURL;
    NSURL *assetBundleURL = [frameworkBundle URLByAppendingPathComponent:@"BCMetalAssets.bundle"];
    NSBundle *assetBundle = [NSBundle bundleWithURL:assetBundleURL];
    NSURL *url = [NSURL fileURLWithPath:[assetBundle pathForResource:@"bcm_photo_effect_chrome_map" ofType:@"png"]];
    return [[MTIImage alloc] initWithContentsOfURL:url options:@{MTKTextureLoaderOptionSRGB : @(NO)}];
    //    lookupImage = [lookupImage imageByUnpremultiplyingAlpha];
    //    return lookupImage;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputContrast = 35;
    self.inputExposure = 13;
    lookupImage = [self getLookupImage];
    contrastFilter = [[BCMContrastFilter alloc] init];
    exposureFilter = [[BCMExposureFilter alloc] init];
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_photo_effect_chrome";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    contrastFilter.inputContrast = self.inputContrast;
    exposureFilter.inputExposure = self.inputExposure;

    MTIImage *img = [self.class.kernel applyToInputImages:@[ self.inputImage, lookupImage ]
                                               parameters:@{}
                                  outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                                        outputPixelFormat:self.outputPixelFormat];
    exposureFilter.inputImage = img;
    contrastFilter.inputImage = exposureFilter.outputImage;
    return contrastFilter.outputImage;
}

@end
