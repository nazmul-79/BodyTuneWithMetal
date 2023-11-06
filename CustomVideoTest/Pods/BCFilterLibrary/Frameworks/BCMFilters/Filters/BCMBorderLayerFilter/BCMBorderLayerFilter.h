//
//  BCMBorderLayerFilter.h
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 9/7/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMBorderLayerFilter : BCMBaseFilter

@property (nonatomic) float inputBorderWidth;
@property (nonatomic) float inputCornerRadius;
@property (nonatomic) MTIColor inputBorderColor;

- (instancetype)initWithBorderWidth:(float)borderWidth
                       cornerRadius:(float)cornerRadius
                        borderColor:(MTIColor)borderColor;

@end

NS_ASSUME_NONNULL_END
