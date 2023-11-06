#ifdef __OBJC__
#import <UIKit/UIKit.h>
#else
#ifndef FOUNDATION_EXPORT
#if defined(__cplusplus)
#define FOUNDATION_EXPORT extern "C"
#else
#define FOUNDATION_EXPORT extern
#endif
#endif
#endif

#import "DLCPDoubleAxisSlider+Protected.h"
#import "DLCPDoubleAxisSlider.h"
#import "DLCPSingleAxisSlider+Protected.h"
#import "DLCPSingleAxisSlider.h"
#import "DLCPBackgroundLayer.h"
#import "DLCPCheckerBoard.h"
#import "DLCPIndicatorLayer.h"
#import "UIControl+DLCP.h"
#import "DLCPColorPickerController+Protected.h"
#import "DLCPColorPickerController.h"
#import "DLCPGradientColorPickerController+Protected.h"
#import "DLCPGradientColorPickerController.h"
#import "DLCPWaterfallColorPickerController+Protected.h"
#import "DLCPWaterfallColorPickerController.h"
#import "DLCPAlphaPicker.h"
#import "DLCPBrightnessPicker.h"
#import "DLCPHexPicker.h"
#import "DLCPHuePicker.h"
#import "DLCPHueSaturationPicker.h"
#import "DLCPSaturationBrightnessPicker.h"

FOUNDATION_EXPORT double DLColorPickerVersionNumber;
FOUNDATION_EXPORT const unsigned char DLColorPickerVersionString[];

