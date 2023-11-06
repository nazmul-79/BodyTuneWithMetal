//
//  BCMDictionaryParameter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/6/20.
//

#define BCM_DICTONARY_KEYS_KEY @"key"
#define BCM_DICTONARY_VALUES_KEY @"value"

#import "BCMDictionaryParameter.h"

@implementation BCMDictionaryParameter

- (BCMParameterType)parameterType
{
    return BCMParameterTypeDictionary;
}

- (instancetype)initWithParameterName:(NSString *)name andKeyType:(BCMParameterModel *)keyType andValueType:(BCMParameterModel *)valueType
{
    self = [super initWithParameterName:name];
    if (self) {
        self.keyType = keyType;
        self.valueType = valueType;
    }
    return self;
}

//- (id)decode:(id)value withCoder:(id<BCMCoder>)coder
//{
//    NSMutableDictionary *dict = [[NSMutableDictionary alloc] init];
//    NSArray<NSDictionary *> *keyValuePairArray = value;
//    for (int i = 0; i < keyValuePairArray.count; i++) {
//        NSDictionary *keyValuePair = keyValuePairArray[i];
//        id key = [self.keyType decode:keyValuePair[BCM_DICTONARY_KEYS_KEY] withCoder:coder];
//        id value = [self.valueType decode:keyValuePair[BCM_DICTONARY_VALUES_KEY] withCoder:coder];
//        [dict setValue:value forKey:key];
//    }
//    return dict;
//}
//
//- (id)encode:(id)value withCoder:(id<BCMCoder>)coder
//{
//    NSMutableArray<NSDictionary *> *encoded = [[NSMutableArray alloc] init];
//    NSDictionary *dict = value;
//    NSArray *keys = [dict allKeys];
//    for (int i = 0; i < keys.count; i++) {
//        id encodedKey = [self.keyType encode:keys[i] withCoder:coder];
//        id encodedValue = [self.valueType encode:dict[keys[i]] withCoder:coder];
//        [encoded addObject:@{
//            BCM_DICTONARY_KEYS_KEY : encodedKey,
//            BCM_DICTONARY_VALUES_KEY : encodedValue
//        }];
//    }
//    return encoded;
//}


- (id)decode:(id)value withCoder:(id<BCMCoder>)coder
{
    NSMutableDictionary *dict = [[NSMutableDictionary alloc] init];
    NSArray<NSDictionary *> *keyValuePairArray = value;
    for (int i = 0; i < keyValuePairArray.count; i++) {
        NSDictionary *keyValuePair = keyValuePairArray[i];
        id key = [self.keyType decode:keyValuePair[BCM_DICTONARY_KEYS_KEY] withCoder:coder];
        id value = [self.valueType decode:keyValuePair[BCM_DICTONARY_VALUES_KEY] withCoder:coder];
        [dict setValue:value forKey:key];
    }
    return dict;
}

- (id)encode:(id)value withCoder:(id<BCMCoder>)coder
{
    NSMutableArray<NSDictionary *> *encoded = [[NSMutableArray alloc] init];
    NSDictionary *dict = value;
    NSArray *keys = [dict allKeys];
    for (int i = 0; i < keys.count; i++) {
        id encodedKey = [self.keyType encode:keys[i] withCoder:coder];
        id encodedValue = [self.valueType encode:dict[keys[i]] withCoder:coder];
        [encoded addObject:@{
            BCM_DICTONARY_KEYS_KEY : encodedKey,
            BCM_DICTONARY_VALUES_KEY : encodedValue
        }];
    }
    return encoded;
}

@end
