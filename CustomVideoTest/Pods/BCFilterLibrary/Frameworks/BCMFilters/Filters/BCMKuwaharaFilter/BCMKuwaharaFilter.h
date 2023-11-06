//
//  BCMKuwaharaFilter.h
//  BCFilterLibrary
//
//  Created by Nafis Ahmed on 1/27/19.
//  Copyright © 2019 Nafis Ahmed. All rights reserved.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMKuwaharaFilter : BCMBaseFilter

@property (nonatomic) float inputRadius;

- (instancetype)initWithRadius:(float)radius;

@end

NS_ASSUME_NONNULL_END
