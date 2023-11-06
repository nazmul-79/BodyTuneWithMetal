//
//  BCMMaskEffectFilter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 5/31/21.
//

#import "BCMMaskEffectFilter.h"
#import "FilterHelper.h"

@implementation BCMMaskEffectFilter

- (NSString *)filterName
{
    return @"Mask Effect Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    [parameters addObject:[[BCMFilterParameter alloc] initWithParameterName:@"inputFilter"]];
    [parameters addObject:[[BCMFilterParameter alloc] initWithParameterName:@"inputBackgroundFilter"]];
    [parameters addObject:[[BCMFilterParameter alloc] initWithParameterName:@"inputMaskGenerator"]];
    [parameters addObject:[[BCMEnumParameter alloc] initWithParameterName:@"inputBlendMode"
                                                          withStringEnums:MTIBlendModes.allModes]];
    return parameters;
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputFilter = nil;
    self.inputBackgroundFilter = nil;
    self.inputBlendMode = MTIBlendModeNormal;
}

- (instancetype)initWithFilter:(BCMBaseFilter *)filter maskGenerator:(BCMBaseFilter *)maskGenerator
{
    self = [super init];
    if (self) {
        self.inputFilter = filter;
        self.inputMaskGenerator = maskGenerator;
        self.inputBackgroundFilter = nil;
        self.inputBlendMode = MTIBlendModeNormal;
    }
    return self;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage || !self.inputMaskGenerator) {
        return self.inputImage;
    }
    if ([self.inputMaskGenerator isKindOfClass:[BCMTimeFilter class]]) {
        ((BCMTimeFilter *)self.inputMaskGenerator).inputTime = self.inputTime;
    }
    if ([self.inputMaskGenerator isKindOfClass:[MTITimeFilter class]]) {
        ((MTITimeFilter *)self.inputMaskGenerator).inputTime = self.inputTime;
    }
    self.inputMaskGenerator.inputImage = [[MTIImage alloc] initWithColor:MTIColorBlack sRGB:NO size:self.inputImage.size];

    MTIImage *maskImage = self.inputMaskGenerator.outputImage;
    MTIImage *effectImage = self.inputImage;
    if (self.inputFilter != nil) {
        if ([self.inputFilter isKindOfClass:[BCMTimeFilter class]]) {
            ((BCMTimeFilter *)self.inputFilter).inputTime = self.inputTime;
        }
        if ([self.inputFilter isKindOfClass:[MTITimeFilter class]]) {
            ((MTITimeFilter *)self.inputFilter).inputTime = self.inputTime;
        }
        self.inputFilter.inputImage = effectImage;

        effectImage = self.inputFilter.outputImage;
    }

    MTIImage *backgroundImage = self.inputImage;
    if (self.inputBackgroundFilter != nil) {
        if ([self.inputBackgroundFilter isKindOfClass:[BCMTimeFilter class]]) {
            ((BCMTimeFilter *)self.inputBackgroundFilter).inputTime = self.inputTime;
        }
        if ([self.inputBackgroundFilter isKindOfClass:[MTITimeFilter class]]) {
            ((MTITimeFilter *)self.inputBackgroundFilter).inputTime = self.inputTime;
        }
        self.inputBackgroundFilter.inputImage = backgroundImage;

        backgroundImage = self.inputBackgroundFilter.outputImage;
    }

    MTIMultilayerCompositingFilter *composeFilter = [[MTIMultilayerCompositingFilter alloc] init];
    composeFilter.inputBackgroundImage = backgroundImage;
    composeFilter.layers = @[
        [[MTILayer alloc] initWithContent:effectImage
                            contentRegion:backgroundImage.extent
                          compositingMask:[[MTIMask alloc] initWithContent:maskImage]
                               layoutUnit:MTILayerLayoutUnitFractionOfBackgroundSize
                                 position:CGPointMake(0.5, 0.5)
                                     size:CGSizeMake(1.0, 1.0)
                                 rotation:0.0
                                  opacity:1.0
                                blendMode:self.inputBlendMode]
    ];

    return composeFilter.outputImage;
}

@end
