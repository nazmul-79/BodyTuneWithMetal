//
//  BCMHydraTimedChainFilter.m
//  BCFilterLibrary
//
//  Created by Dey Device 6 on 1/3/22.
//

#import "BCMHydraTimedChainFilter.h"
#import "BCMFilterDescriptor.h"

@implementation BCMHydraTimedChainFilter

- (NSString *)filterName
{
    return @"Timed Hydra chain filter";
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputDuration = 4;
    BCMHydraFilter *hydraRGB = [[BCMHydraFilter alloc] init];
    BCMHydraFilter *hydraInvRGB = [[BCMHydraFilter alloc] initWithIsInvert:true isCMYK:false];
    BCMHydraFilter *hydraCMYK = [[BCMHydraFilter alloc] initWithIsInvert:false isCMYK:true];
    BCMHydraFilter *hydraInvCMYK = [[BCMHydraFilter alloc] initWithIsInvert:true isCMYK:true];

    BCMZoomBlurTiledMirrorTimedFilter *zoomBlur;
    zoomBlur = [[BCMZoomBlurTiledMirrorTimedFilter alloc] initWithZoomRange:CGPointMake(1, 0.2)
                                                                  blurRange:CGPointMake(5, 20)];

    self.inputFilters = @[
        [[BCMFilterDescriptor alloc] initWithFilter:hydraRGB
                                           duration:1
                                     activationTime:0.0
                                         allowChain:false],

        [[BCMFilterDescriptor alloc] initWithFilter:hydraInvCMYK
                                           duration:1
                                     activationTime:0.3
                                         allowChain:false],
        // flick
        [[BCMFilterDescriptor alloc] initWithFilter:hydraInvRGB
                                           duration:.01
                                     activationTime:0.35
                                         allowChain:false],
        [[BCMFilterDescriptor alloc] initWithFilter:hydraInvRGB
                                           duration:.01
                                     activationTime:0.4
                                         allowChain:false],
        [[BCMFilterDescriptor alloc] initWithFilter:zoomBlur
                                           duration:0.1
                                     activationTime:0.4
                                         allowChain:true],
        [[BCMFilterDescriptor alloc] initWithFilter:hydraInvRGB
                                           duration:1
                                     activationTime:0.45
                                         allowChain:false],
        // flick
        [[BCMFilterDescriptor alloc] initWithFilter:hydraInvCMYK
                                           duration:0.01
                                     activationTime:0.7
                                         allowChain:false],
        [[BCMFilterDescriptor alloc] initWithFilter:hydraInvCMYK
                                           duration:0.01
                                     activationTime:0.75
                                         allowChain:false],
        [[BCMFilterDescriptor alloc] initWithFilter:hydraInvCMYK
                                           duration:0.01
                                     activationTime:0.8
                                         allowChain:false],
        [[BCMFilterDescriptor alloc] initWithFilter:zoomBlur
                                           duration:0.1
                                     activationTime:0.85
                                         allowChain:true],
        [[BCMFilterDescriptor alloc] initWithFilter:hydraCMYK
                                           duration:1
                                     activationTime:0.95
                                         allowChain:false],

    ];
}

@end
