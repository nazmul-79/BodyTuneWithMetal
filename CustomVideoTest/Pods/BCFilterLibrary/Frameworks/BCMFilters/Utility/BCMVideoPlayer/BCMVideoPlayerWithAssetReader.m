//
//  BCMVideoPlayerWithAssetReader.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/13/20.
//

#import "BCMFilters.h"

@interface BCMVideoPlayerWithAssetReader ()

@property (nonatomic, strong) AVAsset *asset;
@property (nonatomic, strong) AVAssetReader *reader;
@property (nonatomic, strong) AVAssetReaderTrackOutput *readerVideoTrackOutput;

@property (nonatomic) double videoDuration;

@property (nonatomic, strong) MTIImage *currentFrame;
@property (nonatomic, strong) MTIImage *nextFrame;
@property (nonatomic) double currentFrameTime;
@property (nonatomic) double nextFrameTime;

@end

@implementation BCMVideoPlayerWithAssetReader

@synthesize inputVideoURL = _inputVideoURL;
@synthesize inputTime = _inputTime;

- (instancetype)initWithURL:(NSURL *)videoURL
{
    self = [super init];
    if (self) {
        self.videoDuration = 1.0;
        self.inputVideoURL = videoURL;
    }
    return self;
}

- (void)setInitialValues
{
    _currentFrameTime = -1.0;
    _nextFrameTime = -1.0;
    _currentFrame = nil;
    _nextFrame = nil;
}

- (void)dealloc
{
    _asset = nil;
    _reader = nil;
    _readerVideoTrackOutput = nil;
    _currentFrame = nil;
    _nextFrame = nil;
}

- (void)setInputVideoURL:(NSURL *)inputVideoURL
{
    _inputVideoURL = inputVideoURL;
    [self processAsset];
}

- (void)processAsset
{
    [self cancelReading];
    if (!self.inputVideoURL) {
        return;
    }
    self.asset = [AVAsset assetWithURL:self.inputVideoURL];
    self.videoDuration = CMTimeGetSeconds(self.asset.duration);
    NSError *error = nil;
    self.reader = [AVAssetReader assetReaderWithAsset:self.asset error:&error];
    if (error) {
        BCMLogError(@"Video reader error %@", error);
    }
    self.readerVideoTrackOutput = [[AVAssetReaderTrackOutput alloc]
         initWithTrack:[[self.asset tracksWithMediaType:AVMediaTypeVideo] objectAtIndex:0]
        outputSettings:@{
            (id)kCVPixelBufferPixelFormatTypeKey : @(kCVPixelFormatType_32BGRA),
        }];
    self.readerVideoTrackOutput.alwaysCopiesSampleData = NO;
    [self.reader addOutput:self.readerVideoTrackOutput];

    if (![self.reader startReading]) {
        BCMLogError(@"Video can not be read: %@\nError Message: %@", self.inputVideoURL, self.reader.error);
    }
}

- (void)cancelReading
{
    if (self.reader) {
        [self.reader cancelReading];
    }
    _asset = nil;
    _reader = nil;
    _readerVideoTrackOutput = nil;
    [self setInitialValues];
}

- (void)playVideoFromBeginning
{
    [self processAsset];
}

- (void)seekReaderVideo:(double)time
{
    if (!self.readerVideoTrackOutput) {
        return;
    }
    time = fmod(time, self.videoDuration);
    //    BCMLog(@"Tring to get frame at %lf", time);
    if (time < self.currentFrameTime) {
        [self playVideoFromBeginning];
    }
    while (self.nextFrameTime <= time) {
        //        BCMLog(@"Seeking %f", self.nextFrameTime);
        _currentFrame = self.nextFrame;
        self.currentFrameTime = self.nextFrameTime;

        CMSampleBufferRef sampleBuffer = [self.readerVideoTrackOutput copyNextSampleBuffer];
        if (sampleBuffer == nil) {
            self.nextFrame = nil;
            self.nextFrameTime = self.videoDuration;
            break;
        }
        CVPixelBufferRef pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer);
        MTIImage *curImage = [[MTIImage alloc] initWithCVPixelBuffer:pixelBuffer alphaType:MTIAlphaTypeAlphaIsOne];
        self.nextFrame = curImage;
        CMSampleTimingInfo timingInfo;
        CMSampleBufferGetSampleTimingInfo(sampleBuffer, 0, &timingInfo);
        CMTime curTime = timingInfo.presentationTimeStamp;
        self.nextFrameTime = CMTimeGetSeconds(curTime);
        CFAutorelease(sampleBuffer);
    }
}

- (float)getVideoDuration
{
    return self.videoDuration;
}

- (MTIImage *)currentFrame
{
    if (!self.inputVideoURL) {
        return nil;
    }
    [self seekReaderVideo:self.inputTime * self.videoDuration];

    if (_currentFrame == nil) {
        BCMLogError(@"No frme at %lf", self.inputTime * self.videoDuration);
    }

    return _currentFrame;
}

@end
