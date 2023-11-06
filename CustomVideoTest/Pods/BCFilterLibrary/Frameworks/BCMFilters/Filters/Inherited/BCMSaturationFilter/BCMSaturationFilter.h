//
//  BCMSaturationFilter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 9/12/20.
//

#import "BCMFilters.h"
#import "BCMIncludesMTIFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMSaturationFilter : BCMIncludesMTIFilter

@property (nonatomic) float inputSaturation;

@end

NS_ASSUME_NONNULL_END
