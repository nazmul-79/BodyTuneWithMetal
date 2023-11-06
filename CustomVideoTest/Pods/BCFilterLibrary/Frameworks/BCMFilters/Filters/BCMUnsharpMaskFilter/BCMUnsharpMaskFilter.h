//
//  BCMUnsharpMaskFilter.h
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 25/1/21.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMUnsharpMaskFilter : BCMBaseFilter

@property (nonatomic) float inputRadius;
@property (nonatomic) float inputThreshold;
@property (nonatomic) float inputScale;

@end

NS_ASSUME_NONNULL_END
