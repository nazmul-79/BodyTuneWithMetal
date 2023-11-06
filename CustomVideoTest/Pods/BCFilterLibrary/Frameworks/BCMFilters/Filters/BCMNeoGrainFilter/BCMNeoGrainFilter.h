//
//  BCMNeoGrainFilter.h
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 17/5/23.
//

#import "BCMFilterEnums.h"
#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMNeoGrainFilter : BCMBaseFilter

@property (nonatomic) CGFloat inputElapsedTime;
@property (nonatomic) CGFloat inputIntensity;
@property (nonatomic) CGFloat inputGaussMean;
@property (nonatomic) CGFloat inputGaussVariance;
@property (nonatomic) BCMNeoGrainBlendMode inputBlendMode;


@end

NS_ASSUME_NONNULL_END
