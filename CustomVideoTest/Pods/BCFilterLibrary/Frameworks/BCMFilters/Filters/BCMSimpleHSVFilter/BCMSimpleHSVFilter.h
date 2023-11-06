//
//  BCMSimpleHSVFilter.h
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 8/8/22.
//

#import "BCMFilters.h"
#import <CoreImage/CoreImage.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface BCMSimpleHSVFilter : BCMBaseFilter

@property (nonatomic) NSInteger inputSelectedColorIndex;
@property (nonatomic) CGFloat inputHue;
@property (nonatomic) CGFloat inputSaturation;
@property (nonatomic) CGFloat inputLightness;

@end

NS_ASSUME_NONNULL_END
