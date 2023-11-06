//
//  FilterHelper.m
//  FilterCamera
//
//  Created by Nafis Ahmed on 3/11/19.
//  Copyright © 2019 Nafis Ahmed. All rights reserved.
//

#import "FilterHelper.h"

@implementation FilterWithDuration

int maxInt = INT_MAX;

+ (instancetype)withFilter:(id)filter duration:(CGFloat)duration {
    return [FilterWithDuration withFilter:filter duration:duration maxApplyCount:maxInt];
}

+ (instancetype)withFilter:(id)filter duration:(CGFloat)duration maxApplyCount:(int)maxApplyCount {
    return [FilterWithDuration withFilter:filter duration:duration maxApplyCount:maxApplyCount interval:0.0];
}

+ (instancetype)withFilter:(id)filter duration:(CGFloat)duration interval:(float)interval {
    return [FilterWithDuration withFilter:filter duration:duration maxApplyCount:maxInt interval:interval];
}

+ (instancetype)withFilter:(id)filter duration:(CGFloat)duration maxApplyCount:(int)maxApplyCount interval:(float)interval {
    NSArray<id> *filterArray = @[filter];
    return [FilterWithDuration withFilterArray:filterArray duration:duration maxApplyCount:maxApplyCount interval:interval];
}

+ (instancetype)withFilterArray:(NSArray<id> *)filterArray duration:(CGFloat)duration {
    return [FilterWithDuration withFilterArray:filterArray duration:duration maxApplyCount:maxInt];
}

+ (instancetype)withFilterArray:(NSArray<id> *)filterArray duration:(CGFloat)duration maxApplyCount:(int)maxApplyCount {
    return [FilterWithDuration withFilterArray:filterArray duration:duration maxApplyCount:maxApplyCount interval:0.0];
}

+ (instancetype)withFilterArray:(NSArray<id> *)filterArray duration:(CGFloat)duration interval:(float)interval {
    return [FilterWithDuration withFilterArray:filterArray duration:duration maxApplyCount:maxInt interval:interval];
}

+ (instancetype)withFilterArray:(NSArray<id> *)filterArray duration:(CGFloat)duration maxApplyCount:(int)maxApplyCount interval:(float)interval {
    FilterWithDuration *ret = [[FilterWithDuration alloc] init];
    ret.filterArray = filterArray;
    ret.duration = duration;
    ret.appliedCount = 0;
    ret.maxApplyCount = maxApplyCount;
    ret.interval = interval;
    return ret;
}

- (id)getFilterForAppliedCount {
    int curIndex = self.appliedCount % self.filterArray.count;
    return self.filterArray[curIndex];
}

@end

@implementation FilterHelper

+ (CIColor *)createCIColorWithRed:(int)red green:(int)green blue:(int)blue {
    CIColor *color = [CIColor colorWithRed:(red/255.0) green:(green/255.0) blue:(blue/255.0)];
    return color;
}

+ (CGFloat)positiveSineYForX:(CGFloat)x {
    CGFloat curVal = fabs( sin(x * M_PI * 2.0) );
    return curVal;
}

+ (id)deepCopy:(id)item {
    id trueDeepCopyitem = [NSKeyedUnarchiver unarchiveObjectWithData:
                           [NSKeyedArchiver archivedDataWithRootObject:item]];
    return trueDeepCopyitem;
}

+ (instancetype)sharedInstance {
    static FilterHelper *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[self alloc] init];
        sharedInstance.isSeekingEnable = false;
    });
    return sharedInstance;
}

- (MTIContext *)context {
    if (_context == nil) {
        _context = [[MTIContext alloc] initWithDevice:MTLCreateSystemDefaultDevice() error:nil];
    }
    return _context;
}

- (MTIImage *)convertCIImageToMTIImage:(CIImage *)ciImage {
    MTIImage *mtiImage = [[[MTIImage alloc] initWithCIImage:ciImage] imageWithCachePolicy:MTIImageCachePolicyTransient];
    mtiImage = [mtiImage imageByUnpremultiplyingAlpha];
    return mtiImage;
}

