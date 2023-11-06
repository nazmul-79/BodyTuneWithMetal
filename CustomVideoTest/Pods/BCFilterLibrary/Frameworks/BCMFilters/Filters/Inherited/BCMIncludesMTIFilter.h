//
//  BCMIncludesMTIFilter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 3/12/20.
//

#import "BCMBaseFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMIncludesMTIFilter : BCMBaseFilter

@property (nonatomic, strong) MTIUnaryImageRenderingFilter *inheritedFilter;

@end

NS_ASSUME_NONNULL_END
