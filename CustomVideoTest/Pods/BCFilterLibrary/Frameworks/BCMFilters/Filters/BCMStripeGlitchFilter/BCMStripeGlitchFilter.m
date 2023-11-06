//
//  BCMStripeGlitchFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 31/5/21.
//

#import "BCMStripeGlitchFilter.h"

@implementation BCMStripeGlitchFilter

- (NSString *)filterName
{
    return @"Stripe Glitch Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    BCMFilterParameter *inputFilter = [[BCMFilterParameter alloc] initWithParameterName:@"inputFilter"];
    BCMNumberParameter *inputWidth = [[BCMNumberParameter alloc] initWithParameterName:@"inputWidth"];
    BCMNumberParameter *inputOffset = [[BCMNumberParameter alloc] initWithParameterName:@"inputOffset"];
    BCMNumberParameter *inputAngle = [[BCMNumberParameter alloc] initWithParameterName:@"inputAngle"];

    return @[
        inputFilter,
        inputWidth,
        inputOffset,
        inputAngle
    ];
}

- (instancetype)initWithFilter:(nullable BCMBaseFilter *)filter
                    stripWidth:(float)width
                        offset:(float)offset
                         angle:(float)angle
{
    if (self = [super init]) {
        self.inputFilter = filter;
        self.inputWidth = width;
        self.inputOffset = offset;
        self.inputAngle = angle;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputWidth = 40.0;
    self.inputOffset = 100;
    self.inputAngle = deg2rad(45);
}


- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return nil;
    }
    BCMStripeGenerator *stripeGenerator = [[BCMStripeGenerator alloc] initWithSize:self.inputImage.size
                                                                        stripWidth:self.inputWidth
                                                                            center:CGPointMake((self.inputImage.size.width / 2) - (self.inputWidth / 2), 0)
                                                                             angle:M_PI_2 + self.inputAngle];

    MTIImage *stripMask = stripeGenerator.outputImage;

    BCMMirrorTileFilter *transfromFilter = [[BCMMirrorTileFilter alloc]
        initWithScale:1.0
               offset:CGPointMake(self.inputOffset * cos(self.inputAngle), self.inputOffset * sin(self.inputAngle))];
    transfromFilter.inputImage = self.inputImage;

    MTIImage *shiftImage = transfromFilter.outputImage;

    if (self.inputFilter) {
        self.inputFilter.inputImage = shiftImage;
        shiftImage = self.inputFilter.outputImage;
    }

    MTIBlendWithMaskFilter *blendFilter = [[MTIBlendWithMaskFilter alloc] init];
    blendFilter.inputMask = [[MTIMask alloc] initWithContent:stripMask];
    blendFilter.inputImage = shiftImage;
    blendFilter.inputBackgroundImage = self.inputImage;

    return blendFilter.outputImage;
}

@end
