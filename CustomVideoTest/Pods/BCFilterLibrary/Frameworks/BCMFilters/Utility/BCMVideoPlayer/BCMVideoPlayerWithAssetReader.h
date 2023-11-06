//
//  BCMVideoPlayerWithAssetReader.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/13/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMVideoPlayerWithAssetReader : NSObject <BCMVideoPlayerProtocol>

- (instancetype)initWithURL:(NSURL *)videoURL;

@end

NS_ASSUME_NONNULL_END
