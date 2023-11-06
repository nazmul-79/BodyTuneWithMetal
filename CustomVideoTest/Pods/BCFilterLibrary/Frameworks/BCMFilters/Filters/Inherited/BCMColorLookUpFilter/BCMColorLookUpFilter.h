//
//  BCMColorLookUpFilter.h
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 20/9/22.
//


#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMColorLookUpFilter : BCMIncludesMTIFilter

@property (nonatomic, strong) NSURL *inputLookUpTableImageURL;
@property (nonatomic) CGFloat inputIntensity;

@end

NS_ASSUME_NONNULL_END
