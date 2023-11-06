//
//  BCMNumberParameter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/23/20.
//

#import "BCMParameters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMNumberParameter : BCMParameterModel

@property (nonatomic) float defaultValue;
@property (nonatomic) float minimumValue;
@property (nonatomic) float maximumValue;

- (instancetype)initWithParameterName:(NSString *)name
                             minValue:(float)minValue
                             maxValue:(float)maxValue
                         defaultValue:(float)defaultValue;

@end

NS_ASSUME_NONNULL_END
