//
//  BCMRainEffectWithVideoMask.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 5/31/21.
//

#import "BCMRainEffectWithVideoMask.h"
#import "FilterHelper.h"

@interface BCMRainEffectWithVideoMask ()

@property (nonatomic) BCMVideoOverlayFilter *videoMask;

@end

@implementation BCMRainEffectWithVideoMask

- (NSString *)filterName
{
    return @"Rain Effect With Video Mask";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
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
    if (!self.inputImage || !self.inputOverlayURL) {
        return self.inputImage;
    }

    MTIImage *maskImage = [[MTIImage alloc] initWithColor:MTIColorBlack sRGB:false size:self.inputImage.size];
    self.videoMask.inputImage = maskImage;
    self.videoMask.inputTime = self.inputTime;

    maskImage = self.videoMask.outputImage;

    CIImage *ciMask = [[FilterHelper sharedInstance] convertMTIImageToCIImage:maskImage];
    CIImage *heightMask = [ciMask imageByApplyingFilter:@"CIHeightFieldFromMask"
                                    withInputParameters:@{
                                        kCIInputRadiusKey : @(2.0)
                                    }];
    CIImage *inputImage = [[FilterHelper sharedInstance] convertMTIImageToCIImage:self.inputImage];
    CIImage *outputImage = [CIFilter filterWithName:@"CIDisplacementDistortion"
                                withInputParameters:@{
                                    kCIInputImageKey : inputImage,
                                    @"inputDisplacementImage" : heightMask,
                                    kCIInputScaleKey : @(200.0)
                                }]
                               .outputImage;

    return [[FilterHelper sharedInstance] convertCIImageToMTIImage:outputImage];
}
@end
