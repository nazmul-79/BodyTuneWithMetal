//
//  BCMNoirFilter.m
//  BCFilterLibrary
//
//  Created by Tapos Datta on 16/2/20.
//

#import "BCMNoirFilter.h"

@interface BCMNoirFilter ()

@property (nonatomic, strong) MTIImage *noir_Vintage_map;

@end


@implementation BCMNoirFilter

- (NSString *)filterName
{
    return @"Noir Filter";
}

- (void)setDefaults
{
    [super setDefaults];
    NSURL *frameworkBundle = [NSBundle bundleForClass:[self class]].resourceURL;
    NSURL *assetBundleURL = [frameworkBundle URLByAppendingPathComponent:@"BCMetalAssets.bundle"];
    NSBundle *assetBundle = [NSBundle bundleWithURL:assetBundleURL];
    NSURL *url = [NSURL fileURLWithPath:[assetBundle pathForResource:@"bcm_noir_vintage_map" ofType:@"png"]];
    self.noir_Vintage_map = [[MTIImage alloc] initWithContentsOfURL:url options:@{MTKTextureLoaderOptionSRGB : @(NO)}];
    self.noir_Vintage_map = [self.noir_Vintage_map imageByUnpremultiplyingAlpha];
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[];
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_noir_filter";
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    return [self.class.kernel applyToInputImages:@[ self.inputImage, self.noir_Vintage_map ]
                                      parameters:@{}
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}


@end
