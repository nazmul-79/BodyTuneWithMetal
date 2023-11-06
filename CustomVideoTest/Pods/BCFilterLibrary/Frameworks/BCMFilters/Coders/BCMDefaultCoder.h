//
//  BCMDefaultCoder.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/20/20.
//

#import "BCMCoder.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMDefaultCoder : NSObject <BCMCoder>

- (instancetype)initWithBundle:(NSBundle *)bundle;
- (instancetype)initWithFilePath:(NSString *)filePath;

@end

NS_ASSUME_NONNULL_END
