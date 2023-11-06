//
//  MTRGBChannelCompositing.m
//  FilterCamera
//
//  Created by Nafis Ahmed on 1/28/19.
//  Copyright © 2019 Nafis Ahmed. All rights reserved.
//

#import "MTRGBChannelCompositing.h"
#import "BCMFilters.h"

@implementation MTRCChannelCompositing

@synthesize outputPixelFormat = _outputPixelFormat;

- (instancetype)init
{
    self = [super init];
    if (self) {
        
    }
    return self;
}

- (MTIImage *)outputImage {
    if (!self.inputRedImage || !self.inputCyanImage) {
        return nil;
    }
    MTIColorMatrixFilter *redColorFilter = [[MTIColorMatrixFilter alloc] init];
    redColorFilter.inputImage = self.inputRedImage;
    MTIColorMatrix redBias = MTIColorMatrixIdentity;
    redBias.bias[0] = 1;
    redColorFilter.colorMatrix = redBias;
    MTIImage *redImage = redColorFilter.outputImage;
    
    // ColorMatrix uses RGBA, Cyan = (0, G, B)
    
    MTIColorMatrixFilter *cyanColorFilter = [[MTIColorMatrixFilter alloc] init];
    cyanColorFilter.inputImage = self.inputCyanImage;
    MTIColorMatrix cyanBias = MTIColorMatrixIdentity;
    cyanBias.bias[1] = 1;
    cyanBias.bias[2] = 1;
    cyanColorFilter.colorMatrix = cyanBias;
    MTIImage *cyanImage = cyanColorFilter.outputImage;
    
    MTIMultilayerCompositingFilter *compositeFilter = [[MTIMultilayerCompositingFilter alloc] init];
    compositeFilter.inputBackgroundImage = redImage;
    compositeFilter.layers = @[
                               [[MTILayer alloc] initWithContent:cyanImage layoutUnit:MTILayerLayoutUnitPixel position:CGPointMake(self.inputRedImage.size.width / 2, self.inputRedImage.size.height / 2) size:self.inputRedImage.size rotation:0.0 opacity:1.0 blendMode:MTIBlendModeDarken]
                               ];
    return compositeFilter.outputImage;
}

@end
