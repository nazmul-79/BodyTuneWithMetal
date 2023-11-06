//
//  VideoNoiseFilter.h
//  OldCameraApp
//
//  Created by Farhad on 17/2/20.
//  Copyright © 2020 Brain Craft Ltd. All rights reserved.
//

#import <Foundation/Foundation.h>
@import MetalPetal;

NS_ASSUME_NONNULL_BEGIN

@interface VideoNoiseFilter : MTIUnaryImageRenderingFilter

@property (nonatomic) float videoDuration;

- (instancetype) initWithVideoURL:(NSURL *)videoURL maskMode:(MTIMaskMode)maskMode blendMode:(MTIBlendMode)blendMode inputThreshold:(float)inputThreshold;

@end

NS_ASSUME_NONNULL_END
