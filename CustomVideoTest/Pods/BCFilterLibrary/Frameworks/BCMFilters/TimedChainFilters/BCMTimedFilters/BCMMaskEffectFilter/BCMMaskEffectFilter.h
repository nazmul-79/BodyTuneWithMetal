//
//  BCMMaskEffectFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 5/31/21.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMMaskEffectFilter : BCMTimeFilter

@property (nonatomic, strong, nullable) BCMBaseFilter *inputFilter;
@property (nonatomic, strong, nullable) BCMBaseFilter *inputBackgroundFilter;
@property (nonatomic, strong) BCMBaseFilter *inputMaskGenerator;
@property (nonatomic, strong) MTIBlendMode inputBlendMode;

- (instancetype)initWithFilter:(BCMBaseFilter *)filter maskGenerator:(BCMBaseFilter *)maskGenerator;

@end

NS_ASSUME_NONNULL_END
