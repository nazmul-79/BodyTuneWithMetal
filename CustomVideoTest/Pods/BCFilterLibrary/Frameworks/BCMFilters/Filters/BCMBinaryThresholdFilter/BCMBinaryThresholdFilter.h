//
//  BCMBinaryThresholdFilter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 5/8/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMBinaryThresholdFilter : BCMBaseFilter

@property (nonatomic) float inputThreshold;

- (instancetype)initWithThreshold:(float)threshold;

@end

NS_ASSUME_NONNULL_END
