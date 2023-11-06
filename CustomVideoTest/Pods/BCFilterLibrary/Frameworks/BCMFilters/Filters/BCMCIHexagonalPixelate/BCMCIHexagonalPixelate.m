//
//  BCMHexagonalPixelate.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/20/21.
//

#import "BCMCIHexagonalPixelate.h"
#import "FilterHelper.h"

@implementation BCMCIHexagonalPixelate

- (NSString *)filterName
{
    return @"Hexagonal Pixelate";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"inputScale"
                                                 minValue:0
                                                 maxValue:7
                                             defaultValue:15]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputScale = 7;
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
    CIImage *outputImage = [cimage imageByApplyingFilter:@"CIHexagonalPixellate"
                                     withInputParameters:@{
                                         @"inputScale" : @(self.inputScale)
                                     }];
    outputImage = [outputImage imageByCroppingToRect:self.inputImage.extent];
    return [[[MTIImage alloc] initWithCIImage:outputImage] imageByUnpremultiplyingAlpha];
}

@end
