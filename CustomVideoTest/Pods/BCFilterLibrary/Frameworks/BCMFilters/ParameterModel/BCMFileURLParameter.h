//
//  BCMFileURLParameter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/20/20.
//

#import "BCMParameters.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_OPTIONS(NSInteger, BCMFileType) {
    BCMFileTypeImage = 1 << 0,
    BCMFileTypeVideo = 1 << 1,
    BCMFileTypeAudio = 1 << 2
};

@interface BCMFileURLParameter : BCMParameterModel

@property (readonly) BCMFileType fileType;

- (instancetype)initWithParameterName:(NSString *)name NS_UNAVAILABLE;
- (instancetype)initWithParameterName:(NSString *)name fileType:(BCMFileType)fileType;

@end

NS_ASSUME_NONNULL_END
