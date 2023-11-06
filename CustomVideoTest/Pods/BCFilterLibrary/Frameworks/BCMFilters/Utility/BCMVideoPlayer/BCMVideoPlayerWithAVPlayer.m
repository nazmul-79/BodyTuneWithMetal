//
//  BCMVideoPlayerWithAVPlayer.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/11/20.
//

#import "BCMFilters.h"


@interface BCMVideoPlayerWithAVPlayer ()

@property (nonatomic, strong) MTIImage *currentFrame;
@property (nonatomic, strong) AVAsset *asset;
@property (nonatomic, strong) AVPlayer *player;
@property (nonatomic, strong) AVPlayerItem *playerItem;
@property (nonatomic, strong) AVPlayerItemVideoOutput *output;

@property (nonatomic) double videoDuration;

@property (nonatomic) double currentTime;
@property (nonatomic) double prevInputTime;
@property (atomic) bool isPlayerReady;
@property (atomic) int noPixCount;

@property (nonatomic) dispatch_queue_t dispatchQueue;

@end

@implementation BCMVideoPlayerWithAVPlayer

@synthesize inputTime = _inputTime;
@synthesize inputVideoURL = _inputVideoURL;

- (instancetype)initWithURL:(NSURL *)videoURL
{
    self = [super init];
    if (self) {
        self.videoDuration = 1.0;
        [self setInitialValues];
        _dispatchQueue = dispatch_queue_create("VideoPlayerQueue", DISPATCH_QUEUE_SERIAL_WITH_AUTORELEASE_POOL);
        self.inputVideoURL = videoURL;
        self.inputTime = 0.0;
    }
    return self;
}

- (void)setInitialValues
{
    _noPixCount = 0;
    _isPlayerReady = false;
    _currentTime = -1.0;
    _prevInputTime = 0.0;
}

- (void)dealloc
{
    [self removeVideoKVO];
    if (_player && _player.rate != 0.0) {
        [_player pause];
    }
    _player = nil;
    _playerItem = nil;
    _output = nil;
    _dispatchQueue = nil;
}

- (void)setInputVideoURL:(NSURL *)inputVideoURL
{
    _inputVideoURL = inputVideoURL;
    [self processPlayerItem];
}

#pragma mark - Player init and deinit

- (void)processPlayerItem
{
    [self cancelReading];
    if (!self.inputVideoURL) {
        return;
    }
    self.asset = [AVAsset assetWithURL:self.inputVideoURL];
    self.videoDuration = (self.asset.duration.value * 1.0) / self.asset.duration.timescale;
    self.playerItem = [AVPlayerItem playerItemWithAsset:self.asset];
    if (!self.player) {
        self.player = [AVPlayer playerWithPlayerItem:self.playerItem];
        self.player.muted = YES;
    } else {
        [self.player replaceCurrentItemWithPlayerItem:self.playerItem];
    }
    self.output = [[AVPlayerItemVideoOutput alloc] initWithPixelBufferAttributes:@{
        (id)kCVPixelBufferPixelFormatTypeKey : @(kCVPixelFormatType_32BGRA)
    }];
    [self.playerItem addOutput:self.output];
    [self addVideoKVO];
}

- (void)cancelReading
{
    if (self.player && [self.player rate] != 0.0) {
        [self.player pause];
    }
    [self removeVideoKVO];
    _playerItem = nil;
    _output = nil;
    [self setInitialValues];
}

#pragma mark - Video-Overlay KVO

- (void)addVideoKVO
{
    if (!self.playerItem) {
        return;
    }
    [self.playerItem addObserver:self forKeyPath:@"status" options:NSKeyValueObservingOptionNew context:nil];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(videoEnded) name:AVPlayerItemDidPlayToEndTimeNotification object:self.playerItem];
}

- (void)removeVideoKVO
{
    if (!self.playerItem) {
        return;
    }
    [_playerItem removeObserver:self forKeyPath:@"status"];
    [NSNotificationCenter.defaultCenter removeObserver:self];
}

