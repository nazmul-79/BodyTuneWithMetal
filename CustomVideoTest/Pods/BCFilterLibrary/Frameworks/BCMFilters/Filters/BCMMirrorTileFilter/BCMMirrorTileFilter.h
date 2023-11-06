//
//  BCMMirrorTileFilter.h
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 12/7/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMMirrorTileFilter : BCMBaseFilter

@property (nonatomic) float scale;
@property (nonatomic) CGPoint offset;
@property (nonatomic) float angle;

- (instancetype)initWithScale:(float)scale offset:(CGPoint)offset;
- (instancetype)initWithScale:(float)scale offset:(CGPoint)offset angle:(float)angle;

@end

NS_ASSUME_NONNULL_END
