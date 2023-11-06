//
//  BCMBrightnessFilter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 3/12/20.
//

#import "BCMFilters.h"
#import "BCMIncludesMTIFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMBrightnessFilter : BCMIncludesMTIFilter

@property (nonatomic) float inputBrightness;

@end

NS_ASSUME_NONNULL_END
