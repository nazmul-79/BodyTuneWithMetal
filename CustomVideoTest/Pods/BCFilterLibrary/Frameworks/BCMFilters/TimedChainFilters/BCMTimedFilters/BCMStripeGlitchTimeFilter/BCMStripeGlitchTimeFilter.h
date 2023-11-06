//
//  BCMStripeGlitchTimeFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 31/5/21.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMStripeGlitchTimeFilter : BCMTimeFilter

@property (nonatomic, strong) BCMBaseFilter *inputFilter;
@property (nonatomic) float inputStartingWidth;
@property (nonatomic) float inputEndingWidth;
@property (nonatomic) float inputStartingOffset;
@property (nonatomic) float inputEndingOffset;
@property (nonatomic) float inputAngle;

- (instancetype)initWithFilter:(BCMBaseFilter *)filter
                 startingWidth:(float)startingWidth
                   endingWidth:(float)endingWidth
                startingOffset:(float)startingOffset
                  endingOffset:(float)endingOffset
                         angle:(float)angle;

@end

NS_ASSUME_NONNULL_END
