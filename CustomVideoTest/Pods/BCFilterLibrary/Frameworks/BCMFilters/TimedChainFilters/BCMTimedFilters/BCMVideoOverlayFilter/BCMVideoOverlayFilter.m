//
//  BCMVideoOverlay.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 4/8/20.
//

#import "BCMFilters.h"

@interface BCMVideoOverlayFilter ()

@property (nonatomic, strong) BCMOverlayFilter *overlayFilter;
@property (nonatomic, strong) BCMVideoPlayer *player;

@end

@implementation BCMVideoOverlayFilter

- (NSString *)filterName
{
    return @"Video Overlay Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];
    [parameters addObjectsFromArray:@[
        [[BCMFileURLParameter alloc] initWithParameterName:@"inputOverlayURL"
                                                  fileType:BCMFileTypeVideo],
        [[BCMEnumParameter alloc] initWithParameterName:@"inputOverlayBlendMode"
                                        withStringEnums:MTIBlendModes.allModes],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputThreshold"],
        [[BCMNumberParameter alloc] initWithParameterName:@"inputOpacity"],
    ]];
    return parameters;
}

- (instancetype)initWithOverlayUrl:(NSURL *)overlayUrl
                  overlayBlendMode:(MTIBlendMode)overlayBlendMode
                         threshold:(float)threshold
                           opacity:(float)opacity
{
    self = [super init];
    if (self) {
        self.inputOverlayURL = overlayUrl;
        self.inputOverlayBlendMode = overlayBlendMode;
        self.inputThreshold = threshold;
        self.inputOpacity = opacity;
    }
    return self;
}

- (void)setDefaults
{
    [super setDefaults];
    _inputOverlayURL = nil;
    self.inputOverlayBlendMode = MTIBlendModeNormal;
    self.inputThreshold = 0.2;
    self.inputOpacity = 1.0;

    // init overlay filter
    _overlayFilter = [[BCMOverlayFilter alloc] init];
    _overlayFilter.inputThreshold = self.inputThreshold;
    _overlayFilter.inputOverlayBlendMode = self.inputOverlayBlendMode;
    _overlayFilter.inputOpacity = self.inputOpacity;
    _player = [[BCMVideoPlayer alloc] initWithURL:self.inputOverlayURL];
}

- (void)setInputOverlayURL:(NSURL *)inputOverlayURL
{
    _inputOverlayURL = inputOverlayURL;
    self.player.inputVideoURL = inputOverlayURL;
}

- (float)getVideoDuration
{
    return [self.player getVideoDuration];
}

//------------------------------------------------------------------------------
#pragma mark - outputImage implementation
//------------------------------------------------------------------------------

- (MTIImage *)outputImage
{
    if (!self.inputImage || !self.inputOverlayURL) {
        return self.inputImage;
    }
    self.player.inputTime = self.inputTime;
    _overlayFilter.inputImage = self.inputImage;
    _overlayFilter.inputOverlayImage = self.player.currentFrame;
    _overlayFilter.inputOverlayBlendMode = self.inputOverlayBlendMode;
    _overlayFilter.inputOpacity = self.inputOpacity;
    _overlayFilter.inputThreshold = self.inputThreshold;
    return _overlayFilter.outputImage;
}

@end
