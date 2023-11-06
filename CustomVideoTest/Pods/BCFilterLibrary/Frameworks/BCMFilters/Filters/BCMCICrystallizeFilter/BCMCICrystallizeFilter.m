//
//  BCMCICrystallizeFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/22/21.
//

#import "BCMCICrystallizeFilter.h"
#import "FilterHelper.h"

@implementation BCMCICrystallizeFilter

- (NSString *)filterName
{
    return @"Crystallize Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputRadius"
                                                 minValue:0
                                                 maxValue:15
                                             defaultValue:7]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputRadius = 7;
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
    CIImage *outputImage = [cimage imageByApplyingFilter:@"CICrystallize"
                                     withInputParameters:@{
                                         @"inputRadius" : @(self.inputRadius)
                                     }];
    outputImage = [outputImage imageByCroppingToRect:self.inputImage.extent];
    return [[[MTIImage alloc] initWithCIImage:outputImage] imageByUnpremultiplyingAlpha];
}


@end
