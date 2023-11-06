//
//  BCMDuoToneColorFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/5/21.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMDuoToneColorFilter : BCMBaseFilter

@property (nonatomic) MTIColor inputBlendColor;

@property (nonatomic) MTIBlendMode inputBlendMode;

@property (nonatomic) float inputOpacity;

@end

NS_ASSUME_NONNULL_END
