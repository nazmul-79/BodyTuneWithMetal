//
//  BCMTileZoomFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 9/6/20.
//

#import "BCMTileZoomFilter.h"

@implementation BCMTileZoomFilter

- (NSString *)filterName
{
    return @"Tile Zoom Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMArrayParameter *sizeScale = [[BCMArrayParameter alloc] initWithParameterName:@"inputSizeScaleArray"
                                                                           itemType:[[BCMNumberParameter alloc]
                                                                                        initWithParameterName:@"item"]];
    BCMArrayParameter *zoomScale = [[BCMArrayParameter alloc] initWithParameterName:@"inputZoomScaleArray"
                                                                           itemType:[[BCMNumberParameter alloc]
                                                                                        initWithParameterName:@"item"]];
    return @[ sizeScale, zoomScale ];
}

- (instancetype)initWithSizeScaleArray:(NSArray<NSNumber *> *)sizeArray zoomScaleArray:(NSArray<NSNumber *> *)zoomArray
{
    self = [super init];
    if (self) {
        self.inputSizeScaleArray = sizeArray;
        self.inputZoomScaleArray = zoomArray;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputZoomScaleArray = @[ @(0.5), @(1.0) ];
    self.inputSizeScaleArray = @[ @(0.75), @(1.0) ];
}

- (MTIImage *)outputImage
{
    if (self.inputImage == nil || self.inputZoomScaleArray == nil || self.inputSizeScaleArray == nil) {
        return self.inputImage;
    }

    NSParameterAssert([self.inputZoomScaleArray count] == [self.inputSizeScaleArray count]);

    NSMutableArray<MTILayer *> *layers = [[NSMutableArray alloc] init];

    for (int i = (int)[self.inputZoomScaleArray count] - 1; i >= 0; i--) {
        float zoomScale = [self.inputZoomScaleArray objectAtIndex:i].floatValue;
        float sizeScale = [self.inputSizeScaleArray objectAtIndex:i].floatValue;

        MTITransformFilter *transfromFilter = [[MTITransformFilter alloc] init];
        transfromFilter.inputImage = self.inputImage;
        transfromFilter.transform = CATransform3DMakeAffineTransform(CGAffineTransformMakeScale(zoomScale, zoomScale));

        MTICropFilter *crop = [[MTICropFilter alloc] init];
        crop.inputImage = transfromFilter.outputImage;
        crop.scale = 1.0;
        crop.cropRegion = MTICropRegionMake(CGRectMake(0, 0, self.inputImage.size.width, self.inputImage.size.height), MTICropRegionUnitPixel);

        MTIImage *currentImage = crop.outputImage;

        MTILayer *layer = [[MTILayer alloc] initWithContent:currentImage
                                                 layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                                   position:CGPointMake(0.5, 0.5)
                                                       size:CGSizeMake(sizeScale, sizeScale)
                                                   rotation:0.0
                                                    opacity:1.0
                                                  blendMode:MTIBlendModeNormal];
        [layers addObject:layer];
    }
    MTIMultilayerCompositingFilter *compositeFilter = [[MTIMultilayerCompositingFilter alloc] init];
    compositeFilter.inputBackgroundImage = [[MTIImage alloc] initWithColor:MTIColorClear sRGB:false size:self.inputImage.size];
    compositeFilter.layers = layers;
    return compositeFilter.outputImage;
}

@end
