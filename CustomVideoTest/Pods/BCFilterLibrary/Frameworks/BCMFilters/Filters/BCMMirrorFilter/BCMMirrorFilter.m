//
//  BCMMirrorFilter.m
//  Camera
//
//  Created by Talat Mursalin on 20/7/20.
//  Copyright © 2020 Brain Craft. All rights reserved.
//

#import "BCMMirrorFilter.h"

@implementation BCMMirrorFilter

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.inputMirrorX = true;
        self.inputMirrorY = false;
    }
    return self;
}

- (instancetype)initWithAxisX:(bool)mirrorX AxisY:(bool)mirrorY
{
    self = [super init];
    if (self) {
        self.inputMirrorX = mirrorX;
        self.inputMirrorY = mirrorY;
    }
    return self;
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMBooleanParameter alloc] initWithParameterName:@"inputMirrorX"],
        [[BCMBooleanParameter alloc] initWithParameterName:@"inputMirrorY"],
    ];
}

+ (NSString *)filterName
{
    return @"bcm_mirror";
}

+ (NSString *)fragmentFunctionForShader
{
    return @"bcm_mirror";
}

- (MTIImage *)outputImage
{
    return [self.class.kernel applyToInputImages:@[ self.inputImage ]
                                      parameters:@{
                                          @"mirrorX" : @(self.inputMirrorX),
                                          @"mirrorY" : @(self.inputMirrorY),
                                      }
                         outputTextureDimensions:MTITextureDimensionsMake2DFromCGSize(self.inputImage.size)
                               outputPixelFormat:self.outputPixelFormat];
}

@end
