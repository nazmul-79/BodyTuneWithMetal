//
//  BCMShiftOverlayFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 13/7/20.
//

#import "BCMShiftOverlayFilter.h"

@implementation BCMShiftOverlayFilter

{
    MTIMultilayerCompositingFilter *compositeFilter;
    BCMMirrorTileFilter *mirrorTile;
}

- (NSString *)filterName
{
    return @"Shift Overlay Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMCGPointParameter alloc] initWithParameterName:@"inputOffset"]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputOffset = CGPointMake(20, 20);
    compositeFilter = [[MTIMultilayerCompositingFilter alloc] init];
    mirrorTile = [[BCMMirrorTileFilter alloc] initWithScale:1.0 offset:self.inputOffset];
}

- (instancetype)initWithOffset:(CGPoint)offset
{
    self = [super init];
    if (self) {
        self.inputOffset = offset;
    }
    return self;
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    mirrorTile.offset = self.inputOffset;
    mirrorTile.inputImage = self.inputImage;

    compositeFilter.inputBackgroundImage = self.inputImage;
    compositeFilter.layers = @[
        [[MTILayer alloc] initWithContent:mirrorTile.outputImage
                               layoutUnit:MTILayerLayoutUnitPixel
                                 position:CGPointMake((self.inputImage.size.width / 2),
                                                      (self.inputImage.size.height / 2))
                                     size:self.inputImage.size
                                 rotation:0.0
                                  opacity:0.25
                                blendMode:MTIBlendModeNormal]
    ];

    return compositeFilter.outputImage;
}

@end
