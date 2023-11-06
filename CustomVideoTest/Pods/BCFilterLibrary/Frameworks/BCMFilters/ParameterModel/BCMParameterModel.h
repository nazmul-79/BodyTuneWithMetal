//
//  BCMParameterModel.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/23/20.
//  Copyright © 2020 kazi-nayeem. All rights reserved.
//

#import "BCMCoder.h"
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, BCMParameterType) {
    BCMParameterTypeUnknown,

    BCMParameterTypeNumber,
    BCMParameterTypeBoolean,
    BCMParameterTypeString,

    BCMParameterTypeCGSize,
    BCMParameterTypeCGPoint,
    BCMParameterTypeCGRect,

    BCMParameterTypeArray,
    BCMParameterTypeDictionary,

    BCMParameterTypeMTIColor,
    BCMParameterTypeMTIImage,
    BCMParameterTypeMTIVector,

    BCMParameteTypeCurve,

    BCMParameterTypeEnum,

    BCMParameterTypeFilter,
    BCMParameterTypeFilterDescriptor,

    BCMParameterTypeFile,
};

@interface BCMParameterModel : NSObject

@property (nonatomic, readonly) NSString *parameterName;
@property (nonatomic, readonly) BCMParameterType parameterType;

- (id)encode:(id)value withCoder:(id<BCMCoder>)coder;
- (id)decode:(id)value withCoder:(id<BCMCoder>)coder;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;
- (instancetype)initWithParameterName:(NSString *)name;

@end

NS_ASSUME_NONNULL_END
