//
//  BCMVideoOverlay.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 4/8/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMVideoOverlayFilter : BCMTimeFilter

@property (nonatomic, strong, nullable) NSURL *inputOverlayURL;
@property (nonatomic) MTIBlendMode inputOverlayBlendMode;
@property (nonatomic) float inputThreshold;
@property (nonatomic) float inputOpacity;

- (float)getVideoDuration;

- (instancetype)initWithOverlayUrl:(NSURL *)overlayUrl
                  overlayBlendMode:(MTIBlendMode)overlayBlendMode
                         threshold:(float)threshold
                           opacity:(float)opacity;

@end

NS_ASSUME_NONNULL_END
