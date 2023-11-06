//
//  BCMHighlightShadowTintFilter.h
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 8/11/22.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMHighlightShadowTintFilter : BCMBaseFilter

@property (nonatomic) CGFloat inputShadowTintIntensity;
@property (nonatomic) CGFloat inputHighlightTintIntensity;
@property (nonatomic) MTIColor inputShadowTintColor;
@property (nonatomic) MTIColor inputHighlightTintColor;

@end

NS_ASSUME_NONNULL_END
