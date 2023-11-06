//
//  BCMRGBColorToneFilter.h
//  BCFilterLibrary-BCFilterList
//
//  Created by BCL Device 8 on 21/9/22.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMRGBToneCurveFilter : BCMBaseFilter

@property (nonatomic, strong) NSArray<MTIVector *> *inputRedControlPoints;
@property (nonatomic, strong) NSArray<MTIVector *> *inputGreenControlPoints;
@property (nonatomic, strong) NSArray<MTIVector *> *inputBlueControlPoints;
@property (nonatomic, strong) NSArray<MTIVector *> *inputRGBCompositeControlPoints;
@property (nonatomic) float inputIntensity;

@end

NS_ASSUME_NONNULL_END
