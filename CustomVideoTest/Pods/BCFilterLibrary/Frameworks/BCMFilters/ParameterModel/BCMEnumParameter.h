//
//  BCMEnumParameter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/20/20.
//

#import "BCMParameters.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, BCMEnumParameterType) {
    BCMEnumParameterTypeString,
    BCMEnumParameterTypeNumber
};

@interface BCMEnumParameter : BCMParameterModel

@property (readonly) BCMEnumParameterType enumType;

- (instancetype)initWithParameterName:(NSString *)name NS_UNAVAILABLE;
- (instancetype)initWithParameterName:(NSString *)name withStringEnums:(NSArray<NSString *> *)enumArray;
- (instancetype)initWithParameterName:(NSString *)name withNumberEnumDict:(NSDictionary<NSString *, id> *)enumDictionary;
- (NSDictionary<NSString *, id> *)allEnumList;

@end

NS_ASSUME_NONNULL_END
