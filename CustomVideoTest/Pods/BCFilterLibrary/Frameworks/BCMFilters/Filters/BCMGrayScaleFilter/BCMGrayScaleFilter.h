//
//  BCMGrayScaleFilter.h
//  AwesomeFilters
//
//  Created by Rafik Farhad on 21/6/20.
//  Copyright © 2020 BrainCraftApps. All rights reserved.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMGrayScaleFilter : BCMBaseFilter

@property (nonatomic) simd_float3 inputGrayTransform;

@end

NS_ASSUME_NONNULL_END
