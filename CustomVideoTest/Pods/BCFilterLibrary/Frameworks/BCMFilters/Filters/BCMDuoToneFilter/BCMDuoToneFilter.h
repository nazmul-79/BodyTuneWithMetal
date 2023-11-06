//
//  BCMDuoToneFilter.h
//  BCFilterLibraryDemo
//
//  Created by Rafik Farhad on 6/6/21.
//  Copyright © 2021 BrainCraft. All rights reserved.
//
#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMDuoToneFilter : BCMBaseFilter

@property (strong, nonatomic) NSURL *inputBlendImageURL;

@property (nonatomic) MTIBlendMode inputBlendMode;

@property (nonatomic) float inputOpacity;

@end

NS_ASSUME_NONNULL_END
