//
//  BCMCIPointillizeFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/22/21.
//

#import "BCMCIPointillizeFilter.h"
#import "FilterHelper.h"

@implementation BCMCIPointillizeFilter

- (NSString *)filterName
{
    return @"Pointillize Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputRadius"
                                                 minValue:0
                                                 maxValue:10
                                             defaultValue:5]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputRadius = 5;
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
    CIImage *outputImage = [cimage imageByApplyingFilter:@"CIPointillize"
                                     withInputParameters:@{
                                         @"inputRadius" : @(self.inputRadius)
                                     }];
    outputImage = [outputImage imageByCroppingToRect:self.inputImage.extent];
    return [[[MTIImage alloc] initWithCIImage:outputImage] imageByUnpremultiplyingAlpha];
}

@end
