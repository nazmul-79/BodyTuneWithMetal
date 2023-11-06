//
//  BCMColorSplashFilter.h
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 14/2/23.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMColorSplashFilter : BCMBaseFilter

@property (nonatomic) MTIColor inputSelectedColor;
@property (nonatomic) float inputMinHue;
@property (nonatomic) float inputMaxHue;


@end

NS_ASSUME_NONNULL_END