- (CIImage *)convertMTIImageToCIImage:(MTIImage *)mtiImage {
    if (self.context) {
        CIImage *ciImage = [self.context createCIImageFromImage:mtiImage error:nil];
        return ciImage;
    }
    return nil;
}

- (bool)isSeekingEnable {
    return _isSeekingEnable;
}
-(void)seekingEnable:(bool) state {
    NSLog(@"Seeking has changed %d", state);
    _isSeekingEnable = state;
}

+ (MTIColorMatrix) colorMatrixMakeFromFloat5x5:(float [5][5]) storage {
    MTIColorMatrix m = MTIColorMatrixIdentity;
    
    m.matrix.columns[0][0] = storage[0][0];
    m.matrix.columns[0][1] = storage[1][0];
    m.matrix.columns[0][2] = storage[2][0];
    m.matrix.columns[0][3] = storage[3][0];
    
    m.matrix.columns[1][0] = storage[0][1];
    m.matrix.columns[1][1] = storage[1][1];
    m.matrix.columns[1][2] = storage[2][1];
    m.matrix.columns[1][3] = storage[3][1];
    
    m.matrix.columns[2][0] = storage[0][2];
    m.matrix.columns[2][1] = storage[1][2];
    m.matrix.columns[2][2] = storage[2][2];
    m.matrix.columns[2][3] = storage[3][2];
    
    m.matrix.columns[3][0] = storage[0][3];
    m.matrix.columns[3][1] = storage[1][3];
    m.matrix.columns[3][2] = storage[2][3];
    m.matrix.columns[3][3] = storage[3][3];
    
    m.bias[0] = storage[4][0];
    m.bias[1] = storage[4][1];
    m.bias[2] = storage[4][2];
    m.bias[3] = storage[4][3];
    
    return m;
}

@end

@implementation MTITimeFilter

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.inputTime = 0.0;
        self.inputTimeFunctionType = TimeFunctionTypeLinear;
    }
    return self;
}

- (void)setInputTimeFunctionType:(TimeFunctionType)inputTimeFunctionType {
    switch (inputTimeFunctionType) {
        case TimeFunctionTypeLinear:
            _inputTimeFunction = ^(CGFloat time) {
                return time;
            };
            break;
        case TimeFunctionTypeLinearReverse:
            _inputTimeFunction = ^(CGFloat time) {
                return 1.0 - time;
            };
            break;
        case TimeFunctionTypeSine:
            _inputTimeFunction = ^(CGFloat time) {
                return sin(time * M_PI);
            };
            break;
        case TimeFunctionTypeCosine:
            _inputTimeFunction = ^(CGFloat time) {
                return 1.0 - sin(time * M_PI);
            };
            break;
        case TimeFunctionTypeStep2:
            _inputTimeFunction = ^(CGFloat time) {
                return stepTime(time, 2);
            };
            break;
        case TimeFunctionTypeStep3:
            _inputTimeFunction = ^(CGFloat time) {
                return stepTime(time, 3);
            };
            break;
        case TimeFunctionTypeStep4:
            _inputTimeFunction = ^(CGFloat time) {
                return stepTime(time, 4);
            };
            break;
        case TimeFunctionTypeStep5:
            _inputTimeFunction = ^(CGFloat time) {
                return stepTime(time, 4);
            };
            break;
        case TimeFunctionTypeCustom:
            break;
        default:
            NSAssert(false, @"Time Function Type not found.");
            break;
    }
    _inputTimeFunctionType = inputTimeFunctionType;
}

- (void)setInputTimeFunction:(TimeFunction)inputTimeFunction {
    _inputTimeFunctionType = TimeFunctionTypeCustom;
    _inputTimeFunction = [inputTimeFunction copy];
}

- (CGFloat)inputTime {
    return self.inputTimeFunction(_inputTime);
}

CGFloat stepTime(CGFloat time, int numberOfStep) {
    CGFloat stepSize = 1.0 / (numberOfStep + 1.0);
    return ceil(time / stepSize) * stepSize;
}

@end
