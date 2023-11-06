//
//  BCMColorHalftoneFilter.h
//  BCFilterLibrary
//
//  Created by Erfan on 11/10/22.
//

#import "BCMFilters.h"
#import "BCMIncludesMTIFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMColorHalftoneFilter : BCMIncludesMTIFilter

@property (nonatomic) float scale;
@property (nonatomic) float angle1;
@property (nonatomic) float angle2;
@property (nonatomic) float angle3;
@property (nonatomic) float angle4;

@property (nonatomic) simd_float4 angles;

@end

NS_ASSUME_NONNULL_END
