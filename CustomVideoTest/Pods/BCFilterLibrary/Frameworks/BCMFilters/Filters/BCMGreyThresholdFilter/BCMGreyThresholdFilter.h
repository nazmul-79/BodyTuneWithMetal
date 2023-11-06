//
//  BCMGreyThresholdFilter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 4/8/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMGreyThresholdFilter : BCMBaseFilter

@property (nonatomic) float inputThreshold;

- (instancetype)initWithThreshold:(float)threshold;

@end

NS_ASSUME_NONNULL_END
