//
//  BCMPixellateWithShapeFilter.m
//  BCFilterLibrary
//
//  Created by Asif Newaz on 19/9/21.
//

#import "BCMPixellateWithShapeFilter.h"

@implementation BCMPixellateWithShapeFilter

- (NSString *)filterName
{
    return @"Pixellate With Mask Shape";
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_pixellate_with_shape";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMCGRectParameter *pixellateRect = [[BCMCGRectParameter alloc] initWithParameterName:@"pixellateRegion"];
    BCMCGSizeParameter *pixellatesize = [[BCMCGSizeParameter alloc] initWithParameterName:@"pixellateScale"];
    BCMMTIImageParameter *imageParam = [[BCMMTIImageParameter alloc] initWithParameterName:@"maskImage"];
    pixellatesize.maxWidth = 20;
    pixellatesize.minWidth = 0;
    pixellatesize.maxHeight = 20;
    pixellatesize.minHeight = 0;

    return @[ pixellateRect, pixellatesize, imageParam ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.pixellateRegion = CGRectMake(0, 0, 150, 150);
    self.pixellateScale = CGSizeMake(10, 10);
}

- (MTIImage *)outputImage
{
    if (!self.inputImage || !self.maskImage) {
        return self.inputImage;
    }
    self.maskImage = [self.maskImage imageByUnpremultiplyingAlpha];
    MTIImage *outputImage = self.inputImage;


    outputImage = [self.class.kernel applyToInputImages:@[ outputImage, self.maskImage ]
                                             parameters:@{
                                                 @"scale" : [MTIVector vectorWithCGSize:CGSizeMake(MAX(self.pixellateScale.width, 1), MAX(self.pixellateScale.height, 1))],
                                                 @"area" : [MTIVector vectorWithCGRect:self.pixellateRegion]
                                             }
                                outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(outputImage.size)
                                      outputPixelFormat:self.outputPixelFormat];

    return outputImage;
}

@end
