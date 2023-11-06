//
//  BCMClaheFilter.h
//  BCFilterLibrary
//
//  Created by Erfan on 11/10/22.
//

#import "BCMFilters.h"
#import "BCMIncludesMTIFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMClaheFilter : BCMIncludesMTIFilter

@property (nonatomic) float clipLimit;

@property (nonatomic) CGSize tileGridSize;

@end

NS_ASSUME_NONNULL_END
