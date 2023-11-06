//
//  BCMChromaticAbberationTimeFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/25/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMChromaticAbberationTimeFilter : BCMTimeFilter

@property (nonatomic) float inputAngle;
@property (nonatomic) float inputRadius;

- (instancetype)initWithAngle:(float)angle radius:(float)radius;

@end

NS_ASSUME_NONNULL_END
