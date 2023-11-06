//
//  BCMSepiaToneFilter.h
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 27/1/21.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMSepiaToneFilter : BCMBaseFilter

@property (nonatomic) float inputContrast;
@property (nonatomic) float inputExposure;
@property (nonatomic) float inputIntensity;

@end

NS_ASSUME_NONNULL_END
