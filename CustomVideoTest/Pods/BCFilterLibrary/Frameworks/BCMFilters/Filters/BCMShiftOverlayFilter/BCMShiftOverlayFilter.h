//
//  BCMShiftOverlayFilter.h
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 13/7/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMShiftOverlayFilter : BCMBaseFilter

@property (nonatomic) CGPoint inputOffset;

- (instancetype)initWithOffset:(CGPoint)offset;

@end

NS_ASSUME_NONNULL_END
