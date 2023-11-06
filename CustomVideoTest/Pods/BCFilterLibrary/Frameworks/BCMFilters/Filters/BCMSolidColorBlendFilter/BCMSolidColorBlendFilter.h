//
//  BCMSolidColorBlendFilter.h
//  BCFilterLibrary
//
//  Created by Farhad on 19/2/20.
//  Copyright © 2020 Brain Craft Ltd. All rights reserved.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMSolidColorBlendFilter : BCMBaseFilter

@property (nonatomic) MTIBlendMode inputBlendMode;
@property (nonatomic) MTIColor inputOverlayColor;

- (instancetype)initWithColor:(MTIColor)color blendMode:(MTIBlendMode)blendMode;

@end

NS_ASSUME_NONNULL_END
