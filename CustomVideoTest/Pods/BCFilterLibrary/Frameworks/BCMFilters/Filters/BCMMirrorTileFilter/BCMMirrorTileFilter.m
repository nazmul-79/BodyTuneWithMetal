//
//  BCMMirrorTileFilter.m
//  BCFilterLibrary
//
//  Created by Talat Mursalin on 12/7/20.
//

#import "BCMMirrorTileFilter.h"

@implementation BCMMirrorTileFilter

- (NSString *)filterName
{
    return @"Mirror Tile Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"scale"],
        [[BCMCGPointParameter alloc] initWithParameterName:@"offset"],
        [[BCMNumberParameter alloc] initWithParameterName:@"angle"]
    ];
}

- (instancetype)initWithScale:(float)scale offset:(CGPoint)offset
{
    return [self initWithScale:scale offset:offset angle:0.0];
}

- (instancetype)initWithScale:(float)scale offset:(CGPoint)offset angle:(float)angle
{
    self = [super init];
    if (self) {
        self.scale = scale;
        self.offset = offset;
        self.angle = angle;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.scale = 2.0;
    self.offset = CGPointMake(0.0, 0.0);
    self.angle = 0.0;
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_mirror_tile";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    simd_uint2 tileSize = (simd_uint2){
        (unsigned int)self.inputImage.size.width / self.scale,
        (unsigned int)self.inputImage.size.height / self.scale};
    MTIVector *tileSizeVector = [MTIVector vectorWithUInt2:tileSize];

    simd_float2 scale = (simd_float2){
        self.scale, self.scale};
    MTIVector *scaleVector = [MTIVector vectorWithFloat2:scale];

    simd_float2 offset = (simd_float2){
        (self.inputImage.size.width / 2.0) + self.offset.x,
        (self.inputImage.size.height / 2.0) + self.offset.y};
    MTIVector *offsetVector = [MTIVector vectorWithFloat2:offset];

    self.inputImage = [self.inputImage imageWithSamplerDescriptor:[MTISamplerDescriptor defaultSamplerDescriptorWithAddressMode:MTLSamplerAddressModeClampToEdge]];
    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"tileSize" : tileSizeVector,
                                          @"scale" : scaleVector,
                                          @"offset" : offsetVector,
                                          @"angle" : @(self.angle)
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
