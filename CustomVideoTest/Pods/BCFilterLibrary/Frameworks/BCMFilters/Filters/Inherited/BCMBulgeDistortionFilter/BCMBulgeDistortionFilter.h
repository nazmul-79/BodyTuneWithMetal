//
//  BCMBulgeDistortionFilter.h
//  BCFilterLibrary
//
//  Created by Erfan on 11/10/22.
//

#import "BCMFilters.h"
#import "BCMIncludesMTIFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMBulgeDistortionFilter : BCMIncludesMTIFilter

@property (nonatomic) float scale;
@property (nonatomic) float radius;
@property (nonatomic) float inputIntensity;
@property (nonatomic) CGPoint center;

@end

NS_ASSUME_NONNULL_END
