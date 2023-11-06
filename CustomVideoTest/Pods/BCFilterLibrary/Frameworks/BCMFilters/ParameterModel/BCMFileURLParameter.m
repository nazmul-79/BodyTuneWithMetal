//
//  BCMURLParameter.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/20/20.
//

#import "BCMFileURLParameter.h"

@interface BCMFileURLParameter ()

@property (nonatomic) BCMFileType fileType;

@end

@implementation BCMFileURLParameter

- (BCMParameterType)parameterType
{
    return BCMParameterTypeFile;
}

- (instancetype)initWithParameterName:(NSString *)name fileType:(BCMFileType)fileType
{
    self = [super initWithParameterName:name];
    if (self) {
        self.fileType = fileType;
    }
    return self;
}

- (id)decode:(id)value withCoder:(id<BCMCoder>)coder
{
    return [coder decodeFileURL:value];
}

- (id)encode:(id)value withCoder:(id<BCMCoder>)coder
{
    return [coder encodeFileURL:value];
}

@end
