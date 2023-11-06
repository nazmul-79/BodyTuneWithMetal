//
//  ColorBalanceFilterBuilder.m
//  FilterCamera
//
//  Created by Tapos Datta on 20/2/20.
//

#import "ColorBalanceFilterBuilder.h"
#import "NSDictionary+InputParameterParser.h"
#import "BCMFilters.h"

#define COLOR_BALANCE @"ColorBalance"


#define kCOLOR_SHADOW @"shadows"
#define kCOLOR_MIDTONE @"midTones"
#define kCOLOR_HIGHLIGHT @"highlights"

@implementation ColorBalanceFilterBuilder

+ (instancetype)sharedInstance {
    static ColorBalanceFilterBuilder *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[self.class alloc] init];
    });
    return sharedInstance;
}

- (NSArray<NSString *> *)supportedEffects {
    return @[
            COLOR_BALANCE
    ];
}

- (BCMBaseFilter *)buildFilterWithName:(NSString *)name inputParameters:(nullable NSDictionary<NSString *, id> *)inputParameters {

    if ([name isEqualToString:COLOR_BALANCE]) {
        return [self getColorBalanceWithInputParameters:inputParameters];
    }
    return [super buildFilterWithName:name inputParameters:nil];
}

- (BCMBaseFilter *)getColorBalanceWithInputParameters:(NSDictionary *)inputParameters {
    BCMColorBalanceFilter *colorBalance = [[BCMColorBalanceFilter alloc] init];
    if (inputParameters[kCOLOR_SHADOW]) {
        colorBalance.inputShadows = [inputParameters getSimdFloat4ForKey:kCOLOR_SHADOW];
    }
    if (inputParameters[kCOLOR_MIDTONE]) {
        colorBalance.inputMidtones = [inputParameters getSimdFloat4ForKey:kCOLOR_MIDTONE];
    }
    if (inputParameters[kCOLOR_HIGHLIGHT]) {
        colorBalance.inputHighlights = [inputParameters getSimdFloat4ForKey:kCOLOR_HIGHLIGHT];
    }
    return colorBalance;
}

@end
