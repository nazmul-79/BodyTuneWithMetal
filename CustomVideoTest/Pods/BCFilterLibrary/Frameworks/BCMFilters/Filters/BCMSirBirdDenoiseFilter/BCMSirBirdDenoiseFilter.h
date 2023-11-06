//
//  BCMSirBirdDenoiseFilter.h
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 2/4/23.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMSirBirdDenoiseFilter : BCMBaseFilter

@property (nonatomic) CGFloat inputSampleRate;          // HIGHER = NICER = SLOWER
@property (nonatomic) CGFloat inputDistributionBias;    // between 0. and 1.
@property (nonatomic) CGFloat inputPixelMultiplier;     // between 1. and 3. (keep low)
@property (nonatomic) CGFloat inputInverseHueTolerance; // (2. - 30.)

@end

NS_ASSUME_NONNULL_END
