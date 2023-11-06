//
//  BCMTileZoomFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 9/6/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMTileZoomFilter : BCMBaseFilter

@property (nonatomic, copy) NSArray<NSNumber *> *inputZoomScaleArray;
@property (nonatomic, copy) NSArray<NSNumber *> *inputSizeScaleArray;

- (instancetype)initWithSizeScaleArray:(NSArray<NSNumber *> *)sizeArray zoomScaleArray:(NSArray<NSNumber *> *)zoomArray;

@end

NS_ASSUME_NONNULL_END
