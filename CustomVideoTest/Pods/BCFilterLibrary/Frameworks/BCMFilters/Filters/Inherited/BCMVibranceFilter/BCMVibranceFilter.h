//
//  BCMVibranceFilter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 3/12/20.
//

#import "BCMFilters.h"
#import "BCMIncludesMTIFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMVibranceFilter : BCMIncludesMTIFilter

@property (nonatomic) float inputAmount;

@property (nonatomic) simd_float3 inputGrayColorTransform;

@property (nonatomic) BOOL inputAvoidsSaturatingSkinTones;

@end

NS_ASSUME_NONNULL_END
