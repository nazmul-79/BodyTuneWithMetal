//
//  BCMMirrorFilter.h
//  Camera
//
//  Created by Talat Mursalin on 20/7/20.
//  Copyright © 2020 Brain Craft. All rights reserved.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMMirrorFilter : BCMBaseFilter

@property (nonatomic) bool inputMirrorX;
@property (nonatomic) bool inputMirrorY;

- (instancetype)initWithAxisX:(bool)mirrorX AxisY:(bool)mirrorY;

@end

NS_ASSUME_NONNULL_END
