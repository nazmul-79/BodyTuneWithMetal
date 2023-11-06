//
//  BCMCIMotionBlurFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/22/21.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMCIMotionBlurFilter : BCMBaseFilter

@property (nonatomic) float inputRadius;
@property (nonatomic) float inputAngle;

@end

NS_ASSUME_NONNULL_END
