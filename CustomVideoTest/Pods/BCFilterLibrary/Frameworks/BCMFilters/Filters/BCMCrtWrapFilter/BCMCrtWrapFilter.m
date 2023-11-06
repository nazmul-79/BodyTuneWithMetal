//
//  BCMCrtWrapFilter.m
//  AwesomeFilters
//
//  Created by Rafik Farhad on 21/6/20.
//  Copyright © 2020 BrainCraftApps. All rights reserved.
//

#import "BCMFilters.h"

@implementation BCMCrtWrapFilter

- (NSString *)filterName
{
    return @"CRT Wrap Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMCGPointParameter *pt = [[BCMCGPointParameter alloc] initWithParameterName:@"roundness"];
    pt.maxX = 5;
    pt.maxY = 5;
    pt.minX = 0;
    pt.minY = 0;
    return @[ pt ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.roundness = CGPointMake(3.2, 3.2);
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_crt_wrap";
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    return [self.class.kernel
             applyToInputImages:@[ self.inputImage ]
                     parameters:@{
                         @"displacement" : [MTIVector vectorWithCGPoint:self.roundness]
                     }
        outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(
                                    self.inputImage.size)
              outputPixelFormat:self.outputPixelFormat];
}

@end
