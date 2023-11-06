//
//  BCMTimeFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/19/20.
//

#import "BCMBaseFilter.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, BCMTimeFunctionType) {
    BCMTimeFunctionTypeLinear,
    BCMTimeFunctionTypeLinearReverse,
    BCMTimeFunctionTypeSine,
    BCMTimeFunctionTypeCosine,
    BCMTimeFunctionTypeStep2,
    BCMTimeFunctionTypeStep3,
    BCMTimeFunctionTypeStep4,
    BCMTimeFunctionTypeStep5,
    BCMTimeFunctionTypeCustom
};

BCMEnumParameter *getParameterModelForTimeFunctionType(NSString *parameterName);

typedef double (^BCMTimeFunction)(double time);

@interface BCMTimeFilter : BCMBaseFilter

@property (nonatomic) double inputTime;
@property (nonatomic) BCMTimeFunctionType inputTimeFunctionType;
@property (nonatomic, strong) BCMTimeFunction inputTimeFunction;

@end

NS_ASSUME_NONNULL_END
