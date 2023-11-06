//
//  BCMMeanNoiseFilter.h
//  BCFilterLibrary
//
//  Created by Tapos Datta on 15/2/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMMeanNoiseFilter : BCMTimeFilter

@property (nonatomic) float inputStrength;
@property (nonatomic) float inputOpacity;
@property (nonatomic) bool isBlendModeOverlay;

- (instancetype)initWithStrength:(float)strength opacity:(float)opacity blendModeOverlay:(bool)blendMode;

@end

NS_ASSUME_NONNULL_END
