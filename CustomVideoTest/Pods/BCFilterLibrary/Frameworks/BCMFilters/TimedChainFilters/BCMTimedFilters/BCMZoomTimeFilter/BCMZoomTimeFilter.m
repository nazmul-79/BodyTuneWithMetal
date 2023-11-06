//
//  BCMZoomTimeFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 9/8/20.
//

#import "BCMZoomTimeFilter.h"

@implementation BCMZoomTimeFilter

- (NSString *)filterName
{
    return @"Zoom Time Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    [parameters addObjectsFromArray:@[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputLowZoomLevel"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputHighZoomLevel"],
    ]];
    return parameters;
}

- (instancetype)initWithLowZoomLevel:(float)lowZoomLevel highZoomLevel:(float)highZoomLevel
{
    self = [super init];
    if (self) {
        self.inputLowZoomLevel = lowZoomLevel;
        self.inputHighZoomLevel = highZoomLevel;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputTimeFunctionType = BCMTimeFunctionTypeSine;
    self.inputLowZoomLevel = 0.9;
    self.inputHighZoomLevel = 1.4;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    double imageRatio = self.inputHighZoomLevel - self.inputTime * (self.inputHighZoomLevel - self.inputLowZoomLevel);
    BCMMirrorTileFilter *mirrorTile = [[BCMMirrorTileFilter alloc] init];
    mirrorTile.inputImage = self.inputImage;
    mirrorTile.scale = imageRatio;
    return mirrorTile.outputImage;
}

@end
