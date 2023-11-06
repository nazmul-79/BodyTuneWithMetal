//
//  BCMStripeGenerator.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 5/31/21.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMStripeGenerator : BCMTimeFilter

@property (nonatomic) CGSize inputGeneratedImageSize;
@property (nonatomic) CGPoint inputCenter;
@property (nonatomic) MTIColor inputColor0;
@property (nonatomic) MTIColor inputColor1;
@property (nonatomic) float inputWidth;
@property (nonatomic) float inputAngle;

- (instancetype)initWithSize:(CGSize)imageSize
                  stripWidth:(float)width
                      center:(CGPoint)center
                       angle:(float)angle;

- (instancetype)initWithSize:(CGSize)imageSize
                  stripWidth:(float)width
                      center:(CGPoint)center
                       angle:(float)angle
                      color0:(MTIColor)color0
                      color1:(MTIColor)color1;

@end

NS_ASSUME_NONNULL_END
