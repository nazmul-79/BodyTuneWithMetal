//
//  BCMGaussBlurFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/23/20.
//

#import "BCMGaussBlurFilter.h"

@interface BCMGaussBlurFilter ()

@property (nonatomic, strong) MTIMPSGaussianBlurFilter *blurFilter;

@end

@implementation BCMGaussBlurFilter

- (NSString *)filterName
{
    return @"Gauss Blur";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputBlurRadius = [[BCMNumberParameter alloc] initWithParameterName:@"inputBlurRadius"];
    inputBlurRadius.minimumValue = 0;
    inputBlurRadius.maximumValue = 150;
    inputBlurRadius.defaultValue = 50;
    return @[ inputBlurRadius ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputBlurRadius = 50;
    self.blurFilter = [[MTIMPSGaussianBlurFilter alloc] init];
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    self.blurFilter.inputImage = self.inputImage;
    self.blurFilter.radius = self.inputBlurRadius;
    return self.blurFilter.outputImage;
}

@end
