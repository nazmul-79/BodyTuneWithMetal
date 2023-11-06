//
//  BCMRandomGlitchFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/30/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMRandomGlitchFilter : BCMBaseFilter

// TODO: Examine property
@property (nonatomic) int inputImageHeight;
@property (nonatomic) float inputAmount;
@property (nonatomic) int inputGlitchHeight;

- (instancetype)initWithImageHeight:(int)imageHeight amount:(float)amount glitchHeight:(int)glitchHeight;

@end

NS_ASSUME_NONNULL_END
