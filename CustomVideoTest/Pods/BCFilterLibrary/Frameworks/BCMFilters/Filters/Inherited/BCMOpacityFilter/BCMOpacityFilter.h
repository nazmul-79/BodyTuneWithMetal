//
//  BCMOpacityFilter.h
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 2/2/21.
//

#import "BCMFilters.h"
#import "BCMIncludesMTIFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMOpacityFilter : BCMIncludesMTIFilter

@property (nonatomic) float inputOpacity;

@end

NS_ASSUME_NONNULL_END
