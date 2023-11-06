//
//  BCMBaseFilter.m
//  AwesomeFilters
//
//  Created by Rafik Farhad on 21/6/20.
//  Copyright © 2020 BrainCraftApps. All rights reserved.
//

#import "BCMFilters.h"

@implementation BCMBaseFilter

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setDefaults];
    }
    return self;
}

+ (instancetype)filterWithName:(NSString *)filterName
{
    return [[NSClassFromString(filterName) alloc] init];
}

- (void)setInputParametersWithValues:(NSDictionary<NSString *, id> *)inputParameters
{
    NSArray<BCMParameterModel *> *parameters = self.inputParameters;

    for (int i = 0; i < parameters.count; i++) {
        id value = inputParameters[parameters[i].parameterName];
        if (value) {
            [self setValue:value forKey:parameters[i].parameterName];
        }
    }
}

- (NSString *)filterName
{
    return @"Base Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[];
}

- (BCMParameterModel *)getParameterModelForParameterName:(NSString *)name
{
    NSArray<BCMParameterModel *> *inputParameters = self.inputParameters;
    for (int i = 0; i < inputParameters.count; i++) {
        if ([inputParameters[i].parameterName isEqualToString:name]) {
            return inputParameters[i];
        }
    }
    return nil;
}

- (void)setDefaults
{
}

- (NSDictionary *)encodeWithCoder:(id<BCMCoder>)coder
{
    NSMutableDictionary<NSString *, id> *dict = [[NSMutableDictionary alloc] init];
    NSArray<BCMParameterModel *> *parameters = self.inputParameters;

    for (int i = 0; i < parameters.count; i++) {
        id value = [self valueForKey:parameters[i].parameterName];
        id encodedValue = [parameters[i] encode:value withCoder:coder];
        dict[parameters[i].parameterName] = encodedValue;
    }
    return @{
        BCM_FILTER_NAME : NSStringFromClass(self.class),
        BCM_FILTER_PARAMETRES : dict
    };
}

+ (instancetype)filterWithEncodedValue:(NSDictionary<NSString *, id> *)encodedValues withCoder:(nullable id<BCMCoder>)coder
{
    NSString *filterName = encodedValues[BCM_FILTER_NAME];
    NSDictionary<NSString *, id> *inputs = encodedValues[BCM_FILTER_PARAMETRES];

    BCMBaseFilter *filter = [self filterWithName:filterName];
    if (!filter) {
        BCMLogError(@"Filter class not found for name: [%@]", filterName);
        [NSException raise:@"Invalid Filter Name" format:@"Filter class not found for name: [%@]", filterName];
    }
    NSArray<BCMParameterModel *> *inputParameters = filter.inputParameters;

    for (int i = 0; i < inputParameters.count; i++) {
        id encoded = inputs[inputParameters[i].parameterName];
        if (encoded) {
            id decoded = [inputParameters[i] decode:encoded withCoder:coder];
            [filter setValue:decoded forKey:inputParameters[i].parameterName];
        } else if (![inputParameters[i].parameterName isEqual:@"inputTime"]) {
            BCMLogWarning(@"In class [%@], value not found for key: %@",
                          filterName, inputParameters[i].parameterName);
        }
    }
    return filter;
}

+ (NSString *)vertexFunctionForShader
{
    return nil;
}

+ (NSString *)fragmentFunctionForShader
{
    return nil;
}

#pragma mark Metal File Linking

+ (MTIRenderPipelineKernel *)kernel
{
    MTIRenderPipelineKernel *kernel;
    NSString *vertexFunctionName = [self vertexFunctionForShader];
    NSString *fragmentFunctionName = [self fragmentFunctionForShader];
    NSBundle *bundle = [NSBundle bundleForClass:[self class]];
    MTIFunctionDescriptor *vertexFunctionDescriptor;
    MTIFunctionDescriptor *fragmentFunctionDescriptor;
    if (vertexFunctionName) {
        vertexFunctionDescriptor = [[MTIFunctionDescriptor alloc]
            initWithName:vertexFunctionName
              libraryURL:[bundle URLForResource:@"default"
                                  withExtension:@"metallib"]];
    } else {
        vertexFunctionDescriptor = [[MTIFunctionDescriptor alloc]
            initWithName:MTIFilterPassthroughVertexFunctionName];
    }
    if (fragmentFunctionName) {
        fragmentFunctionDescriptor = [[MTIFunctionDescriptor alloc]
            initWithName:fragmentFunctionName
              libraryURL:[bundle URLForResource:@"default"
                                  withExtension:@"metallib"]];
    } else {
        fragmentFunctionDescriptor = [[MTIFunctionDescriptor alloc]
            initWithName:MTIFilterPassthroughFragmentFunctionName];
    }
    kernel = [[MTIRenderPipelineKernel alloc]
        initWithVertexFunctionDescriptor:vertexFunctionDescriptor
              fragmentFunctionDescriptor:fragmentFunctionDescriptor];
    return kernel;
}

@end
