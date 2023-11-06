//
//  BCMDanceChainFilter.m
//  Camera
//
//  Created by Talat Mursalin on 10/8/20.
//  Copyright © 2020 Brain Craft. All rights reserved.
//

#import "BCMDanceTimedChainFilter.h"

@implementation BCMDanceTimedChainFilter

- (void)setDefaults
{
    [super setDefaults];
    self.inputDuration = 10;

    BCMZoomBlurTiledMirrorTimedFilter *zoomBlur;
    zoomBlur = [[BCMZoomBlurTiledMirrorTimedFilter alloc]
        initWithZoomRange:CGPointMake(1.0, .95)
                blurRange:CGPointMake(10.0, 75.0)];

    BCMRecallTransitionTimeFilter *recallFilter = [[BCMRecallTransitionTimeFilter
        alloc] init];

    BCMChromaticAbberationTimeFilter *cabbFilter = [[BCMChromaticAbberationTimeFilter alloc] init];

    BCMMirrorTileFilter *zoom;
    zoom = [[BCMMirrorTileFilter alloc] initWithScale:0.9 offset:CGPointMake(0.0, 0.0)];


    self.inputFilters = @[
        [[BCMFilterDescriptor alloc] initWithFilter:zoomBlur
                                           duration:0.05
                                     activationTime:0.2],
        [[BCMFilterDescriptor alloc] initWithFilter:recallFilter
                                           duration:0.15
                                     activationTime:0.25],
        [[BCMFilterDescriptor alloc] initWithFilter:cabbFilter
                                           duration:0.1
                                     activationTime:0.30],
        [[BCMFilterDescriptor alloc] initWithFilter:zoom
                                           duration:0.05
                                     activationTime:0.5],
        [[BCMFilterDescriptor alloc] initWithFilter:cabbFilter
                                           duration:0.1
                                     activationTime:0.5],
        [[BCMFilterDescriptor alloc] initWithFilter:recallFilter
                                           duration:0.15
                                     activationTime:0.60],
        [[BCMFilterDescriptor alloc] initWithFilter:recallFilter
                                           duration:0.15
                                     activationTime:0.80],
    ];
}


@end
