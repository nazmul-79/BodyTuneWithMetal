//
//  BCMWaveGlitchFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/31/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMWaveGlitchFilter : BCMBaseFilter

@property (nonatomic) CGSize inputWaveLength;
@property (nonatomic) CGSize inputAmount;
@property (nonatomic) CGPoint inputOffset;
@property (nonatomic) float inputAngle;
@property (nonatomic) float inputImageHeight;
@property (nonatomic) int inputHeight;
@property (nonatomic) float inputGlitchAmount;

@end

NS_ASSUME_NONNULL_END
