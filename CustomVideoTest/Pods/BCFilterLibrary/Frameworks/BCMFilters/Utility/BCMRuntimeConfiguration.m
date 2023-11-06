//
//  BCMUtility.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 5/8/20.
//

#import "BCMFilters.h"

@implementation BCMRuntimeConfiguration

+ (instancetype)sharedInstance
{
    static BCMRuntimeConfiguration *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[self alloc] init];
        sharedInstance.seekingEnable = false;
    });
    return sharedInstance;
}

- (bool)isSeekingEnable
{
    return self.seekingEnable;
}

@end
