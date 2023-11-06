//
//  BCMImageOverlayFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 4/11/21.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMImageOverlayFilter : BCMBaseFilter

@property (nonatomic, strong) NSURL *inputImageURL;
@property (nonatomic) MTIBlendMode inputBlendMode;
@property (nonatomic) float inputOpacity;
@property (nonatomic) BOOL blendWithOriginal;

@end

NS_ASSUME_NONNULL_END
