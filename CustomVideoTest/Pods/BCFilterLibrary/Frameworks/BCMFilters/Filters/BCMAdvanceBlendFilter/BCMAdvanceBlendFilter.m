//
//  BCMAdvanceBlendFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 14/8/22.
//

#import "BCMAdvanceBlendFilter.h"

@implementation BCMAdvanceBlendFilter {
    MTIImage *blendImage;
    //    BCMSimpleHSVFilter *hsvFilter;
    BCMHSVBlurBandFilter *hsvFilter;
    BCMDuoToneFilter *duoToneFilter;
}

- (NSString *)filterName
{
    return @"Advance Blend Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray *filterParams = [[super inputParameters] mutableCopy];
    [filterParams addObjectsFromArray:@[
        [[BCMFileURLParameter alloc] initWithParameterName:@"inputBlendImageURL"
                                                  fileType:BCMFileTypeImage],
        [[BCMEnumParameter alloc] initWithParameterName:@"inputBlendMode"
                                        withStringEnums:MTIBlendModes.allModes],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputBlendOpacity"
                                                 minValue:0
                                                 maxValue:1
                                             defaultValue:1],

        [[BCMFilterParameter alloc] initWithParameterName:@"inputFilter1"],
        [[BCMStringParameter alloc] initWithParameterName:@"inputFilter1ParameterName"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputFilter1SliderValue"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputFilter1MinValue"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputFilter1MaxValue"],

        [[BCMFilterParameter alloc] initWithParameterName:@"inputFilter2"],
        [[BCMStringParameter alloc] initWithParameterName:@"inputFilter2ParameterName"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputFilter2SliderValue"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputFilter2MinValue"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputFilter2MaxValue"],

        [[BCMArrayParameter alloc]
            initWithParameterName:@"adjustFilters"
                         itemType:[[BCMFilterParameter alloc]
                                      initWithParameterName:@"filters"]],

        [[BCMArrayParameter alloc] initWithParameterName:@"inputAdjustFilterParameterNames"
                                                itemType:[[BCMStringParameter alloc] initWithParameterName:@"adjustParamName"]],

        [[BCMArrayParameter alloc] initWithParameterName:@"adjustFilterValues"
                                                itemType:[[BCMNumberParameter alloc] initWithParameterName:@"adjustValue"]],
        [[BCMArrayParameter alloc] initWithParameterName:@"adjustFilterMinValues"
                                                itemType:[[BCMNumberParameter alloc] initWithParameterName:@"adjustMinValue"]],
        [[BCMArrayParameter alloc] initWithParameterName:@"adjustFilterMaxValues"
                                                itemType:[[BCMNumberParameter alloc] initWithParameterName:@"adjustMaxValue"]],

        //        [[BCMNumberParameter alloc] initWithParameterName:@"hslColorIndex"],
        //        [[BCMNumberParameter alloc] initWithParameterName:@"hslInputHue"],
        //        [[BCMNumberParameter alloc] initWithParameterName:@"hslInputSaturation"],
        //        [[BCMNumberParameter alloc] initWithParameterName:@"hslInputLuminance"],
        [[BCMArrayParameter alloc] initWithParameterName:@"inputHSLShiftArray"
                                                itemType:[[BCMDictionaryParameter alloc]
                                                             initWithParameterName:@"value"
                                                                        andKeyType:[[BCMStringParameter alloc] initWithParameterName:@"key"]
                                                                      andValueType:[[BCMNumberParameter alloc] initWithParameterName:@"hslvaluenumber"]]],
    ]];
    return filterParams;
}

- (void)setInputBlendImageURL:(NSURL *)inputBlendImageURL
{
    _inputBlendImageURL = inputBlendImageURL;
    if (!_inputBlendImageURL) {
        return;
    }
    MTIImage *image = [[MTIImage alloc] initWithContentsOfURL:_inputBlendImageURL
                                                      options:@{
                                                          MTKTextureLoaderOptionSRGB : @(NO)
                                                      }];
    blendImage = [image imageByUnpremultiplyingAlpha];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputBlendImageURL = NULL;
    self.inputBlendMode = MTIBlendModeNormal;
    self.inputBlendOpacity = 1.0;
    self.inputFilter1 = NULL;
    self.inputFilter1SliderValue = 0;
    self.inputFilter1MinValue = 0;
    self.inputFilter1MaxValue = 0;
    self.inputFilter1ParameterName = NULL;

    self.inputFilter2 = NULL;
    self.inputFilter2ParameterName = NULL;
    self.inputFilter2SliderValue = 0;
    self.inputFilter2MinValue = 0;
    self.inputFilter2MaxValue = 0;

    self.adjustFilters = [[NSMutableArray alloc] init];
    self.inputAdjustFilterParameterNames = [[NSMutableArray alloc] init];
    self.adjustFilterValues = [[NSMutableArray alloc] init];
    self.adjustFilterMinValues = [[NSMutableArray alloc] init];
    self.adjustFilterMaxValues = [[NSMutableArray alloc] init];

    //    self.hslColorIndex = -1;
    //    self.hslInputHue = 0;
    //    self.hslInputSaturation = 0;
    //    self.hslInputLuminance = 0;
    self.inputHSLShiftArray = @[];

    duoToneFilter = [[BCMDuoToneFilter alloc] init];
    hsvFilter = [[BCMHSVBlurBandFilter alloc] init];
}

- (float)normalizeValue:(float)value
                withLow:(float)minValue
                andHigh:(float)maxValue
{
    return minValue + (maxValue - minValue) * value;
}

- (MTIImage *)getFilterAppliedImage:(MTIImage *)srcImage
{
    if (self.adjustFilters.count) {
        int i = 0;
        for (BCMBaseFilter *filter in self.adjustFilters) {
            if (self.inputAdjustFilterParameterNames[i]) {
                CGFloat normValue = [self normalizeValue:[self.adjustFilterValues[i] floatValue]
                                                 withLow:[self.adjustFilterMinValues[i] floatValue]
                                                 andHigh:[self.adjustFilterMaxValues[i] floatValue]];
                [filter setInputParametersWithValues:@{
                    self.inputAdjustFilterParameterNames[i] : @(normValue)
                }];
                filter.inputImage = srcImage;
                srcImage = filter.outputImage;
            }
            i += 1;
        }
    }
    if (self.inputFilter1) {
        if (self.inputFilter1ParameterName.length) {
            CGFloat normValue = [self normalizeValue:self.inputFilter1SliderValue
                                             withLow:self.inputFilter1MinValue
                                             andHigh:self.inputFilter1MaxValue];
            [self.inputFilter1 setInputParametersWithValues:@{
                self.inputFilter1ParameterName : @(normValue)
            }];
        }
        self.inputFilter1.inputImage = srcImage;
        srcImage = self.inputFilter1.outputImage;
    }
    if (self.inputFilter2) {
        if (self.inputFilter2ParameterName) {
            CGFloat normValue = [self normalizeValue:self.inputFilter2SliderValue
                                             withLow:self.inputFilter2MinValue
                                             andHigh:self.inputFilter2MaxValue];
            [self.inputFilter2 setInputParametersWithValues:@{
                self.inputFilter2ParameterName : @(normValue)
            }];
        }
        self.inputFilter2.inputImage = srcImage;
        srcImage = self.inputFilter2.outputImage;
    }
    if (self.inputHSLShiftArray.count) {
        //        hsvFilter.inputImage = srcImage;
        //        hsvFilter.inputSelectedColorIndex = self.hslColorIndex;
        //        hsvFilter.inputHue = self.hslInputHue;
        //        hsvFilter.inputSaturation = self.hslInputSaturation;
        //        hsvFilter.inputLightness = self.hslInputLuminance;
        //        srcImage = hsvFilter.outputImage;
        hsvFilter.inputImage = srcImage;
        hsvFilter.inputColorShiftInfoList = self.inputHSLShiftArray;
        srcImage = hsvFilter.outputImage;
    }
    return srcImage;
}

- (MTIImage *)outputImage
{
    if (!self.inputImage) {
        return self.inputImage;
    }
    MTIImage *finalImage = [self getFilterAppliedImage:self.inputImage];
    if (self.inputBlendImageURL) {
        duoToneFilter.inputImage = finalImage;
        duoToneFilter.inputBlendImageURL = self.inputBlendImageURL;
        duoToneFilter.inputBlendMode = self.inputBlendMode;
        duoToneFilter.inputOpacity = self.inputBlendOpacity;
        finalImage = duoToneFilter.outputImage;
    }
    return finalImage;
}

@end
