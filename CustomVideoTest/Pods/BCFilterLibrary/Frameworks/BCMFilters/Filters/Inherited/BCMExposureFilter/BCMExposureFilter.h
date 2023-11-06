//
//  BCMExposureFilter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 3/12/20.
//

#import "BCMFilters.h"
#import "BCMIncludesMTIFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMExposureFilter : BCMIncludesMTIFilter

@property (nonatomic) float inputExposure;

@end

NS_ASSUME_NONNULL_END
