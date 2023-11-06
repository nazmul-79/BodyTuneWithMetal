//
//  BCMSimpleFishEyeFilter.h
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 13/7/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMSimpleFishEyeFilter : BCMBaseFilter

@property (nonatomic) float sphereRadius;
@property (nonatomic) float concaveRadius;

@end

NS_ASSUME_NONNULL_END
