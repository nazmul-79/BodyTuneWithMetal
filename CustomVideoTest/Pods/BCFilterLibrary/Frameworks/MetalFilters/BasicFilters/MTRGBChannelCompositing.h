//
//  MTRGBChannelCompositing.h
//  FilterCamera
//
//  Created by Nafis Ahmed on 1/28/19.
//  Copyright © 2019 Nafis Ahmed. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "FilterHelper.h"
@import MetalPetal;

NS_ASSUME_NONNULL_BEGIN

@interface MTRCChannelCompositing : NSObject<MTIFilter>

@property (nonatomic, strong) MTIImage *inputRedImage;
@property (nonatomic, strong) MTIImage *inputCyanImage;

@end

NS_ASSUME_NONNULL_END
