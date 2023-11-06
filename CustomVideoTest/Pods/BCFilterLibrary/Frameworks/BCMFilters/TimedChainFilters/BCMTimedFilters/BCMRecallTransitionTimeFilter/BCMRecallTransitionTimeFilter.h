//
//  BCMRecallTransitionTimeFilter.h
//  BCFilterLibrary
//
//  Created by Dey Device 6 on 1/3/22.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMRecallTransitionTimeFilter : BCMTimeFilter

@property (nonatomic) float inputAmplitude;
@property (nonatomic) float inputSpeed;

- (instancetype)initWithSpeed:(float)speed andAmplitude:(float)amplitude;

@end

NS_ASSUME_NONNULL_END
