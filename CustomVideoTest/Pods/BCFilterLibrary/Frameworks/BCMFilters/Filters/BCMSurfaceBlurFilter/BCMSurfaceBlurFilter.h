//
//  BCMSurfaceBlurFilter.h
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 27/2/23.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMSurfaceBlurFilter : BCMBaseFilter

@property (nonatomic) int inputRadius;
@property (nonatomic) float inputThreshold;

@end

NS_ASSUME_NONNULL_END
