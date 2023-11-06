//
//  BCMEnumParameter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/20/20.
//

#import "BCMEnumParameter.h"

@interface BCMEnumParameter ()

@property (nonatomic, strong) NSDictionary<NSString *, id> *enumList;
@property (nonatomic) BCMEnumParameterType enumType;

@end


@implementation BCMEnumParameter

- (BCMParameterType)parameterType
{
    return BCMParameterTypeEnum;
}

- (instancetype)initWithParameterName:(NSString *)name
                      withStringEnums:(NSArray<NSString *> *)enumArray
{
    self = [super initWithParameterName:name];
    if (self) {
        NSMutableDictionary *enumDictonary = [[NSMutableDictionary alloc] init];
        for (int i = 0; i < enumArray.count; i++) {
            [enumDictonary setValue:enumArray[i] forKey:enumArray[i]];
        }
        self.enumList = enumDictonary;
        self.enumType = BCMEnumParameterTypeString;
    }
    return self;
}

- (instancetype)initWithParameterName:(NSString *)name
                   withNumberEnumDict:(NSDictionary<NSString *, id> *)enumDictionary
{
    self = [super initWithParameterName:name];
    if (self) {
        self.enumList = [enumDictionary copy];
        self.enumType = BCMEnumParameterTypeNumber;
    }
    return self;
}

- (id)decode:(id)value withCoder:(id<BCMCoder>)coder
{
    NSAssert(value != nil, @"Enum can't be nil");
    return self.enumList[value];
}

- (id)encode:(id)value withCoder:(id<BCMCoder>)coder
{
    NSAssert(value != nil, @"Enum can't be nil");
    NSArray<NSString *> *enumNames = [self.enumList allKeys];
    for (int i = 0; i < enumNames.count; i++) {
        if (self.enumType == BCMEnumParameterTypeString) {
            NSString *enumString = value;
            if ([enumString isEqualToString:self.enumList[enumNames[i]]]) {
                return enumNames[i];
            }
        }

        if (self.enumType == BCMEnumParameterTypeNumber) {
            NSNumber *enumNumber = value;
            NSNumber *enumValue = self.enumList[enumNames[i]];
            if ([enumNumber compare:enumValue] == NSOrderedSame) {
                return enumNames[i];
            }
        }
    }
    NSAssert(false, @"enum \"%@\" not found in enum list => %@", value, self.enumList);
    return nil;
}

- (NSDictionary<NSString *, id> *)allEnumList
{
    return self.enumList;
}

@end
