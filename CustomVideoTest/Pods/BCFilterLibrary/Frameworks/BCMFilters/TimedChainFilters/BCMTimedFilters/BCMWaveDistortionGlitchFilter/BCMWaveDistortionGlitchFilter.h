//
//  BCMWaveDistortionGlitchFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/31/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMWaveDistortionGlitchFilter : BCMTimeFilter

@property (nonatomic) float inputAmount;

- (instancetype)initWithAmount:(float)amount;

@end

NS_ASSUME_NONNULL_END
