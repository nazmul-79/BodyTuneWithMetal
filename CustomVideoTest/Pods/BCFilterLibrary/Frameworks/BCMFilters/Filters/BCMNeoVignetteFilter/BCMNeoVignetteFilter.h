//
//  BCMNeoVignetteFilter.h
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 3/5/23.
//


#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMNeoVignetteFilter : BCMBaseFilter

@property (nonatomic) CGFloat inputVignette;
@property (nonatomic) CGFloat inputSize;
@property (nonatomic) CGFloat inputFeather;
@property (nonatomic) CGFloat inputRoundness;
@property (nonatomic) CGPoint inputCenter;

@end

NS_ASSUME_NONNULL_END
