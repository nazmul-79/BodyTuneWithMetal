//
//  BCMVerticalFrameAddFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 5/23/21.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMVerticalFrameAddFilter : BCMBaseFilter

@property (nonatomic, copy) NSArray<MTIImage *> *inputImageArray;

@end

NS_ASSUME_NONNULL_END
