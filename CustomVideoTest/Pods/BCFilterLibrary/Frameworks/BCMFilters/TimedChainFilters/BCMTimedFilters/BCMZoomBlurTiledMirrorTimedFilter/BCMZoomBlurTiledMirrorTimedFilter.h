//
//  ZoomBlurTiledMirrorTimedFilter.h
//  FilterCamera
//
//  Created by Kazi Nayeem on 18/3/19.
//  Copyright © 2019 Nafis Ahmed. All rights reserved.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMZoomBlurTiledMirrorTimedFilter : BCMTimeFilter

@property (nonatomic) CGPoint zoomRange;
@property (nonatomic) CGPoint blurRange;

- (instancetype)initWithZoomRange:(CGPoint)zoomRange blurRange:(CGPoint)blurRange;

@end

NS_ASSUME_NONNULL_END
