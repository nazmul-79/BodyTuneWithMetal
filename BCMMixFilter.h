//
//  BCMMixFilter.h
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 3/9/23.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMMixFilter : BCMBaseFilter

@property (nonatomic) MTIImage *inputBgImage;
@property (nonatomic) MTIImage *inputMaskImage;

@end

NS_ASSUME_NONNULL_END
