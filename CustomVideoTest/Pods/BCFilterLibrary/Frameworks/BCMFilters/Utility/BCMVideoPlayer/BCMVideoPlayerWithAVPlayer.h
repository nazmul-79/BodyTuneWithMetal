//
//  BCMVideoPlayerWithAVPlayer.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/11/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMVideoPlayerWithAVPlayer : NSObject <BCMVideoPlayerProtocol>

- (instancetype)initWithURL:(NSURL *)videoURL;

@end

NS_ASSUME_NONNULL_END
