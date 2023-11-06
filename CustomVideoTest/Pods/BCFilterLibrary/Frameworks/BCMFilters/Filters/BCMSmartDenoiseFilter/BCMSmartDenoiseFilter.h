//
//  BCMSmartDenoiseFilter.h
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 26/2/23.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMSmartDenoiseFilter : BCMBaseFilter

@property (nonatomic) float inputSigma;
@property (nonatomic) float inputKSigma;
@property (nonatomic) float inputThreshold;

@end

NS_ASSUME_NONNULL_END
