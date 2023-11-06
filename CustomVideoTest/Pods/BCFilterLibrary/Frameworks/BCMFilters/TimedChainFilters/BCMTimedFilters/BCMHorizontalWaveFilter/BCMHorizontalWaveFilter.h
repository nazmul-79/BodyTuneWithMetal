//
//  BCMHorizontalWaveFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/31/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMHorizontalWaveFilter : BCMTimeFilter

@property (nonatomic) float inputStartWaveNumber;
@property (nonatomic) float inputEndWaveNumber;

- (instancetype)initWithStartWaveNumber:(float)startWaveNumber endWaveNumber:(float)endWaveNumber;

@end

NS_ASSUME_NONNULL_END
