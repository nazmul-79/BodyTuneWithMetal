//
//  BCMLevelFilter.h
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 13/7/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMLevelFilter : BCMBaseFilter

@property (nonatomic) float minInputLevel;
@property (nonatomic) float maxInputLevel;
@property (nonatomic) float gammaValue;

@end

NS_ASSUME_NONNULL_END
