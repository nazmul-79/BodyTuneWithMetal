//
//  BCMVideoPlayerProtocol.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/11/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@protocol BCMVideoPlayerProtocol <NSObject>

@property (nonatomic) float inputTime;
@property (nonatomic, strong) NSURL *inputVideoURL;
@property (nonatomic, readonly) MTIImage *currentFrame;

- (float)getVideoDuration;

@end

NS_ASSUME_NONNULL_END
