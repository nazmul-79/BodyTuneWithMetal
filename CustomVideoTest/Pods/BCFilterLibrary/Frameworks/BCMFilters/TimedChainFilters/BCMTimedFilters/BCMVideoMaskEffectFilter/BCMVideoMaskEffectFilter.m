//
//  BCMVideoMaskEffectFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 5/31/21.
//

#import "BCMVideoMaskEffectFilter.h"
#import "FilterHelper.h"

@interface BCMVideoMaskEffectFilter ()

@property (nonatomic) BCMVideoOverlayFilter *videoMask;

@end

@implementation BCMVideoMaskEffectFilter

- (NSString *)filterName
{
    return @"Video Mask Effect Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    [parameters addObject:[[BCMFilterParameter alloc] initWithParameterName:@"inputFilter"]];
    [parameters addObject:[[BCMFileURLParameter alloc] initWithParameterName:@"inputOverlayURL" fileType:BCMFileTypeVideo]];
    return parameters;
}

- (void)setInputOverlayURL:(NSURL *)inputOverlayURL
{
    _inputOverlayURL = inputOverlayURL;
    self.videoMask = [[BCMVideoOverlayFilter alloc] init];
    self.videoMask.inputOverlayURL = self.inputOverlayURL;
    self.videoMask.inputThreshold = 0.8;
    self.videoMask.inputImage = [[MTIImage alloc] initWithColor:MTIColorBlack sRGB:false size:self.inputImage.size];
}

- (MTIImage *)outputImage
{
    if (!self.inputImage || !self.inputOverlayURL || !self.inputFilter) {
        return self.inputImage;
    }

    MTIImage *maskImage = [[MTIImage alloc] initWithColor:MTIColorBlack sRGB:false size:self.inputImage.size];
    self.videoMask.inputImage = maskImage;
    self.videoMask.inputTime = self.inputTime;

    maskImage = self.videoMask.outputImage;
    MTIImage *effectImage = self.inputImage;
    if ([self.inputFilter isKindOfClass:[BCMTimeFilter class]]) {
        ((BCMTimeFilter *)self.inputFilter).inputTime = self.inputTime;
    }
    if ([self.inputFilter isKindOfClass:[MTITimeFilter class]]) {
        ((MTITimeFilter *)self.inputFilter).inputTime = self.inputTime;
    }
    self.inputFilter.inputImage = effectImage;

    effectImage = self.inputFilter.outputImage;

    MTIBlendWithMaskFilter *blendFilter = [[MTIBlendWithMaskFilter alloc] init];
    blendFilter.inputMask = [[MTIMask alloc] initWithContent:maskImage];
    blendFilter.inputImage = effectImage;
    blendFilter.inputBackgroundImage = self.inputImage;

    return blendFilter.outputImage;
}

@end
