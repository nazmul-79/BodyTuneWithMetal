//
//  BCMAlphaMaskingFilter.h
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 30/4/23.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMAlphaMaskingFilter: BCMBaseFilter

@property (nonatomic) MTIImage *inputMaskImage;

@end

NS_ASSUME_NONNULL_END
