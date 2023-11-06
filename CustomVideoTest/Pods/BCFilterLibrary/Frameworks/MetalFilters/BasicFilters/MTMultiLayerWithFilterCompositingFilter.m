//
//  MTMultiLayerWithFilterCompositingFilter.m
//  FilterCamera
//
//  Created by Kazi Nayeem on 2/18/20.
//

#import "MTMultiLayerWithFilterCompositingFilter.h"
#import "BCMTimeFilter.h"

@implementation MTLayerWithFilter

- (instancetype)initWithFilter:(MTIUnaryImageRenderingFilter *)filter
                    layoutUnit:(MTILayerLayoutUnit)layoutUnit
                      position:(CGPoint)position
                          size:(CGSize)size
                      rotation:(float)rotation
                       opacity:(float)opacity
                     blendMode:(MTIBlendMode)blendMode {
    self = [super init];
    if (self) {
        self.inputFilter = filter;
        self.layoutUnit = layoutUnit;
        self.position = position;
        self.size = size;
        self.rotation = rotation;
        self.opacity = opacity;
        self.blendMode = blendMode;
    }
    return self;
}

- (MTILayer *)outputLayer {
    if (!self.inputImage) {
        return [[MTILayer alloc] initWithContent:[MTIImage transparentImage]
                                      layoutUnit:self.layoutUnit
                                        position:self.position
                                            size:self.size
                                        rotation:self.rotation
                                         opacity:self.opacity
                                       blendMode:self.blendMode];
    }
    MTIImage *outputImage = self.inputImage;
    if (self.inputFilter) {
        if ([self.inputFilter isKindOfClass:[MTITimeFilter class]]) {
            ((MTITimeFilter *)self.inputFilter).inputTime = self.inputTime;
        }
        if([self.inputFilter isKindOfClass:[BCMTimeFilter class]]) {
            ((BCMTimeFilter *) self.inputFilter).inputTime = self.inputTime;
        }
        self.inputFilter.inputImage = outputImage;
        outputImage = self.inputFilter.outputImage;
    }
    
    return [[MTILayer alloc] initWithContent:outputImage
                                  layoutUnit:self.layoutUnit
                                    position:self.position
                                        size:self.size
                                    rotation:self.rotation
                                     opacity:self.opacity
                                   blendMode:self.blendMode];
}

@end

@implementation MTMultiLayerWithFilterCompositingFilter

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setDefaults];
    }
    return self;
}

- (void)setDefaults {
    self.backgroundColor = MTIColorClear;
    self.isBackgroundOriginalImage = false;
}

- (MTIImage *)outputImage {
    if (!self.inputImage || !self.layers) {
        return self.inputImage;
    }
    NSMutableArray<MTILayer *> *layerImages = [[NSMutableArray alloc] init];
    for(int i = 0; i < self.layers.count; i++) {
        MTLayerWithFilter *layer = self.layers[i];
        layer.inputTime = self.inputTime;
        layer.inputImage = self.inputImage;
        [layerImages addObject:layer.outputLayer];
    }
    
    MTIMultilayerCompositingFilter *composite = [[MTIMultilayerCompositingFilter alloc] init];
    if (self.isBackgroundOriginalImage) {
        composite.inputBackgroundImage = self.inputImage;
    } else {
        composite.inputBackgroundImage = [[MTIImage alloc] initWithColor:self.backgroundColor sRGB:NO size:self.inputImage.size];
    }
    composite.layers = layerImages;
    MTIImage *outputImage = composite.outputImage;
    //NSLog(@"size %f %f", outputImage.size.width, outputImage.size.height);
    return outputImage;
}

@end
