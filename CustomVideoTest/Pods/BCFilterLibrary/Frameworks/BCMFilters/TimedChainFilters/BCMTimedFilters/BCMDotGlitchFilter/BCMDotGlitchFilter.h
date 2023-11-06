//
//  BCMDotGlitchFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/30/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMDotGlitchFilter : BCMTimeFilter

@property (nonatomic) float inputRadius;
@property (nonatomic) float inputAngle;
@property (nonatomic) int inputDistance;

- (instancetype)initWithRadius:(float)radius angle:(float)angle distance:(int)distance;

@end

NS_ASSUME_NONNULL_END
