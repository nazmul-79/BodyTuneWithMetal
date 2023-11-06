//
//  BCMFilters.h
//  AwesomeFilters
//
//  Created by Rafik Farhad on 21/6/20.
//  Copyright © 2020 BrainCraftApps. All rights reserved.
//

#ifndef BCMFilters_h

#define BCMFilters_h

#import <MetalPetal/MetalPetal.h>
#define BCM_FILTER_NAME @"FilterName"
#define BCM_FILTER_PARAMETRES @"FilterParameters"
#define BCM_NAME @"PropertyName"
#define BCM_TYPE @"PropertyType"
#define BCM_DEFAULT @"PropertyDefault"

#define deg2rad(d) (d * (M_PI / 180.0))
#define rad2deg(r) (r * (180 / M_PI))

#import "BCMLog.h"
#import "BCMParameters.h"

// Base Filters
#import "BCMBaseChainFilter.h"
#import "BCMBaseFilter.h"
#import "BCMTimeFilter.h"


// SingleFilter

#import "BCMAdvanceBlendFilter.h"
#import "BCMBilateralGaussBlurFilter.h"
#import "BCMBinaryThresholdFilter.h"
#import "BCMBlendInvertFilter.h"
#import "BCMBorderLayerFilter.h"
#import "BCMBoxBlurFilter.h"
#import "BCMBrightnessFilter.h"
#import "BCMCICrystallizeFilter.h"
#import "BCMCIHexagonalPixelate.h"
#import "BCMCIMotionBlurFilter.h"
#import "BCMCIPhotoEffectProcessFilter.h"
#import "BCMCIPointillizeFilter.h"
#import "BCMCIZoomBlurFilter.h"
#import "BCMChromaticAbberationFilter.h"
#import "BCMColorBalanceFilter.h"
#import "BCMColorMatrixFilter.h"
#import "BCMColorMonoChromeFilter.h"
#import "BCMContrastFilter.h"
#import "BCMCrtColorStripeFilter.h"
#import "BCMCrtWrapFilter.h"
#import "BCMDisplacementWithMaskFilter.h"
#import "BCMDuoToneColorFilter.h"
#import "BCMDuoToneFilter.h"
#import "BCMExposureFilter.h"
#import "BCMFalseColorFilter.h"
#import "BCMFourFrameAddFilter.h"
#import "BCMGaussBlurFilter.h"
#import "BCMGrainFilter.h"
#import "BCMGrayScaleFilter.h"
#import "BCMGreyThresholdFilter.h"
#import "BCMHSVBlurBandFilter.h"
#import "BCMHazeFilter.h"
#import "BCMHighPassSkinSmoothingFilter.h"
#import "BCMHighlightShadowFilter.h"
#import "BCMHorizontalFrameAddFilter.h"
#import "BCMHueAdjustFilter.h"
#import "BCMHydraFilter.h"
#import "BCMImageOverlayFilter.h"
#import "BCMKuwaharaFilter.h"
#import "BCMLevelFilter.h"
#import "BCMLinedScreenFilter.h"
#import "BCMMirrorFilter.h"
#import "BCMMirrorTileFilter.h"
#import "BCMMonoChromeFilter.h"
#import "BCMMultiChainFilter.h"
#import "BCMNoirFilter.h"
#import "BCMOpacityFilter.h"
#import "BCMOverlayFilter.h"
#import "BCMRCShiftFilter.h"
#import "BCMRandomGlitchFilter.h"
#import "BCMSaturationFilter.h"
#import "BCMSharpenFilter.h"
#import "BCMShiftOverlayFilter.h"
#import "BCMSimpleFishEyeFilter.h"
#import "BCMSimpleHSVFilter.h"
#import "BCMSirBirdDenoiseFilter.h"
#import "BCMSketchFilter.h"
#import "BCMSolidColorBlendFilter.h"
#import "BCMStripeGlitchFilter.h"
#import "BCMThresholdFilter.h"
#import "BCMTileZoomFilter.h"
#import "BCMUnsharpMaskFilter.h"
#import "BCMUntunedHueAdjustFilter.h"
#import "BCMVerticalFrameAddFilter.h"
#import "BCMVibranceFilter.h"
#import "BCMVignetteFilter.h"
#import "BCMWaveFilter.h"
#import "BCMWaveGlitchFilter.h"
#import "BCMWhiteBalanceFilter.h"
#import "BCMZoomBlurFilter.h"
#import "BCMAlphaMaskingFilter.h"
#import "BCMNeoVignetteFilter.h"
#import "BCMNeoGrainFilter.h"
#import "BCMMixGrainFilter.h"

