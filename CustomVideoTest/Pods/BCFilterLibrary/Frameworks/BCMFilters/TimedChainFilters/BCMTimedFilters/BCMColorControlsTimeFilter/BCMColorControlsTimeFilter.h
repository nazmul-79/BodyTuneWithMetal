//
//  BCMColorControlsTimeFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 24/4/19.
//  Copyright © 2019 Brain Craft. All rights reserved.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMColorControlsTimeFilter : BCMTimeFilter

@property (nonatomic) float inputStartSaturation;
@property (nonatomic) float inputEndSaturation;
@property (nonatomic) float inputStartBrightness;
@property (nonatomic) float inputEndBrightness;
@property (nonatomic) float inputStartContrast;
@property (nonatomic) float inputEndContrast;

- (instancetype)initWithStarSaturation:(float)startSaturation endSaturation:(float)endSaturation;
- (instancetype)initWithStartBrightness:(float)startBrightness endBrightness:(float)endBrightness;
- (instancetype)initWithStarStartContrast:(float)startContrast endContrast:(float)endContrast;
- (instancetype)initWithStarSaturation:(float)startSaturation endSaturation:(float)endSaturation startBrightness:(float)startBrightness endBrightness:(float)endBrightness startContrast:(float)startContrast endContrast:(float)endContrast;

@end

NS_ASSUME_NONNULL_END
