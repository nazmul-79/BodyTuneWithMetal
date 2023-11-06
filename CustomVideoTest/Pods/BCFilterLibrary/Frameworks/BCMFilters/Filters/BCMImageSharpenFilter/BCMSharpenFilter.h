//
//  BCMSharpenFilter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 2/12/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMSharpenFilter : BCMBaseFilter

@property (nonatomic) float inputWidth;
@property (nonatomic) float inputHeight;
@property (nonatomic) float inputSharpness;

@end

NS_ASSUME_NONNULL_END
