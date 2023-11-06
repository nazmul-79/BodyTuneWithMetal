//
//  BCMHydraFilter.h
//  BCFilterLibrary
//
//  Created by Dey Device 6 on 1/3/22.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMHydraFilter : BCMBaseFilter

@property (nonatomic) bool inputInvertImage;
@property (nonatomic) bool inputCMYK;

- (instancetype)initWithIsInvert:(bool)invert isCMYK:(bool)cmyk;

@end

NS_ASSUME_NONNULL_END
