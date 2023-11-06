//
//  BCMArrayParameter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/5/20.
//

#import "BCMArrayParameter.h"

@interface BCMArrayParameter ()

@property (nonatomic, strong) BCMParameterModel *itemType;

@end

@implementation BCMArrayParameter

- (BCMParameterType)parameterType
{
    return BCMParameterTypeArray;
}

- (instancetype)initWithParameterName:(NSString *)name itemType:(BCMParameterModel *)itemType
{
    self = [super initWithParameterName:name];
    if (self) {
        self.itemType = itemType;
    }
    return self;
}

- (id)decode:(id)value withCoder:(id<BCMCoder>)coder
{
    NSArray *encodedArray = value;
    NSMutableArray *decodedArray = [[NSMutableArray alloc] init];
    for (int i = 0; i < encodedArray.count; i++) {
        id item = encodedArray[i];
        id decoded = [self.itemType decode:item withCoder:coder];
        [decodedArray addObject:decoded];
    }
    return decodedArray;
}

- (id)encode:(id)value withCoder:(id<BCMCoder>)coder
{
    NSArray *values = value;
    NSMutableArray *encodedArray = [[NSMutableArray alloc] init];
    for (int i = 0; i < values.count; i++) {
        id item = values[i];
        id encoded = [self.itemType encode:item withCoder:coder];
        [encodedArray addObject:encoded];
    }
    return encodedArray;
}

@end
