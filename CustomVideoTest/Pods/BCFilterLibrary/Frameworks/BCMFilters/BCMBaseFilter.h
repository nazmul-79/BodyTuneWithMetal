//
//  BCMBaseFilter.h
//  AwesomeFilters
//
//  Created by Rafik Farhad on 21/6/20.
//  Copyright © 2020 BrainCraftApps. All rights reserved.
//

#import <MetalPetal/MetalPetal.h>

#import "BCMParameters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMBaseFilter : MTIUnaryImageRenderingFilter

@property (nonatomic, readonly) NSString *filterName;
@property (nonatomic, readonly) NSArray<BCMParameterModel *> *inputParameters;

- (void)setDefaults;

+ (instancetype)filterWithName:(NSString *)filterName;

- (void)setInputParametersWithValues:(NSDictionary<NSString *, id> *)inputParameters;
- (BCMParameterModel *)getParameterModelForParameterName:(NSString *)name;

- (NSDictionary *)encodeWithCoder:(nullable id<BCMCoder>)coder;

+ (instancetype)filterWithEncodedValue:(NSDictionary<NSString *, id> *)encodedValues withCoder:(nullable id<BCMCoder>)coder;

+ (NSString *)vertexFunctionForShader;

+ (NSString *)fragmentFunctionForShader;

@end

NS_ASSUME_NONNULL_END
