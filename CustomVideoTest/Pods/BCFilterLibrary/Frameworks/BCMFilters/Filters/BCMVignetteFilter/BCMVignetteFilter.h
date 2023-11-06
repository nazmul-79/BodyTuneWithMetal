//
//  BCMVignetteFilter.h
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 9/7/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMVignetteFilter : BCMBaseFilter

@property (nonatomic, readwrite) CGPoint inputCenter;
@property (nonatomic, readwrite) MTIColor inputColor;
@property (nonatomic, readwrite) float inputStart;
@property (nonatomic, readwrite) float inputEnd;
@property (nonatomic, readwrite) float inputDiaFactor;

- (instancetype)initWithStart:(float)start end:(float)end;

- (instancetype)initWithCenter:(CGPoint)center
                         color:(MTIColor)color
                         start:(float)start
                           end:(float)end;

@end

NS_ASSUME_NONNULL_END
