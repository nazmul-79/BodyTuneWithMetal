//
//  BCMMixGrainFilter.h
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Build Upload on 17/5/23.
//

#import "BCMFilterEnums.h"
#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMMixGrainFilter : BCMBaseFilter
@property (nonatomic) CGFloat inputAmount;
@property (nonatomic) CGFloat inputIntensity;
@property (nonatomic) CGFloat inputHighlight;
@property (nonatomic) CGFloat inputSharpness;

@property (nonatomic) MTIBlendMode inputBlendMode;
@property (nonatomic) BOOL inputUniform;
@property (nonatomic) BOOL inputSmoothness;
@end

NS_ASSUME_NONNULL_END
