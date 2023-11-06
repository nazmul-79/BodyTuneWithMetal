//
//  BCMVideoMaskEffectFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 5/31/21.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMVideoMaskEffectFilter : BCMTimeFilter

@property (nonatomic, strong) BCMBaseFilter *inputFilter;
@property (nonatomic, strong) NSURL *inputOverlayURL;

@end

NS_ASSUME_NONNULL_END
