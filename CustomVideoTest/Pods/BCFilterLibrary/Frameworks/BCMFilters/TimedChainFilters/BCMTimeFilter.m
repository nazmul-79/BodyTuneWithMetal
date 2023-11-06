//
//  BCMTimeFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/19/20.
//

#import "BCMTimeFilter.h"
#import "BCMLog.h"

BCMEnumParameter *getParameterModelForTimeFunctionType(NSString *parameterName)
{
    return [[BCMEnumParameter alloc] initWithParameterName:parameterName
                                        withNumberEnumDict:@{
                                            @"Linear" : @(BCMTimeFunctionTypeLinear),
                                            @"LinearReverse" : @(BCMTimeFunctionTypeLinearReverse),
                                            @"Sine" : @(BCMTimeFunctionTypeSine),
                                            @"Cosine" : @(BCMTimeFunctionTypeCosine),
                                            @"StepTwo" : @(BCMTimeFunctionTypeStep2),
                                            @"StepThree" : @(BCMTimeFunctionTypeStep3),
                                            @"StepFour" : @(BCMTimeFunctionTypeStep4),
                                            @"StepFive" : @(BCMTimeFunctionTypeStep5),
                                            @"Custom" : @(BCMTimeFunctionTypeCustom)
                                        }];
}

CGFloat StepTime(CGFloat time, int numberOfStep)
{
    CGFloat stepSize = 1.0 / (numberOfStep + 1.0);
    return ceil(time / stepSize) * stepSize;
}

@implementation BCMTimeFilter

- (NSString *)filterName
{
    return @"Time Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *time = [[BCMNumberParameter alloc] initWithParameterName:@"inputTime"];
    time.minimumValue = 0.0;
    time.maximumValue = 1.0;
    return @[ time, getParameterModelForTimeFunctionType(@"inputTimeFunctionType") ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputTimeFunctionType = BCMTimeFunctionTypeLinear;
}

- (void)setInputTimeFunctionType:(BCMTimeFunctionType)inputTimeFunctionType
{
    switch (inputTimeFunctionType) {
        case BCMTimeFunctionTypeLinear:
            _inputTimeFunction = ^(double time) {
                return time;
            };
            break;
        case BCMTimeFunctionTypeLinearReverse:
            _inputTimeFunction = ^(double time) {
                return 1.0 - time;
            };
            break;
        case BCMTimeFunctionTypeSine:
            _inputTimeFunction = ^(double time) {
                return sin(time * M_PI);
            };
            break;
        case BCMTimeFunctionTypeCosine:
            _inputTimeFunction = ^(double time) {
                return 1.0 - sin(time * M_PI);
            };
            break;
        case BCMTimeFunctionTypeStep2:
            _inputTimeFunction = ^(double time) {
                return StepTime(time, 2);
            };
            break;
        case BCMTimeFunctionTypeStep3:
            _inputTimeFunction = ^(double time) {
                return StepTime(time, 3);
            };
            break;
        case BCMTimeFunctionTypeStep4:
            _inputTimeFunction = ^(double time) {
                return StepTime(time, 4);
            };
            break;
        case BCMTimeFunctionTypeStep5:
            _inputTimeFunction = ^(double time) {
                return StepTime(time, 4);
            };
            break;
        case BCMTimeFunctionTypeCustom:
            break;
        default:
            NSAssert(false, @"Time Function Type not found.");
            break;
    }
    _inputTimeFunctionType = inputTimeFunctionType;
}

- (void)setInputTimeFunction:(BCMTimeFunction)inputTimeFunction
{
    _inputTimeFunctionType = BCMTimeFunctionTypeCustom;
    _inputTimeFunction = [inputTimeFunction copy];
}

- (double)inputTime
{
    return self.inputTimeFunction(_inputTime);
}

- (MTIImage *)outputImage
{
    return self.inputImage;
}

@end