- (void)observeValueForKeyPath:(NSString *)keyPath
                      ofObject:(id)object
                        change:(NSDictionary<NSKeyValueChangeKey, id> *)change
                       context:(void *)context
{
    if ([keyPath isEqualToString:@"status"]) {
        AVPlayerItemStatus status = self.playerItem.status;
        switch (status) {
            case AVPlayerItemStatusReadyToPlay:
                self.noPixCount = 0;
                self.isPlayerReady = true;
                break;
            default:
                BCMLog(@"Video failed to play!");
                break;
        }
    }
}

- (void)videoEnded
{
    [self playVideoFromTime:kCMTimeZero];
}

#pragma mark - Player controls

- (void)playVideoFromTime:(CMTime)curTime
{
    dispatch_async(self.dispatchQueue, ^{
        [self.player seekToTime:curTime toleranceBefore:kCMTimeZero toleranceAfter:kCMTimeZero];
        [self.player play];
    });
}

- (void)pauseVideo
{
    dispatch_async(self.dispatchQueue, ^{
        if ([self.player rate] != 0.0) {
            [self.player pause];
        }
        BCMLog(@"puase video");
    });
}

- (void)resumeVideo
{
    dispatch_async(self.dispatchQueue, ^{
        if ([self.player rate] == 0.0) {
            [self.player play];
        }
        BCMLog(@"resume video");
    });
}

- (void)seekVideo:(CMTime)time
{
    dispatch_async(self.dispatchQueue, ^{
        [self.player seekToTime:time toleranceBefore:kCMTimeZero toleranceAfter:kCMTimeZero];
    });
}

#pragma mark - Player status checking

- (void)checkStates
{
    double timeDiff = fabs(self.prevInputTime - self.inputTime) * self.videoDuration;
    if (timeDiff <= DBL_EPSILON) {
        if ([self.player rate] != 0.0) {
            [self pauseVideo];
        }
        return;
    }
    float secDiff = 0.4; // frame missing duration 0.4s
    if (timeDiff > secDiff) {
        _currentFrame = nil;
        double currentTime = self.inputTime * self.videoDuration;
        CMTime currrentTimeCM = CMTimeMake(currentTime * USEC_PER_SEC, USEC_PER_SEC);
        [self seekVideo:currrentTimeCM];
    } else {
        if ([self.player rate] == 0.0) {
            [self resumeVideo];
        }
    }
}

#pragma mark - Working with frame

- (void)extractFrameForPlayer
{
    CMTime curTime = [self.player currentTime];
    if ([self.output hasNewPixelBufferForItemTime:curTime]) {
        self.noPixCount = 0;
        CVPixelBufferRef pixelBuffer = [self.output copyPixelBufferForItemTime:curTime itemTimeForDisplay:nil];
        if (pixelBuffer == nil) {
            return;
        }
        MTIImage *curImage = [[MTIImage alloc] initWithCVPixelBuffer:pixelBuffer alphaType:MTIAlphaTypeAlphaIsOne];
        _currentFrame = curImage;
        CFAutorelease(pixelBuffer);
    } else {
        if ([_player rate] != 0.0) {
            self.noPixCount++;
            if (self.noPixCount > 11) {
                dispatch_async(self.dispatchQueue, ^{
                    [self.playerItem addOutput:self.output];
                    BCMLogWarning(@"Last %d pixelBuffer not found!", self.noPixCount);
                });
            }
        }
    }
}

- (float)getVideoDuration
{
    return self.videoDuration;
}

- (MTIImage *)currentFrame
{
    if (!self.inputVideoURL || !self.isPlayerReady) {
        return nil;
    }
    [self checkStates];
    [self extractFrameForPlayer];
    self.prevInputTime = self.inputTime;

    if (_currentFrame == nil) {
        BCMLogError(@"No frame at %lf", self.inputTime * self.videoDuration);
    }
    return _currentFrame;
}

@end
