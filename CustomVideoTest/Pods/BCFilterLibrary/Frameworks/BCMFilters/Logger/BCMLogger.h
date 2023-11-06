//
//  BCMLogger.h
//
//  Created by Rafik Farhad on 28/6/20.
//  Copyright © 2020 BrainCraftApps. All rights reserved.
//

#import <Foundation/Foundation.h>

typedef NS_ENUM(NSUInteger, BCMLogLevel) {
    Error = 0,
    Warning = 1,
    Info = 2,
    Debug = 3,
    Verbose = 4,
};

@interface BCMLogger : NSObject

+ (void)setLogHandler:(void (^)(NSString * (^message)(void), BCMLogLevel, const char *file, const char *function, NSUInteger line))logHandler;

+ (void)logMessage:(NSString * (^)(void))message level:(BCMLogLevel)level file:(const char *)file function:(const char *)function line:(NSUInteger)line;

+ (NSString *)getLevelName:(BCMLogLevel)level;

+ (NSString *)getFileName:(const char *)filePath;

@end
