//
//  BCMHorizontalScrollFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/27/20.
//

#import "BCMHorizontalScrollFilter.h"
#import "FilterHelper.h"

@implementation BCMHorizontalScrollFilter

- (NSString *)filterName
{
    return @"Horizontal Scroll Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    BCMNumberParameter *scrollCount = [[BCMNumberParameter alloc] initWithParameterName:@"inputScrollCount"];
    scrollCount.minimumValue = 0;
    scrollCount.defaultValue = 0;
    [parameters addObjectsFromArray:@[
        [[BCMArrayParameter alloc] initWithParameterName:@"inputFilterArray"
                                                itemType:[[BCMFilterParameter alloc] initWithParameterName:@"Item"]],
        scrollCount,
        [[BCMBooleanParameter alloc] initWithParameterName:@"inputDirection"],
    ]];
    return parameters;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputDirection = false;
    self.inputScrollCount = 0;
}

- (instancetype)initWithFilterArray:(NSArray<BCMBaseFilter *> *)filterArray
                        scrollCount:(int)scrollCount
                          direction:(bool)direction
{
    self = [super init];
    if (self) {
        self.inputFilterArray = filterArray;
        self.inputScrollCount = scrollCount;
        self.inputDirection = direction;
    }
    return self;
}

- (MTIImage *)outputImage
{
    if (self.inputImage == nil || self.inputFilterArray.count == 0) {
        return self.inputImage;
    }
    CGRect imageRect = self.inputImage.extent;
    NSMutableArray<MTIImage *> *imageArray = [[NSMutableArray alloc] init];
    for (int i = 0; i < self.inputFilterArray.count; i++) {
        BCMBaseFilter *curFilter = self.inputFilterArray[i];
        if ([curFilter isKindOfClass:[BCMTimeFilter class]]) {
            /// TODO: compute input time for each filters
            ((BCMTimeFilter *)curFilter).inputTime = self.inputTime;
        }
        if ([curFilter isKindOfClass:[MTITimeFilter class]]) {
            /// TODO: compute input time for each filters
            ((MTITimeFilter *)curFilter).inputTime = self.inputTime;
        }
        curFilter.inputImage = self.inputImage;
        [imageArray addObject:curFilter.outputImage];
    }
    [imageArray addObject:imageArray[0]];

    NSArray<MTIImage *> *finalImages = imageArray;
    if (self.inputDirection == true) {
        finalImages = [[imageArray reverseObjectEnumerator] allObjects];
    }

    BCMHorizontalFrameAddFilter *addFilter = [[BCMHorizontalFrameAddFilter alloc] init];
    addFilter.inputImageArray = finalImages;

    MTICropFilter *cropFilter = [[MTICropFilter alloc] init];
    cropFilter.inputImage = addFilter.outputImage;
    CGFloat currentPos = fmod(self.inputScrollCount * fabs((self.inputDirection ? 1.0 : 0.0) - self.inputTime), imageArray.count - 1);
    cropFilter.cropRegion = MTICropRegionMake(CGRectMake((currentPos * imageRect.size.width), 0.0,
                                                         self.inputImage.size.width, self.inputImage.size.height),
                                              MTICropRegionUnitPixel);
    return cropFilter.outputImage;
}

@end
