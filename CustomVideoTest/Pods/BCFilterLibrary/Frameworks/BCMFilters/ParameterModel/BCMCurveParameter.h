//
//  BCMCurveParameter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 21/1/21.
//

#import "BCMParameters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMCurveParameter : BCMParameterModel

@property (nonatomic, readonly) BCMParameterModel *itemType;
@property (nonatomic) NSUInteger minimumNumberOfItem;
@property (nonatomic) NSUInteger maximumNumberOfItem;

- (instancetype)initWithParameterName:(NSString *)name NS_UNAVAILABLE;
- (instancetype)initWithParameterName:(NSString *)name itemType:(BCMParameterModel *)itemType;

@end

NS_ASSUME_NONNULL_END
