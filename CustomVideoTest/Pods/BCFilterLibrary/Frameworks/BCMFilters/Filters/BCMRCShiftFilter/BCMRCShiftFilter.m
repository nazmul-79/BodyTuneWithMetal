//
//  BCMRCShiftFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/25/20.
//

#import "BCMRCShiftFilter.h"
#import "MTRGBChannelCompositing.h"

@implementation BCMRCShiftFilter

- (NSString *)filterName
{
    return @"RC Shift Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMCGPointParameter alloc] initWithParameterName:@"inputRedShift"],
        [[BCMCGPointParameter alloc] initWithParameterName:@"inputCyanShift"],
    ];
}

- (instancetype)initWithRedShift:(CGPoint)redShift cyanShift:(CGPoint)cyanShift
{
    self = [super init];
    if (self) {
        self.inputRedShift = redShift;
        self.inputCyanShift = cyanShift;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputRedShift = CGPointMake(0, 0);
    self.inputCyanShift = CGPointMake(0, 0);
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }

    BCMMirrorTileFilter *mirrorFilter1 = [[BCMMirrorTileFilter alloc] init];
    mirrorFilter1.inputImage = self.inputImage;
    mirrorFilter1.scale = 1.0;
    mirrorFilter1.offset = self.inputRedShift;
    MTIImage *redImage = mirrorFilter1.outputImage;

    BCMMirrorTileFilter *mirrorFilter2 = [[BCMMirrorTileFilter alloc] init];
    mirrorFilter2.inputImage = self.inputImage;
    mirrorFilter2.scale = 1.0;
    mirrorFilter2.offset = self.inputCyanShift;
    MTIImage *cyanImage = mirrorFilter2.outputImage;

    MTRCChannelCompositing *compositeFilter = [[MTRCChannelCompositing alloc] init];
    compositeFilter.inputRedImage = redImage;
    compositeFilter.inputCyanImage = cyanImage;

    return compositeFilter.outputImage;
}

@end
