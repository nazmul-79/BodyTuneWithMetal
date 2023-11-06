//
//  BCMDictionaryParameter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/6/20.
//

#import "BCMParameters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMDictionaryParameter : BCMParameterModel

@property (nonatomic, strong) BCMParameterModel *keyType;
@property (nonatomic, strong) BCMParameterModel *valueType;

- (instancetype)initWithParameterName:(NSString *)name andKeyType:(BCMParameterModel *)keyType andValueType:(BCMParameterModel *)valueType;

@end

NS_ASSUME_NONNULL_END
