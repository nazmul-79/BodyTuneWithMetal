//
//  BCMBoxBlurFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 5/19/21.
//

#import "BCMBoxBlurFilter.h"

@interface BCMBoxBlurFilter ()

@property (nonatomic, strong) MTIMPSBoxBlurFilter *boxBlurFilter;

@end

@implementation BCMBoxBlurFilter

- (NSString *)filterName
{
    return @"Box Blur Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMNumberParameter *inputWidth = [[BCMNumberParameter alloc] initWithParameterName:@"inputWidth"];
    inputWidth.minimumValue = 0;
    inputWidth.maximumValue = 1000;
    inputWidth.defaultValue = 5;

    BCMNumberParameter *inputHeight = [[BCMNumberParameter alloc] initWithParameterName:@"inputHeight"];
    inputHeight.minimumValue = 0;
    inputHeight.maximumValue = 1000;
    inputHeight.defaultValue = 5;

    return @[ inputWidth, inputHeight ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputWidth = 5;
    self.inputHeight = 5;
    self.boxBlurFilter = [[MTIMPSBoxBlurFilter alloc] init];
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    self.boxBlurFilter.inputImage = self.inputImage;
    self.boxBlurFilter.size = (simd_int2){
        self.inputWidth,
        self.inputHeight};
    return self.boxBlurFilter.outputImage;
}


@end
