//
//  RectangleMaskGenerator.h
//  Camera
//
//  Created by Kazi Nayeem on 31/10/19.
//  Copyright © 2019 Brain Craft. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "FilterHelper.h"

@interface RectangleWithTime : NSObject

@property (nonatomic) CGRect rectangle;
@property (nonatomic) CGFloat startTime;
@property (nonatomic) CGFloat endTime;

+ (nonnull instancetype)initWithRect:(CGRect)rect startTime:(CGFloat)startTime endTime:(CGFloat)endTime;

@end

@import MetalPetal;

NS_ASSUME_NONNULL_BEGIN

@interface RectangleMaskGenerator : MTITimeFilter

@property (nonatomic, strong) NSArray<RectangleWithTime *> *rectArray;

@end

NS_ASSUME_NONNULL_END
