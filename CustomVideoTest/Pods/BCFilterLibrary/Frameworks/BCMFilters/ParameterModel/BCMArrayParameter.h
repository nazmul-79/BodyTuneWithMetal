//
//  BCMArrayParameter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/5/20.
//

#import "BCMParameters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMArrayParameter : BCMParameterModel

@property (nonatomic, readonly) BCMParameterModel *itemType;
@property (nonatomic) NSUInteger minimumNumberOfItem;
@property (nonatomic) NSUInteger maximumNumberOfItem;

- (instancetype)initWithParameterName:(NSString *)name NS_UNAVAILABLE;
- (instancetype)initWithParameterName:(NSString *)name itemType:(BCMParameterModel *)itemType;

@end

NS_ASSUME_NONNULL_END