// addTextToPhoto Filters
#import "BCMColorPosterizeFilter.h"
#import "BCMGammaAdjustFilter.h"
#import "BCMHighlightShadowModFilter.h"
#import "BCMLinearToSRGBToneCurveFilter.h"
#import "BCMMaximumComponentFilter.h"
#import "BCMMinimumComponentFilter.h"
#import "BCMPhotoEffectChromeFilter.h"
#import "BCMPhotoEffectFadeFilter.h"
#import "BCMPhotoEffectMonoFilter.h"
#import "BCMPhotoEffectProcessFilter.h"
#import "BCMPhotoEffectTonalFilter.h"
#import "BCMPhotoEffectTransferFilter.h"
#import "BCMSRGBToneCurveToLinearFilter.h"
#import "BCMSepiaToneFilter.h"
#import "BCMUnsharpMaskFilter.h"

// Time Filters
#import "BCMBoxDisplacementFilter.h"
#import "BCMCAbbRotateTimeFilter.h"
#import "BCMChromaticAbberationTimeFilter.h"
#import "BCMColorControlsTimeFilter.h"
#import "BCMDotGlitchFilter.h"
#import "BCMFadeFilter.h"
#import "BCMFourFrameMultiEffectTimeFilter.h"
#import "BCMHighlightShadowTintFilter.h"
#import "BCMHorizontalScrollFilter.h"
#import "BCMHorizontalWaveFilter.h"
#import "BCMMaskEffectFilter.h"
#import "BCMMultiEffectTimeFilter.h"
#import "BCMPixellateFilter.h"
#import "BCMRainEffectWithVideoMask.h"
#import "BCMRecallTransitionTimeFilter.h"
#import "BCMScanPhotoFilter.h"
#import "BCMSineWaveGlitchFilter.h"
#import "BCMSpectrumFilter.h"
#import "BCMStripeGlitchTimeFilter.h"
#import "BCMTileZoomAnimateFilter.h"
#import "BCMTileZoomTimeFilter.h"
#import "BCMVerticalOpeningTransitionFilter.h"
#import "BCMVerticalScrollFilter.h"
#import "BCMVideoMaskEffectFilter.h"
#import "BCMVideoOverlayFilter.h"
#import "BCMWaveDistortionGlitchFilter.h"
#import "BCMZoomBlurTiledMirrorTimedFilter.h"
#import "BCMZoomOpacityTimeFilter.h"
#import "BCMZoomTimeFilter.h"

// Timed chain filter
//#import "BCMHydraTimedChainFilter.h"
//#import "BCMDanceTimedChainFilter.h"
#import "BCMCompositionFilter.h"

// Noise Filters
#import "BCMColorNoiseReductionFilter.h"
#import "BCMGaussNoiseFilter.h"
#import "BCMMeanNoiseFilter.h"
#import "BCMSmartDenoiseFilter.h"
#import "BCMSurfaceBlurFilter.h"
#import "BCMVCRNoiseFilter.h"

// Video Player
#import "BCMRuntimeConfiguration.h"
#import "BCMVideoPlayer.h"
#import "BCMVideoPlayerProtocol.h"
#import "BCMVideoPlayerWithAVPlayer.h"
#import "BCMVideoPlayerWithAssetReader.h"

// Utils
#import "BCMFilterDescriptor.h"
#import "BCMFilterEnums.h"
#import "NSArray+SIMD.h"

// Image Generator
#import "BCMLineGenerator.h"
#import "BCMStripeGenerator.h"

#endif /* BCMFilters_h */
