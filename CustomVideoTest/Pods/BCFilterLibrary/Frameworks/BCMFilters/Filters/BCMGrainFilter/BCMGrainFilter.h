//
//  BCMGrainFilter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 20/12/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMGrainFilter : BCMBaseFilter

@property (nonatomic) float inputSize;

@property (nonatomic) float inputRoughness;

@property (nonatomic) float inputAmount;

@end

NS_ASSUME_NONNULL_END
