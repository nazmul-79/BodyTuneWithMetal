//
//  BCMVideoPlayer.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/13/20.
//

#import "BCMFilters.h"

@interface BCMVideoPlayer ()

@property (nonatomic) bool willUsePlayer;
@property (nonatomic, strong) id<BCMVideoPlayerProtocol> player;

@end

@implementation BCMVideoPlayer

@synthesize inputTime = _inputTime;
@synthesize inputVideoURL = _inputVideoURL;

- (instancetype)initWithURL:(NSURL *)videoURL
{
    self = [super init];
    if (self) {
        self.inputVideoURL = videoURL;
        self.willUsePlayer = [BCMRuntimeConfiguration.sharedInstance isSeekingEnable];
        [self initializePlayer];
    }
    return self;
}

- (void)setInputVideoURL:(NSURL *)inputVideoURL
{
    _inputVideoURL = inputVideoURL;
    self.player.inputVideoURL = inputVideoURL;
}

- (void)initializePlayer
{
    if (self.willUsePlayer) {
        self.player = [[BCMVideoPlayerWithAVPlayer alloc] initWithURL:self.inputVideoURL];
        BCMLogInfo(@"Using BCMVideoPlayerWithAVPlayer");
    } else {
        self.player = [[BCMVideoPlayerWithAssetReader alloc] initWithURL:self.inputVideoURL];
        BCMLogInfo(@"Using BCMVideoPlayerWithAssetReader");
    }
    self.player.inputTime = self.inputTime;
}

- (float)getVideoDuration
{
    return [self.player getVideoDuration];
}

- (MTIImage *)currentFrame
{
    bool isSeekingEnable = [[BCMRuntimeConfiguration sharedInstance] isSeekingEnable];
    if (self.willUsePlayer != isSeekingEnable) {
        self.willUsePlayer = isSeekingEnable;
        [self initializePlayer];
    }
    self.player.inputTime = self.inputTime;
    return self.player.currentFrame;
}

@end
