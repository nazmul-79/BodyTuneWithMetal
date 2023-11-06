//
//  BCMFalseColorFilter.h
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 9/7/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMFalseColorFilter : BCMBaseFilter

@property (nonatomic) MTIColor firstColor;
@property (nonatomic) MTIColor secondColor;

- (instancetype)initFilterWithFirstColor:(MTIColor)firstColor
                             secondColor:(MTIColor)secondColor;

@end

NS_ASSUME_NONNULL_END
