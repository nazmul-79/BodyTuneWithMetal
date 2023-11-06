//
//  BCMPixellateFilter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 11/4/21.
//

#import "BCMFilters.h"
#import "BCMIncludesMTIFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMPixellateFilter : BCMIncludesMTIFilter

@property (nonatomic) CGSize inputScale;

@end

NS_ASSUME_NONNULL_END
