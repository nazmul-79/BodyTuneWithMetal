//
//  RectangleMaskGenerator.m
//  Camera
//
//  Created by Kazi Nayeem on 31/10/19.
//  Copyright © 2019 Brain Craft. All rights reserved.
//

#import "RectangleMaskGenerator.h"

@implementation RectangleWithTime

+ (instancetype)initWithRect:(CGRect)rect startTime:(CGFloat)startTime endTime:(CGFloat)endTime {
    RectangleWithTime *rectWithTime = [[RectangleWithTime alloc] init];
    rectWithTime.rectangle = rect;
    rectWithTime.startTime = startTime;
    rectWithTime.endTime = endTime;
    return rectWithTime;
}

@end

@implementation RectangleMaskGenerator

-(MTIImage *)outputImage {
    if (!self.inputImage || !self.rectArray) {
        return self.inputImage;
    }
    
    MTIMultilayerCompositingFilter *multilayerFilter = [[MTIMultilayerCompositingFilter alloc] init];
    multilayerFilter.inputBackgroundImage = [[MTIImage alloc] initWithColor:MTIColorClear sRGB:YES size:self.inputImage.size];
    NSMutableArray<MTILayer *> *layers = [[NSMutableArray alloc] init];
    for (int i = 0; i < self.rectArray.count; i++) {
        RectangleWithTime *now = self.rectArray[i];
        if (now.startTime <= self.inputTime && self.inputTime <= now.endTime) {
            MTILayer *layer = [[MTILayer alloc] initWithContent:[[MTIImage alloc] initWithColor:MTIColorWhite sRGB:YES size:self.inputImage.size]
                                                     layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                                       position:CGPointMake(now.rectangle.origin.x + (now.rectangle.size.width / 2.0), now.rectangle.origin.y + (now.rectangle.size.height / 2.0))
                                                           size:now.rectangle.size
                                                       rotation:0.0
                                                        opacity:1.0
                                                      blendMode:MTIBlendModeNormal];
            [layers addObject:layer];
        }
    }
    multilayerFilter.layers = layers;
    return multilayerFilter.outputImage;
}

@end
