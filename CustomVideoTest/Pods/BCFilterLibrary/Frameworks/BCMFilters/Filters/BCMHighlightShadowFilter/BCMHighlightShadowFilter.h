//
//  BCMHighlightShadowFilter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 2/12/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMHighlightShadowFilter : BCMBaseFilter

@property (nonatomic) float inputHighlight;
@property (nonatomic) float inputShadow;

@end

NS_ASSUME_NONNULL_END
