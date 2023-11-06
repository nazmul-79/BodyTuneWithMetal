//
//  UIImage+MTIConversion.m
//  BCEffectsLeap
//
//  Created by BCL-Device-12 on 8/2/23.
//

#import <Foundation/Foundation.h>
#import "UIImage+MTIConversion.h"
#import "BCEffectsLeap-Swift.h"


@implementation UIImage (MTIConversion)

//-(MTIImage *) toMTIImage
//{
//    MTIContext *context = [BCAIUtilities getMTIContext];
//    if(context == nil){
//        return nil;
//    }
//
//    MTIImage *output = [[[MTIImage alloc] initWithCGImage:self.CGImage
//                                           loadingOptions:nil
//                                                 isOpaque:YES]
//                        imageWithCachePolicy:MTIImageCachePolicyTransient];
//
//    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.1 * NSEC_PER_SEC)),
//                   dispatch_get_main_queue(), ^{
//        [context reclaimResources];
//    });
//    return output;
//}



-(MTIImage *) toMTIImage
{
    MTIContext *context = [BCAIUtilities getMTIContext];
    if(context == nil){
        return nil;
    }
    MTIImage *output = [[[[MTIImage alloc] initWithCGImage:self.CGImage
                                            loadingOptions:nil
                                                  isOpaque:NO]
                         imageWithCachePolicy:MTIImageCachePolicyTransient] imageByUnpremultiplyingAlpha];
//
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.1 * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        [context reclaimResources];
    });
    return output;
}

//-(MTIImage *)toMTIImage{
//    return [[MTIImage alloc] initWithCGImage:self.CGImage
//                                     options:@{
//        MTKTextureLoaderOptionSRGB : @(NO)
//    }];
//}


//- (MLImageSegmentation *)getSegmentationFromHuaweiModelC {
//    MLImageSegmentationSetting *setting = [[MLImageSegmentationSetting alloc] init];
//    setting.exact = YES;
//    setting.analyzerType = MLImageSegmentationAnalyzerTypeImage;
//    setting.scene = MLImageSegmentationSceneAll;
//    MLFrame *mlFrame = [[MLFrame alloc] initWithImage:self];
//    
//    MLImageSegmentation *segmentation = [MLImageSegmentationAnalyzer.sharedInstance analyseFrame:mlFrame];
//    return segmentation;
//    
//}

@end
