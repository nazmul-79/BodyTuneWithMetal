//
//  BCMScanPhotoFilter.h
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 16/2/23.
//

#import "BCMFilterEnums.h"
#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMScanPhotoFilter : BCMBaseFilter

@property (nonatomic) float inputWidth;
@property (nonatomic) BCMScanFilterDirection inputDirection;


@end

NS_ASSUME_NONNULL_END
