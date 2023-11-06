//
//  BCMMultiEffectTimeFilter.h
//  BCFilterLibrary
//
//  Created by Nafis Ahmed on 3/7/19.
//  Copyright © 2019 Nafis Ahmed. All rights reserved.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMMultiEffectTimeFilter : BCMTimeFilter

@property (nonatomic, copy) NSArray<BCMBaseFilter *> *inputFilterArray;

- (instancetype)initWithFilterArray:(NSArray *)filterArray;

@end

NS_ASSUME_NONNULL_END
