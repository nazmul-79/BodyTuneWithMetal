//
//  BCMRCShiftFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/25/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMRCShiftFilter : BCMBaseFilter

@property (nonatomic) CGPoint inputRedShift;
@property (nonatomic) CGPoint inputCyanShift;

- (instancetype)initWithRedShift:(CGPoint)redShift cyanShift:(CGPoint)cyanShift;

@end

NS_ASSUME_NONNULL_END
