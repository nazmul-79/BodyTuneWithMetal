//
//  BCMPhotoEffectProcess.h
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 26/1/21.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMPhotoEffectProcessFilter : BCMBaseFilter

@property (nonatomic) MTIColor inputColor;
@property (nonatomic) float inputIntensity;
@property (nonatomic) float inputContrast;
@property (nonatomic) float inputSaturation;

@end

NS_ASSUME_NONNULL_END
