//
//  ZoomBlurTiledMirrorTimedFilter.m
//  FilterCamera
//
//  Created by Kazi Nayeem on 18/3/19.
//  Copyright © 2019 Nafis Ahmed. All rights reserved.
//

#import "BCMZoomBlurTiledMirrorTimedFilter.h"

@implementation BCMZoomBlurTiledMirrorTimedFilter

- (NSString *)filterName
{
    return @"Zoom Blur Tiled Mirror Time Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    [parameters addObject:[[BCMCGPointParameter alloc] initWithParameterName:@"zoomRange"]];
    [parameters addObject:[[BCMCGPointParameter alloc] initWithParameterName:@"blurRange"]];
    return parameters;
}

- (void)setDefaults
{
    [super setDefaults];
    self.zoomRange = CGPointMake(1.0, 2.0);
    self.blurRange = CGPointMake(2.0, 10.0);
}

- (instancetype)initWithZoomRange:(CGPoint)zoomRange
                        blurRange:(CGPoint)blurRange
{
    self = [super init];
    if (self) {
        self.zoomRange = zoomRange;
        self.blurRange = blurRange;
    }
    return self;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    float curTime = sin(self.inputTime * M_PI);

    float currentScale = curTime * (self.zoomRange.y - self.zoomRange.x) + self.zoomRange.x;

    BCMMirrorTileFilter *mirrorFilter = [[BCMMirrorTileFilter alloc] initWithScale:currentScale offset:CGPointMake(0, 0)];
    mirrorFilter.inputImage = self.inputImage;

    CGFloat currentBlurRadius = curTime * (self.blurRange.y - self.blurRange.x) + self.blurRange.x;

    BCMZoomBlurFilter *zoomBlurFilter = [[BCMZoomBlurFilter alloc] initWithCenter:CGPointMake(0.5, 0.5) blurRadius:currentBlurRadius];
    zoomBlurFilter.inputImage = mirrorFilter.outputImage;

    return zoomBlurFilter.outputImage;
}

@end
