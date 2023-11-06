//
//  BCMZoomBlurFilter.h
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 6/7/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMZoomBlurFilter : BCMBaseFilter

@property (nonatomic) CGPoint inputBlurCenter;
@property (nonatomic) float inputBlurRadius;

- (instancetype)initWithCenter:(CGPoint)center blurRadius:(float)blurRadius;

@end

NS_ASSUME_NONNULL_END
