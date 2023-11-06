//
//  BCMTileZoomTimeFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 9/6/20.
//

#import "BCMTileZoomTimeFilter.h"

@implementation BCMTileZoomTimeFilter

- (NSString *)filterName
{
    return @"Tile Zoom Time Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    [parameters addObjectsFromArray:@[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputNumberOfSection"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputSmallSize"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputZoomDiff"],
    ]];
    return parameters;
}

- (instancetype)initWithNumberOfSection:(int)numberOfSection smallSize:(float)smallSize zoomDiff:(float)zoomDiff
{
    self = [super init];
    if (self) {
        self.inputNumberOfSection = numberOfSection;
        self.inputSmallSize = smallSize;
        self.inputZoomDiff = zoomDiff;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputNumberOfSection = 3;
    self.inputSmallSize = 0.5;
    self.inputZoomDiff = 0.5;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    NSMutableArray<NSNumber *> *zoomArray = [[NSMutableArray alloc] init];
    NSMutableArray<NSNumber *> *sizeArray = [[NSMutableArray alloc] init];
    float minSize = self.inputSmallSize + ((1.0 - self.inputTime) * (1.0 - self.inputSmallSize));
    float zoom = 1.0;
    float scale = minSize;
    for (int i = 0; i < self.inputNumberOfSection; i++) {
        [zoomArray addObject:@(zoom)];
        [sizeArray addObject:@(scale)];
        zoom += self.inputZoomDiff;
        scale += (1.0 - minSize) / (self.inputNumberOfSection - 1);
    }
    BCMTileZoomFilter *tileZoomFilter = [[BCMTileZoomFilter alloc] initWithSizeScaleArray:sizeArray zoomScaleArray:zoomArray];
    tileZoomFilter.inputImage = self.inputImage;
    return tileZoomFilter.outputImage;
}

@end
