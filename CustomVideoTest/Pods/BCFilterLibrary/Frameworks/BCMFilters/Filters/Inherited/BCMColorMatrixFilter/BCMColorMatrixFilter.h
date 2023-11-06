//
//  BCMColorMatrixFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 5/26/21.
//

#import "BCMFilters.h"
#import "BCMIncludesMTIFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMColorMatrixFilter : BCMIncludesMTIFilter

@property (nonatomic) MTIColorMatrix inputColorMatrix;

@end

NS_ASSUME_NONNULL_END
