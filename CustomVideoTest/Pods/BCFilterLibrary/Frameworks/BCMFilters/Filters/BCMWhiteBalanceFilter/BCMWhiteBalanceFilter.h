//
//  BCMWhiteBalanceFilter.h
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 14/11/22.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMWhiteBalanceFilter : BCMBaseFilter

@property (nonatomic) CGFloat inputTemperature;
@property (nonatomic) CGFloat inputTint;

@end

NS_ASSUME_NONNULL_END
