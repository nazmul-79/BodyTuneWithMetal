//
//  BCMHorizontalFrameAddFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 5/23/21.
//

#import "BCMHorizontalFrameAddFilter.h"

@implementation BCMHorizontalFrameAddFilter

- (NSString *)filterName
{
    return @"Horizontal Frame Add";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMMTIImageParameter *image = [[BCMMTIImageParameter alloc] initWithParameterName:@"item"];
    BCMArrayParameter *inputImages = [[BCMArrayParameter alloc] initWithParameterName:@"inputImageArray" itemType:image];
    return @[ inputImages ];
}

// May return image larger than inputImages
- (MTIImage *)outputImage
{
    if (self.inputImageArray) {
        MTIMultilayerCompositingFilter *compositingFilter = [[MTIMultilayerCompositingFilter alloc] init];
        compositingFilter.inputBackgroundImage = [[MTIImage alloc]
            initWithColor:MTIColorBlack
                     sRGB:false
                     size:CGSizeMake(self.inputImageArray[0].size.width * self.inputImageArray.count,
                                     self.inputImageArray[0].size.height)];
        NSMutableArray<MTILayer *> *layers = [[NSMutableArray alloc] init];
        for (int i = 0; i < self.inputImageArray.count; i++) {
            CGFloat curMidX = (self.inputImageArray[i].size.width * i) + (self.inputImageArray[i].size.width / 2.0);
            CGFloat curMidY = (self.inputImageArray[i].size.height) / 2.0;
            MTILayer *curLayer = [[MTILayer alloc] initWithContent:self.inputImageArray[i] layoutUnit:MTILayerLayoutUnitPixel position:CGPointMake(curMidX, curMidY) size:self.inputImageArray[i].size rotation:0.0 opacity:1.0 blendMode:MTIBlendModeNormal];
            [layers addObject:curLayer];
        }
        compositingFilter.layers = layers;
        return compositingFilter.outputImage;
    }
    return nil;
}

@end
