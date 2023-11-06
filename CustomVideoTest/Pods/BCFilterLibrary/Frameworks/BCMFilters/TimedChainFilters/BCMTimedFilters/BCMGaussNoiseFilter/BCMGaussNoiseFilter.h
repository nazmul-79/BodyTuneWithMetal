//
//  BCMGaussNoiseFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 2/15/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMGaussNoiseFilter : BCMTimeFilter

@property (nonatomic) float inputMean;
@property (nonatomic) float inputSTDDeviation;

- (instancetype)initWithMean:(float)mean stdDeviation:(float)stdDeviation;

@end

NS_ASSUME_NONNULL_END
