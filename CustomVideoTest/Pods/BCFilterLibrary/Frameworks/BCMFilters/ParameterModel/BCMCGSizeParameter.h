//
//  BCMCGSizeParameter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/5/20.
//

#import "BCMParameters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMCGSizeParameter : BCMParameterModel

@property (nonatomic) CGFloat maxWidth;
@property (nonatomic) CGFloat maxHeight;
@property (nonatomic) CGFloat minWidth;
@property (nonatomic) CGFloat minHeight;

@end

NS_ASSUME_NONNULL_END
