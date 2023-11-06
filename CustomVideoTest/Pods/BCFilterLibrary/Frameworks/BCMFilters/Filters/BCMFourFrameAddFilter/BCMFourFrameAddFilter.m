//
//  BCMFourFrameAddFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 5/23/21.
//

#import "BCMFourFrameAddFilter.h"

@implementation BCMFourFrameAddFilter

- (NSString *)filterName
{
    return @"Four-Frame Add";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMMTIImageParameter *image = [[BCMMTIImageParameter alloc] initWithParameterName:@"item"];
    BCMArrayParameter *inputImages = [[BCMArrayParameter alloc] initWithParameterName:@"inputImageArray" itemType:image];
    inputImages.minimumNumberOfItem = 4;
    inputImages.maximumNumberOfItem = 4;
    return @[ inputImages ];
}

// May return image larger than inputImages
- (MTIImage *)outputImage
{
    if (self.inputImageArray.count != 4) {
        return self.inputImageArray[0];
    }
    MTIMultilayerCompositingFilter *compositingFilter = [[MTIMultilayerCompositingFilter alloc] init];
    compositingFilter.inputBackgroundImage = [[MTIImage alloc] initWithColor:MTIColorBlack sRGB:false size:self.inputImageArray[0].size];
    float widthMidPoint = self.inputImageArray[0].size.width / 2;
    float heightMidPoint = self.inputImageArray[0].size.height / 2;
    // TODO: Currently only works with inputImageArray.count==4, have to **generalize**
    compositingFilter.layers = @[
        [[MTILayer alloc] initWithContent:self.inputImageArray[0]
                               layoutUnit:MTILayerLayoutUnitPixel
                                 position:CGPointMake((widthMidPoint / 2.0), (heightMidPoint / 2.0))
                                     size:CGSizeMake(widthMidPoint, heightMidPoint)
                                 rotation:0.0
                                  opacity:1.0
                                blendMode:MTIBlendModeNormal],
        [[MTILayer alloc] initWithContent:self.inputImageArray[1]
                               layoutUnit:MTILayerLayoutUnitPixel
                                 position:CGPointMake(widthMidPoint * (3.0 / 2), (heightMidPoint / 2.0))
                                     size:CGSizeMake(widthMidPoint, heightMidPoint)
                                 rotation:0.0
                                  opacity:1.0
                                blendMode:MTIBlendModeNormal],
        [[MTILayer alloc] initWithContent:self.inputImageArray[2]
                               layoutUnit:MTILayerLayoutUnitPixel
                                 position:CGPointMake((widthMidPoint / 2.0), heightMidPoint * (3.0 / 2))
                                     size:CGSizeMake(widthMidPoint, heightMidPoint)
                                 rotation:0.0
                                  opacity:1.0
                                blendMode:MTIBlendModeNormal],
        [[MTILayer alloc] initWithContent:self.inputImageArray[3]
                               layoutUnit:MTILayerLayoutUnitPixel
                                 position:CGPointMake(widthMidPoint * (3.0 / 2), heightMidPoint * (3.0 / 2))
                                     size:CGSizeMake(widthMidPoint, heightMidPoint)
                                 rotation:0.0
                                  opacity:1.0
                                blendMode:MTIBlendModeNormal]

    ];
    return compositingFilter.outputImage;
}

@end
