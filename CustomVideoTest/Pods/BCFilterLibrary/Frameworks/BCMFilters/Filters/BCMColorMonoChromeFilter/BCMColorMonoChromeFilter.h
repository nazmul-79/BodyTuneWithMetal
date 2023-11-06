//
//  BCMColorMonoChromeFilter.h
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 13/7/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMColorMonoChromeFilter : BCMBaseFilter

@property (nonatomic) MTIColor inputChromaColor;
@property (nonatomic) float inputIntensity;

@end

NS_ASSUME_NONNULL_END
