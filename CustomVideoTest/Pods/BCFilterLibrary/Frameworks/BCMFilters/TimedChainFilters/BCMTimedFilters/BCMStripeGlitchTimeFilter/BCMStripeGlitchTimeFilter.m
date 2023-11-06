//
//  BCMStripeGlitchTimeFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 31/5/21.
//

#import "BCMStripeGlitchTimeFilter.h"
#import "FilterHelper.h"

@implementation BCMStripeGlitchTimeFilter

- (NSString *)filterName
{
    return @"Stripe Glitch Time Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    BCMFilterParameter *inputFilter = [[BCMFilterParameter alloc] initWithParameterName:@"inputFilter"];
    BCMNumberParameter *inputStartingWidth = [[BCMNumberParameter alloc] initWithParameterName:@"inputStartingWidth"];
    BCMNumberParameter *inputEndingWidth = [[BCMNumberParameter alloc] initWithParameterName:@"inputEndingWidth"];
    BCMNumberParameter *inputStartingOffset = [[BCMNumberParameter alloc] initWithParameterName:@"inputStartingOffset"];
    BCMNumberParameter *inputEndingOffset = [[BCMNumberParameter alloc] initWithParameterName:@"inputEndingOffset"];
    BCMNumberParameter *inputAngle = [[BCMNumberParameter alloc] initWithParameterName:@"inputAngle"];
    [parameters addObjectsFromArray:@[
        inputFilter,
        inputStartingWidth,
        inputEndingWidth,
        inputStartingOffset,
        inputEndingOffset,
        inputAngle
    ]];
    return parameters;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputStartingWidth = 40.0;
    self.inputEndingWidth = 80.0;
    self.inputStartingOffset = 10.0;
    self.inputEndingOffset = 100.0;
    self.inputAngle = deg2rad(30);
}

- (instancetype)initWithFilter:(BCMBaseFilter *)filter
                 startingWidth:(float)startingWidth
                   endingWidth:(float)endingWidth
                startingOffset:(float)startingOffset
                  endingOffset:(float)endingOffset
                         angle:(float)angle
{
    self = [super init];
    if (self) {
        self.inputFilter = filter;
        self.inputStartingWidth = startingWidth;
        self.inputEndingWidth = endingWidth;
        self.inputStartingOffset = startingOffset;
        self.inputEndingOffset = endingOffset;
        self.inputAngle = angle;
    }
    return self;
}


- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    float width = self.inputStartingWidth + (self.inputEndingWidth - self.inputStartingWidth) * self.inputTime;
    float offset = self.inputStartingOffset + (self.inputEndingOffset - self.inputStartingOffset) * self.inputTime;

    if (self.inputFilter) {
        if ([self.inputFilter isKindOfClass:[BCMTimeFilter class]]) {
            ((BCMTimeFilter *)self.inputFilter).inputTime = self.inputTime;
        }
        if ([self.inputFilter isKindOfClass:[MTITimeFilter class]]) {
            ((MTITimeFilter *)self.inputFilter).inputTime = self.inputTime;
        }
    }
    BCMStripeGlitchFilter *stripeGlitchFilter = [[BCMStripeGlitchFilter alloc] initWithFilter:self.inputFilter stripWidth:width offset:offset angle:self.inputAngle];
    stripeGlitchFilter.inputImage = self.inputImage;
    return stripeGlitchFilter.outputImage;
}


@end
