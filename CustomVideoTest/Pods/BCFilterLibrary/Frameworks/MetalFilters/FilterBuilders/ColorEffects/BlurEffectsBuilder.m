//
//  BlurEffectsBuilder.m
//  FilterCamera
//
//  Created by Tapos Datta on 20/2/20.
//

#import "BlurEffectsBuilder.h"
#import "NSDictionary+InputParameterParser.h"
#import "BCMFilters.h"

#define kVALUE @"value"

#define GAUSSIAN_BLUR @"GaussianBlur"
#define ZOOM_BLUR @"ZoomBlur"
#define PIXELATE @"Pixelate"

@implementation BlurEffectsBuilder

+ (instancetype)sharedInstance {
    static BlurEffectsBuilder *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[self.class alloc] init];
    });
    return sharedInstance;
}

- (NSArray<NSString *> *)supportedEffects {
    return @[
            GAUSSIAN_BLUR,
            ZOOM_BLUR,
            PIXELATE
    ];
}

- (BCMBaseFilter *)buildFilterWithName:(NSString *)name inputParameters:(nullable NSDictionary<NSString *, id> *)inputParameters {
    if ([name isEqualToString:GAUSSIAN_BLUR]) {
        return [self getGaussianBlurWithInputParameters:inputParameters];
    } else if ([name isEqualToString:ZOOM_BLUR]) {
        return [self getZoomBlurWithInputParameters:inputParameters];
    } else if ([name isEqualToString:PIXELATE]) {
        return [self getPixelateWithInputParameters:inputParameters];
    }
    return [super buildFilterWithName:name inputParameters:nil];
}

- (BCMBaseFilter *)getGaussianBlurWithInputParameters:(NSDictionary *)inputParameters {
    BCMGaussBlurFilter *gaussianBlur = [[BCMGaussBlurFilter alloc] init];
    if (inputParameters[kVALUE]) {
        gaussianBlur.inputBlurRadius = [inputParameters getFloatForKey:kVALUE];
    }
    return gaussianBlur;
}

- (BCMBaseFilter *)getZoomBlurWithInputParameters:(NSDictionary *)inputParameters {
    BCMZoomBlurFilter *zoomBlur = [[BCMZoomBlurFilter alloc] init];
    if (inputParameters[kVALUE]) {
        zoomBlur.inputBlurRadius = [inputParameters getFloatForKey:kVALUE];
    }
    return zoomBlur;
}

- (BCMBaseFilter *)getPixelateWithInputParameters:(NSDictionary *)inputParameters {
    BCMPixellateFilter *pixelate = [[BCMPixellateFilter alloc] init];
    if (inputParameters[kVALUE]) {
        CGFloat scale = [inputParameters getFloatForKey:kVALUE];
        pixelate.inputScale = CGSizeMake(scale, scale);
    }
    return pixelate;
}


@end
