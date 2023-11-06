//
//  BCMHighlightShadowModFilter.h
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 2/3/23.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMHighlightShadowModFilter : BCMBaseFilter

@property (nonatomic) float inputRadius;
@property (nonatomic) float inputHighlight;
@property (nonatomic) float inputShadow;

@end

NS_ASSUME_NONNULL_END
