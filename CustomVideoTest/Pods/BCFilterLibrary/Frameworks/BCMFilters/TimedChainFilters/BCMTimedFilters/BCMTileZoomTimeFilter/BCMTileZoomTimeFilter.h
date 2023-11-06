//
//  BCMTileZoomTimeFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 9/6/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMTileZoomTimeFilter : BCMTimeFilter

@property (nonatomic) int inputNumberOfSection;
@property (nonatomic) float inputSmallSize;
@property (nonatomic) float inputZoomDiff;

- (instancetype)initWithNumberOfSection:(int)numberOfSection smallSize:(float)smallSize zoomDiff:(float)zoomDiff;

@end

NS_ASSUME_NONNULL_END
