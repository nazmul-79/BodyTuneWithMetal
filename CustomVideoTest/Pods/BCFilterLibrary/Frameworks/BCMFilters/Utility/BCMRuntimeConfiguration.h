//
//  BCMUtility.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 5/8/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMRuntimeConfiguration : NSObject

@property (nonatomic) bool seekingEnable;

+ (instancetype)sharedInstance;

- (bool)isSeekingEnable;

@end

NS_ASSUME_NONNULL_END
