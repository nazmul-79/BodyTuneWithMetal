//
//  BCMToonFilter.h
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 15/9/22.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMToonFilter : BCMBaseFilter

@property (nonatomic) CGFloat inputThreshold;
@property (nonatomic) CGFloat quantizationLevels;
@property (nonatomic) CGFloat inputToonLevel;
@property (nonatomic) CGFloat inputStep;

@end

NS_ASSUME_NONNULL_END
