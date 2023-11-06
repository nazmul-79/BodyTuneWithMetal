//
//  BCMHighPassSkinSmoothingFilter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 21/01/21.
//

#import "BCMFilters.h"
#import "BCMIncludesMTIFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMHighPassSkinSmoothingFilter : BCMIncludesMTIFilter

@property (nonatomic) float inputRadius;

@property (nonatomic) float inputAmount;

@property (nonatomic) NSArray<MTIVector *> *inputToneCurvePoints;

@end

NS_ASSUME_NONNULL_END
