//
//  MTMultiLayerWithFilterCompositingFilter.h
//  FilterCamera
//
//  Created by Kazi Nayeem on 2/18/20.
//

#import <Foundation/Foundation.h>
#import "FilterHelper.h"
@import MetalPetal;

NS_ASSUME_NONNULL_BEGIN

@interface MTLayerWithFilter : NSObject

@property (nonatomic, strong) MTIImage *inputImage;
@property (nonatomic) CGFloat inputTime;

@property (nonatomic, strong, nullable) MTIUnaryImageRenderingFilter *inputFilter;
@property (nonatomic) MTILayerLayoutUnit layoutUnit;
@property (nonatomic) CGPoint position;
@property (nonatomic) CGSize size;
@property (nonatomic) float rotation;
@property (nonatomic) float opacity;
@property (nonatomic) MTIBlendMode blendMode;
@property (nonatomic, readonly) MTILayer *outputLayer;

- (instancetype)init NS_UNAVAILABLE;

- (instancetype)initWithFilter:(nullable MTIUnaryImageRenderingFilter *)filter
                    layoutUnit:(MTILayerLayoutUnit)layoutUnit
                      position:(CGPoint)position
                          size:(CGSize)size
                      rotation:(float)rotation
                       opacity:(float)opacity
                     blendMode:(MTIBlendMode)blendMode;

@end

@interface MTMultiLayerWithFilterCompositingFilter : MTITimeFilter

@property (nonatomic, strong) NSArray<MTLayerWithFilter *> *layers;
@property (nonatomic) MTIColor backgroundColor;
@property (nonatomic) BOOL isBackgroundOriginalImage;

@end

NS_ASSUME_NONNULL_END
