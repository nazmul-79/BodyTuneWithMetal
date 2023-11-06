//
//  BCMHazeFilter.h
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 14/11/22.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMHazeFilter : BCMBaseFilter

@property (nonatomic) float inputDistance;
@property (nonatomic) float inputSlope;

@end

NS_ASSUME_NONNULL_END
