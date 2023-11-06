//
//  BCMVideoPlayer.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/13/20.
//

#import "BCMFilters.h"
#import "BCMVideoPlayerProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMVideoPlayer : NSObject <BCMVideoPlayerProtocol>

- (instancetype)initWithURL:(NSURL *)videoURL;

@end

NS_ASSUME_NONNULL_END
