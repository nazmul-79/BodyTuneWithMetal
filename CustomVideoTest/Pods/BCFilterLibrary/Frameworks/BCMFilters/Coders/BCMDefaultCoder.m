//
//  BCMDefaultCoder.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/20/20.
//

#import "BCMDefaultCoder.h"

@interface BCMDefaultCoder ()

@property (nonatomic, strong) NSBundle *operatingBundle;
@property (nonatomic, strong) NSString *filePath;

@end

@implementation BCMDefaultCoder

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.operatingBundle = [NSBundle mainBundle];
    }
    return self;
}

- (instancetype)initWithBundle:(NSBundle *)bundle
{
    self = [self init];
    if (self) {
        self.operatingBundle = bundle;
    }
    return self;
}

- (instancetype)initWithFilePath:(NSString *)filePath
{
    self = [self init];
    if (self) {
        self.filePath = filePath;
    }
    return self;
}

- (id)encodeFileURL:(NSURL *)fileURL
{
    return [[fileURL path] lastPathComponent];
}

- (NSURL *)decodeFileURL:(id)fileInfo
{
    NSString *fileLastComponent = fileInfo;
    NSString *fileName = [fileLastComponent stringByDeletingPathExtension];
    NSString *fileExtension = [fileLastComponent pathExtension];
    NSURL *fileURL;
    if (self.filePath) {
        NSString *fullFileName = [fileName stringByAppendingPathExtension:fileExtension];
        fileURL = [NSURL fileURLWithPath:[self.filePath stringByAppendingPathComponent:fullFileName]];
    } else {
        fileURL = [NSURL fileURLWithPath:[self.operatingBundle
                                             pathForResource:fileName
                                                      ofType:fileExtension]];
    }

    return fileURL;
}

@end
