//
//  BCMTileZoomAnimateFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 9/6/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMTileZoomAnimateFilter : BCMTimeFilter

@property (nonatomic) int inputNumberOfSection;
@property (nonatomic) float inputSmallSize;

- (instancetype)initWithNumberOfSection:(int)numberOfSection smallSize:(float)smallSize;

@end

NS_ASSUME_NONNULL_END
