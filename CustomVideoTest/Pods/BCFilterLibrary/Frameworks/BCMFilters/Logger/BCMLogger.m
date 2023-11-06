//
//  BCMLogger.m
//  BCFilterLibrary
//
//  Created by RafikFarhad on 28/6/20.
//

#import "BCMLog.h"

static void prettyPrint(const char *formattedString)
{
    fprintf(stdout, "BCMLog:: %s\n", formattedString);
}

static void (^LogHandler)(NSString * (^)(void), BCMLogLevel, const char *, const char *, NSUInteger) = ^(NSString * (^message)(void), BCMLogLevel level, const char *file, const char *function, NSUInteger line) {
    switch (level) {
        case Error:
        case Verbose:
            prettyPrint([[NSString stringWithFormat:@"\n\t[%@]\n\t[Message]  : %@\n\t[File]     : %@\n\t[Function] : %s\n\t[Line]     : %lu", [BCMLogger getLevelName:level], message(), [BCMLogger getFileName:file], function, line] UTF8String]);
            break;
        default:
            prettyPrint([[NSString stringWithFormat:@"[%@] - %@", [BCMLogger getLevelName:level], message()] UTF8String]);
    }
};

@implementation BCMLogger

+ (void)setLogHandler:(void (^)(NSString *_Nonnull (^_Nonnull)(void), BCMLogLevel, const char *_Nonnull, const char *_Nonnull, NSUInteger))logHandler
{
    LogHandler = logHandler;
}

+ (void)logMessage:(NSString * (^)(void))message level:(BCMLogLevel)level file:(const char *)file function:(const char *)function line:(NSUInteger)line
{
    if (LogHandler) {
        LogHandler(message, level, file, function, line);
    }
}

+ (NSString *)getLevelName:(BCMLogLevel)level
{
    NSString *levelName;
    switch (level) {
        case Error:
            levelName = @"ERROR ❌";
            break;
        case Warning:
            levelName = @"WARNING 🚧";
            break;
        case Info:
            levelName = @"INFO 🚩";
            break;
        case Debug:
            levelName = @"DEBUG 🏁";
            break;
        case Verbose:
            levelName = @"VERBOSE ❗";
            break;
        default:
            levelName = @"None";
    }
    return [levelName stringByPaddingToLength:10 withString:@" " startingAtIndex:0];
}

+ (NSString *)getFileName:(const char *)filePath
{
    return [[NSString stringWithFormat:@"%s", filePath] lastPathComponent];
}

@end
