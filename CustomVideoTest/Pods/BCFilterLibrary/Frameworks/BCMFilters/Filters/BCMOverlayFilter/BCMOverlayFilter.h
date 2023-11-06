//
//  BCMOverlayFilter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 4/8/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMOverlayFilter : BCMBaseFilter

@property (nonatomic, strong) MTIImage *inputOverlayImage;
@property (nonatomic) float inputThreshold;
@property (nonatomic) MTIBlendMode inputOverlayBlendMode;
@property (nonatomic) float inputOpacity;

@end

NS_ASSUME_NONNULL_END
