//
//  BCMCIZoomBlurFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/22/21.
//

#import "BCMCIZoomBlurFilter.h"
#import "FilterHelper.h"

@implementation BCMCIZoomBlurFilter

- (NSString *)filterName
{
    return @"Zoom Blur Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputAmount"
                                                 minValue:0.0
                                                 maxValue:1024
                                             defaultValue:100]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputAmount = 100;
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
    CIImage *outputImage = [cimage imageByApplyingFilter:@"CIZoomBlur"
                                     withInputParameters:@{
                                         @"inputAmount" : @(self.inputAmount),
                                         @"inputCenter" : [CIVector vectorWithCGPoint:CGPointMake(self.inputImage.extent.size.width / 2.0, self.inputImage.extent.size.height / 2.0)]
                                     }];
    outputImage = [outputImage imageByCroppingToRect:cimage.extent];
    return [[[MTIImage alloc] initWithCIImage:outputImage] imageByUnpremultiplyingAlpha];
}

@end
