//
//  BCMCIMotionBlurFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/22/21.
//

#import "BCMCIMotionBlurFilter.h"
#import "FilterHelper.h"

@implementation BCMCIMotionBlurFilter

- (NSString *)filterName
{
    return @"Motion Blur Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputRadius"
                                                 minValue:0.0
                                                 maxValue:1024
                                             defaultValue:100],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputAngle"
                                                 minValue:-2.0 * M_PI
                                                 maxValue:2.0 * M_PI
                                             defaultValue:0]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputRadius = 100;
    self.inputAngle = 0;
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    NSError *error = nil;
    CIImage *cimage = [FilterHelper.sharedInstance.context createCIImageFromImage:self.inputImage error:&error];
    if (cimage == nil) {
        NSLog(@"Error %@", error);
    }
    CIImage *outputImage = [cimage imageByApplyingFilter:@"CIMotionBlur"
                                     withInputParameters:@{
                                         @"inputRadius" : @(self.inputRadius),
                                         @"inputAngle" : @(self.inputAngle)
                                     }];
    outputImage = [outputImage imageByCroppingToRect:cimage.extent];
    return [[[MTIImage alloc] initWithCIImage:outputImage] imageByUnpremultiplyingAlpha];
}

@end
