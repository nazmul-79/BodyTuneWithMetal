//
//  BCMAdvanceBlendFilter.h
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 14/8/22.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMAdvanceBlendFilter : BCMBaseFilter

@property (nonatomic, strong, nullable) NSURL *inputBlendImageURL;
@property (nonatomic, strong, nullable) MTIBlendMode inputBlendMode;
@property (nonatomic) CGFloat inputBlendOpacity;

@property (nonatomic, strong, nullable) BCMBaseFilter *inputFilter1;
@property (nonatomic, strong, nullable) NSString *inputFilter1ParameterName;
@property (nonatomic) CGFloat inputFilter1SliderValue;
@property (nonatomic) CGFloat inputFilter1MaxValue;
@property (nonatomic) CGFloat inputFilter1MinValue;

@property (nonatomic, strong, nullable) BCMBaseFilter *inputFilter2;
@property (nonatomic, strong, nullable) NSString *inputFilter2ParameterName;
@property (nonatomic) CGFloat inputFilter2SliderValue;
@property (nonatomic) CGFloat inputFilter2MaxValue;
@property (nonatomic) CGFloat inputFilter2MinValue;

@property (nonatomic, strong, nullable) NSMutableArray<BCMBaseFilter *> *adjustFilters;
@property (nonatomic, strong, nullable) NSMutableArray<NSString *> *inputAdjustFilterParameterNames;
@property (nonatomic) NSMutableArray<NSNumber *> *adjustFilterValues;
@property (nonatomic) NSMutableArray<NSNumber *> *adjustFilterMinValues;
@property (nonatomic) NSMutableArray<NSNumber *> *adjustFilterMaxValues;

//@property (nonatomic) NSInteger hslColorIndex;
//@property (nonatomic) CGFloat hslInputHue;
//@property (nonatomic) CGFloat hslInputSaturation;
//@property (nonatomic) CGFloat hslInputLuminance;

@property (nonatomic, strong) NSArray<NSDictionary *> *inputHSLShiftArray;

@end

NS_ASSUME_NONNULL_END
