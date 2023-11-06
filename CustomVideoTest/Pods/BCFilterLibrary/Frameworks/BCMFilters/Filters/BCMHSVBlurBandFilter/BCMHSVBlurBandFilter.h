//
//  MultibandHSVFilter.h
//  ProjectHSL
//
//  Created by Preet Minhas on 05/05/21.
//

#ifndef MultibandHSVFilter_h
#define MultibandHSVFilter_h

#import "BCMFilters.h"
#import <CoreImage/CoreImage.h>
#import <UIKit/UIKit.h>

@interface BCMHSVBlurBandFilter : BCMBaseFilter

@property (nonatomic, strong) NSArray<NSDictionary *> *inputColorShiftInfoList;

@end

#endif /* MultibandHSVFilter_h */
