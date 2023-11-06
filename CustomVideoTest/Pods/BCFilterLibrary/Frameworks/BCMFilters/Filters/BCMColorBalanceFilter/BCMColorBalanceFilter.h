//
//  BCMColorBalanceFilter.h
//  BCFilterLibrary
//
//  Created by Tapos Datta on 18/2/20.
//  Ref : https://github.com/BradLarson/GPUImage/issues/193
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMColorBalanceFilter : BCMBaseFilter

// Color balance ranges from -1.0 to 1.0, with 0.0 as the normal level

@property (nonatomic) simd_float4 inputShadows;
@property (nonatomic) simd_float4 inputMidtones;
@property (nonatomic) simd_float4 inputHighlights;
@property (nonatomic) BOOL inputPreserveLuminosity;

@property (nonatomic) CGFloat inputShadowRed;
@property (nonatomic) CGFloat inputShadowGreen;
@property (nonatomic) CGFloat inputShadowBlue;
@property (nonatomic) CGFloat inputShadowCombined;

@property (nonatomic) CGFloat inputMidtoneRed;
@property (nonatomic) CGFloat inputMidtoneGreen;
@property (nonatomic) CGFloat inputMidtoneBlue;
@property (nonatomic) CGFloat inputMidtoneCombined;

@property (nonatomic) CGFloat inputHighlightRed;
@property (nonatomic) CGFloat inputHighlightGreen;
@property (nonatomic) CGFloat inputHighlightBlue;
@property (nonatomic) CGFloat inputHighlightCombined;
@end

NS_ASSUME_NONNULL_END
