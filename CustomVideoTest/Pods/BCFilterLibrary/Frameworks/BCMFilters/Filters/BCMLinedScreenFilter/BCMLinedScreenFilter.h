//
//  BCMLineScreen.h
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 2/7/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMLinedScreenFilter : BCMBaseFilter

@property (nonatomic) float inputAngle;
@property (nonatomic) float inputScale;
@property (nonatomic) float inputAmount;
@property (nonatomic) float inputSaturation;
@property (nonatomic) bool inputGrayscale;

- (instancetype)initWithAngle:(float)angle
                        scale:(float)scale
                       amount:(float)amount
                   saturation:(float)saturation
                  isGrayscale:(bool)grayScale;

@end

NS_ASSUME_NONNULL_END
