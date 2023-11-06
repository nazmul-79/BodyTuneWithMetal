//
//  BCMSineWaveGlitchFilter.h
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 13/7/20.
//

#import "BCMTimeFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMSineWaveGlitchFilter : BCMTimeFilter

@property (nonatomic) float inputHorizontalSpread;
@property (nonatomic) float inputVerticalSpread;


- (instancetype)initWithHorizontalSpread:(float)horizontalSpread
                          verticalSpread:(float)verticalSpread;

@end

NS_ASSUME_NONNULL_END
