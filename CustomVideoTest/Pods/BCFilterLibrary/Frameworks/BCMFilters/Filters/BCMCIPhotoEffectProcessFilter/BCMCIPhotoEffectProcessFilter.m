//
//  BCMCIPhotoEffectProcessFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/22/21.
//

#import "BCMCIPhotoEffectProcessFilter.h"
#import "FilterHelper.h"

@implementation BCMCIPhotoEffectProcessFilter

- (NSString *)filterName
{
    return @"CI Photo Effect Process Filter";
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
    CIImage *outputImage = [cimage imageByApplyingFilter:@"CIPhotoEffectProcess"];
    outputImage = [outputImage imageByCroppingToRect:self.inputImage.extent];
    return [[[MTIImage alloc] initWithCIImage:outputImage] imageByUnpremultiplyingAlpha];
}

@end
