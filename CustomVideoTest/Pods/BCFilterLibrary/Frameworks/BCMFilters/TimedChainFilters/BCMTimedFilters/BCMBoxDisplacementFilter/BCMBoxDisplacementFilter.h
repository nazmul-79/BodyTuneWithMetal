//
//  BCMBoxSplitFilter.h
//  Camera
//
//  Created by Rafik Farhad on 29/7/20.
//  Copyright © 2020 Brain Craft. All rights reserved.
//

#import "BCMTimeFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMBoxDisplacementFilter : BCMTimeFilter

@property (nonatomic) int inputBoxPerWidth;

- (instancetype)initWithBoxPerWidth:(int)boxPerWidth;

@end

NS_ASSUME_NONNULL_END
