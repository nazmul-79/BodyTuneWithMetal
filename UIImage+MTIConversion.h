//
//  UIImage+MTIConversion.h
//  BCEffectsLeap
//
//  Created by BCL-Device-12 on 8/2/23.
//

#import <UIKit/UIKit.h>
@import  MLImageSegmentationLibrary;
@import BCFilterLibrary;


NS_ASSUME_NONNULL_BEGIN

@interface UIImage (MTIConversion)

-(MTIImage *) toMTIImage;

//-(MLImageSegmentation *)getSegmentationFromHuaweiModelC;
//+(UIImage *) MTIImageToUIIMage:(MTIImage *)image;

@end

NS_ASSUME_NONNULL_END
