//
//  BCMTestTestFilter.h
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 20/9/22.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMTestTestFilter : BCMBaseFilter

/// Specifies the angle of the effect.
@property (nonatomic) float angle;

/// Specifies the scale of the operation, i.e. the size for the pixels in the resulting image.
@property (nonatomic) float scale;


@end

NS_ASSUME_NONNULL_END
