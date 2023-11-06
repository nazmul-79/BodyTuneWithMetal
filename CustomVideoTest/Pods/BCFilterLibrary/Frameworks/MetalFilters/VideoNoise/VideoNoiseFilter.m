//
//  VideoNoiseFilter.m
//  OldCameraApp
//
//  Created by Farhad on 17/2/20.
//  Copyright © 2020 Brain Craft Ltd. All rights reserved.
//

#import "VideoNoiseFilter.h"
#import "BCMVideoOverlayFilter.h"

@interface VideoNoiseFilter ()


@property (nonatomic) MTIMaskMode maskMode;

@property (nonatomic, strong) NSURL *videoURL;

@property (nonatomic) MTIBlendMode blendMode;

@property (nonatomic) double initTime;

@property (nonatomic, strong) BCMVideoOverlayFilter *videoOverlay;

@end


@implementation VideoNoiseFilter


- (instancetype) initWithVideoURL:(NSURL *)videoURL maskMode:(MTIMaskMode)maskMode blendMode:(MTIBlendMode)blendMode inputThreshold:(float)inputThreshold{
    self = super.init;
    if(self) {
        self.initTime = CFAbsoluteTimeGetCurrent();
        AVAsset *videoAsset = [AVAsset assetWithURL:videoURL];
        self.videoDuration = (float) ((videoAsset.duration.value * 1.0) / videoAsset.duration.timescale);
        self.videoOverlay = [[BCMVideoOverlayFilter alloc] init];
        self.videoOverlay.inputOverlayURL = videoURL;
        self.videoOverlay.inputThreshold = inputThreshold;
        self.maskMode = maskMode;
        self.blendMode = blendMode;
    }
    return self;
}

- (MTIImage *)outputImage {
    if (!self.inputImage) {
        return self.inputImage;
    }
    MTIImage *outputImage = self.inputImage;

    double currentTime = CFAbsoluteTimeGetCurrent() - self.initTime;
    currentTime = currentTime - floor(currentTime / self.videoDuration) * self.videoDuration;

    self.videoOverlay.inputTime = currentTime / self.videoDuration;
    self.videoOverlay.inputImage = [[MTIImage alloc] initWithColor:MTIColorBlack sRGB:YES size:outputImage.size];

    MTIImage *overlayImage = self.videoOverlay.outputImage;

    MTIMultilayerCompositingFilter *compose = [[MTIMultilayerCompositingFilter alloc] init];
    compose.inputBackgroundImage = outputImage;
    
    compose.layers = @[
        [[MTILayer alloc] initWithContent:overlayImage
                            contentRegion:outputImage.extent
                          compositingMask:[[MTIMask alloc] initWithContent:overlayImage component:MTIColorComponentRed mode:self.maskMode]
                               layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                 position:CGPointMake(0.5, 0.5)
                                     size:CGSizeMake(1.0, 1.0)
                                 rotation:0
                                  opacity:1.0
                                blendMode:self.blendMode]
    ];
    
    outputImage = compose.outputImage;

    return outputImage;
}

@end
