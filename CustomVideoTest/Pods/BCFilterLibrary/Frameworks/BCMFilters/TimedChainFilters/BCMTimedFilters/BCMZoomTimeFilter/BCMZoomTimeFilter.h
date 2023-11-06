//
//  BCMZoomTimeFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 9/8/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMZoomTimeFilter : BCMTimeFilter

@property (nonatomic) float inputLowZoomLevel;
@property (nonatomic) float inputHighZoomLevel;

- (instancetype)initWithLowZoomLevel:(float)lowZoomLevel highZoomLevel:(float)highZoomLevel;

@end

NS_ASSUME_NONNULL_END
