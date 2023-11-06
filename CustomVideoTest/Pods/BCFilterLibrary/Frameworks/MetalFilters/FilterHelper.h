//
//  FilterHelper.h
//  FilterCamera
//
//  Created by Nafis Ahmed on 3/11/19.
//  Copyright © 2019 Nafis Ahmed. All rights reserved.
//

#import <CoreImage/CoreImage.h>
@import MetalPetal;

NS_ASSUME_NONNULL_BEGIN

@interface FilterWithDuration<ObjectType> : NSObject

@property (nonatomic) NSArray<ObjectType> *filterArray;
@property (nonatomic) CGFloat duration;

@property (nonatomic) int appliedCount;
@property (nonatomic) int maxApplyCount;
@property (nonatomic) float interval;

@property (nonatomic) bool willAlwaysRun;

+ (instancetype)withFilter:(ObjectType)filter duration:(CGFloat)duration;
+ (instancetype)withFilter:(ObjectType)filter duration:(CGFloat)duration maxApplyCount:(int)maxApplyCount;
+ (instancetype)withFilter:(id)filter duration:(CGFloat)duration interval:(float)interval;
+ (instancetype)withFilter:(id)filter duration:(CGFloat)duration maxApplyCount:(int)maxApplyCount interval:(float)interval;

+ (instancetype)withFilterArray:(NSArray<ObjectType> *)filterArray duration:(CGFloat)duration;
+ (instancetype)withFilterArray:(NSArray<ObjectType> *)filterArray duration:(CGFloat)duration maxApplyCount:(int)maxApplyCount;
+ (instancetype)withFilterArray:(NSArray<id> *)filterArray duration:(CGFloat)duration interval:(float)interval;
+ (instancetype)withFilterArray:(NSArray<id> *)filterArray duration:(CGFloat)duration maxApplyCount:(int)maxApplyCount interval:(float)interval ;

- (ObjectType)getFilterForAppliedCount;

@end

@interface FilterHelper : NSObject

+ (CIColor *)createCIColorWithRed:(int)red green:(int)green blue:(int)blue;
+ (CGFloat)positiveSineYForX:(CGFloat)x;
+ (id)deepCopy:(id)item;

@property (nonatomic, strong) MTIContext *context;
@property (nonatomic) bool isSeekingEnable;

+ (instancetype)sharedInstance;
- (MTIImage *)convertCIImageToMTIImage:(CIImage *)ciImage;
- (CIImage *)convertMTIImageToCIImage:(MTIImage *)mtiImage;

-(bool)isSeekingEnable;
-(void)seekingEnable:(bool) state;

+ (MTIColorMatrix) colorMatrixMakeFromFloat5x5:(float [_Nonnull 5][5]) storage;

@end

typedef enum{
    TimeFunctionTypeLinear,
    TimeFunctionTypeLinearReverse,
    TimeFunctionTypeSine,
    TimeFunctionTypeCosine,
    TimeFunctionTypeStep2,
    TimeFunctionTypeStep3,
    TimeFunctionTypeStep4,
    TimeFunctionTypeStep5,
    TimeFunctionTypeCustom
} TimeFunctionType;

typedef CGFloat (^TimeFunction)(CGFloat time);

@interface MTITimeFilter : MTIUnaryImageRenderingFilter

@property (nonatomic) CGFloat inputTime;
@property (nonatomic) TimeFunctionType inputTimeFunctionType;
@property (nonatomic, strong) TimeFunction inputTimeFunction;

@end

NS_ASSUME_NONNULL_END
