//
//  BCMStripeGlitchFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 31/5/21.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMStripeGlitchFilter : BCMBaseFilter

@property (nonatomic, strong) BCMBaseFilter *inputFilter;
@property (nonatomic) float inputWidth;
@property (nonatomic) float inputOffset;
@property (nonatomic) float inputAngle;

- (instancetype)initWithFilter:(nullable BCMBaseFilter *)filter
                    stripWidth:(float)width
                        offset:(float)offset
                         angle:(float)angle;

@end

NS_ASSUME_NONNULL_END
