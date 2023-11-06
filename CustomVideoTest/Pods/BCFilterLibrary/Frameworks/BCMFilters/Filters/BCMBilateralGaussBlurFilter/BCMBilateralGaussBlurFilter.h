//
//  BCMBilateralGaussBlurFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/29/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMBilateralGaussBlurFilter : BCMBaseFilter

@property (nonatomic) float inputDistanceNormalizationFactor;
@property (nonatomic) float inputStepOffset;

@end

NS_ASSUME_NONNULL_END
