//
//  BCMTileZoomAnimateFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 9/6/20.
//

#import "BCMTileZoomAnimateFilter.h"

@implementation BCMTileZoomAnimateFilter

- (NSString *)filterName
{
    return @"Tile Zoom Animate Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    [parameters addObjectsFromArray:@[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputNumberOfSection"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputSmallSize"],
    ]];
    return parameters;
}

- (instancetype)initWithNumberOfSection:(int)numberOfSection smallSize:(float)smallSize
{
    self = [super init];
    if (self) {
        self.inputNumberOfSection = numberOfSection;
        self.inputSmallSize = smallSize;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputNumberOfSection = 4;
    self.inputSmallSize = 0.5;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    NSMutableArray<NSNumber *> *zoomArray = [[NSMutableArray alloc] init];
    NSMutableArray<NSNumber *> *sizeArray = [[NSMutableArray alloc] init];
    float sizeDiff = (1.0 - self.inputSmallSize) / self.inputNumberOfSection;
    float timePerAnimation = 1.0 / self.inputNumberOfSection;
    float startTime = 0.0;
    float currentSize = 1.0;
    [zoomArray addObject:@(1.0)];
    [sizeArray addObject:@(1.0)];
    for (int i = 0; (i < self.inputNumberOfSection) && (startTime < self.inputTime); i++) {
        float current = MIN(1.0, (self.inputTime - startTime) / timePerAnimation);
        [zoomArray addObject:@(1.0)];
        [sizeArray addObject:@(currentSize - (sizeDiff * current))];
        startTime += timePerAnimation;
        currentSize -= sizeDiff;
    }
    NSArray *reversedZoom = [[zoomArray reverseObjectEnumerator] allObjects];
    NSArray *reversedSize = [[sizeArray reverseObjectEnumerator] allObjects];
    BCMTileZoomFilter *tileZoomFilter = [[BCMTileZoomFilter alloc] initWithSizeScaleArray:reversedSize zoomScaleArray:reversedZoom];
    tileZoomFilter.inputImage = self.inputImage;
    return tileZoomFilter.outputImage;
}

@end
