//
//  BCMContrastFilter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 3/12/20.
//

#import "BCMFilters.h"
#import "BCMIncludesMTIFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMContrastFilter : BCMIncludesMTIFilter

@property (nonatomic) float inputContrast;

@end

NS_ASSUME_NONNULL_END
