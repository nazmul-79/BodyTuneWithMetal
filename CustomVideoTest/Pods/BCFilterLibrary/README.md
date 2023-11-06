# BCFilterLibrary

[![CI Status](https://img.shields.io/badge/build-passing-brightgreen)](https://github.com/MuhammedNyeemHassan/BCFilterLibrary)
[![License](https://img.shields.io/badge/license-MIT-blue)](./LICENSE)
[![Platform](https://img.shields.io/badge/iOS-%5E11.0-important)](https://github.com/MuhammedNyeemHassan/BCFilterLibrary)
<!-- [![Version](https://img.shields.io/cocoapods/v/BCFilterLibrary.svg?style=flat)](https://cocoapods.org/pods/BCFilterLibrary) -->

## Example

To run the example project, clone the repo, and run `pod install` from the Example directory first.

## Installation

BCFilterLibrary is available through [CocoaPods](https://cocoapods.org). To install
it, simply add the following line to your Podfile:

```ruby
use_frameworks!

pod 'BCFilterLibrary'

# if you are using AudioBeat filters
pod 'BCFilterLibrary/AudioBeat'

```

You need to add following pod sources to your Podfile:

```ruby
#ref: https://blog.cocoapods.org/CocoaPods-1.7.2/
source 'https://cdn.cocoapods.org/'
source 'https://github.com/MuhammedNyeemHassan/BCPod-Specs.git'

```

## Rules to contribute

1. Whenever developer adds/removes files to frameworks, run `pod install` from Example directory to update Example project.
2. Before push any change, run `pod lib lint` or `pod lib lint --allow-warnings` to check library specs and any build errors. Recommed to fix warnings you might see other then EZAudio`s warnings (there are total 5 warnings can't be fix right now).
3. It is mandatory to auto format `*.(h|m|metal)` files using `clang-format`. Before commit, developer must need to run:

    `clang-format -style=file -i Example/**/*\.{h,m,mm} && clang-format -style=file -i Frameworks/BCMFilters/**/*\.{h,m,mm}`

    from the root of the repository.

## Release a update
1. First check podspec version and change the version to desire version number.
2. Commit changes and push changes.
3. Give a new tag by running `git tag X.X.X` and run `git push --tags` to push tag to remote.
4. Add [BCPod-Specs](https://github.com/MuhammedNyeemHassan/BCPod-Specs) Spec Repo to your CocoaPods installation

    ```
    pod repo add BCPod-Specs https://github.com/MuhammedNyeemHassan/BCPod-Specs.git

    ```
    or, update

    ```
    pod repo update BCPod-Specs

    ```
5. Deploying Library update

    ```
    pod repo push BCPod-Specs BCFilterLibrary.podspec --allow-warnings

    ```

## Logging
This library includes a comprehensive logging module. To use `BCMLog`, include the header as  `#import "BCMLog.h"` and use different level of log. 

See the following table:

| Level | Sample Code | Console Output |
|-------|-----------|------------------|
| *Default* | `BCMLog(@"Basic Log");` | [DEBUG 🏁  ] - Basic Log
| *Debug* | `BCMLogDebug(@"A debug line");` | [DEBUG 🏁  ] - A debug line
| *Info* | `BCMLogInfo(@"This is a info");` | [INFO 🚩   ] - This is a info
| *Warning* | `BCMLogWarning(@"This is a warning log");` | [WARNING 🚧] - This is a warning log
| *Error* | `BCMLogError(@"Long error with additional info");` | 	[ERROR ❌   ] <br> [Message]  : Long error with additional info<br> [File]     : BCFilterPickerManager.m<br> [Function] : -[BCFilterPickerManager initFilterList] <br>  [Line]     : 37

- The short version is `BCMLog` which do not need a `LogLevel`. Default level for this function is `Debug`.
- Supported level are `Debug`, `Info`, `Warning`, `Verbose` and `Error`.
- `Verbose` and `Error` has the ability to print the ability to print addition details (`File Name`, `Function Name`, `Line Number`) of the log where it is called.
- `BCMLog` does not compile while building, so it is safe for `release` or `prodiction` mode.

## Author
Kazi Nayeem [masum.nayeem@gmail.com](mailto:masum.nayeem@gmail.com)

Rafik Farhad [rafikfarhad@gmail.com](mailto:rafikfarhad@gmail.com)

Talat Mursalin [tanveer.2387@gmail.com](mailto:tanveer.2387@gmail.com)

# BCFilterLibrary (Legacy mode)

To add BCFilterLibrary:
* Copy `BCFilterLibrary` folder to the project dir
* Add a Run-Script in Build Phases
    ```
    # Type a script or drag a script file from your workspace to insert its path.
    CIPATH="${SRCROOT}/BCFilterLibrary/CIKernelFilters"

    xcrun -sdk iphoneos metal -fcikernel -c "${CIPATH}/kernels.metal" -o "${TARGET_TEMP_DIR}/kernels.air"
    
    xcrun -sdk iphoneos metallib -cikernel "${TARGET_TEMP_DIR}/kernels.air" -o "${CODESIGNING_FOLDER_PATH}/kernels.metallib"
    ```
* Add `$(SRCROOT)/BCFilterLibrary/CIKernelFilters/kernels.metal` in Input Files
* Deselect the kernels.metal file from building automatically from CIKernel folder
* And you should be done!!

---

To add only CIKernels:
* Specify `-fcikernel` flag in the Other Metal Compiler Flags option
* Add a user-defined setting with a key called `MTLLINKER_FLAGS` with a value of `-cikernel`
* For more see [this](https://medium.com/@shu223/core-image-filters-with-metal-71afd6377f4)

--- 
## Legacy to Refactored support
The `refactored` has to change some Filter and Class name. The complete refract changes is documented here:

|    Old/CIFilter Name      |         New Name           | Status |
|----------------------------|----------------------------|--------|
| MTGrayscaleFilter          | BCMGrayscaleFilter         |   ✅
| MTCRTWrap                  | BCMCrtWrapFilter           |   ✅
| MTBlendInvertFilter        | BCMBlendInvertFilter       |   ✅
| MTZoomBlurFilter           | BCMZoomBlurFilter          |   ✅
| MTMonoChromeFilter         | BCMMonoChromeFilter        |   ✅
| MTHueAdjustFilter          | BCMHueAdjustFilter         |   ✅
| MTLineScreenFilter         | BCMLinedScreenFilter       |   ✅
| MTBorderLayerFilter        | BCMBorderLayerFilter       |   ✅
| MTFalseColorFilter         | BCMFalseColorFilter        |   ✅
| MTVignetteFilter           | BCMVignetteFilter          |   ✅
| MTMirrorTileFilter         | BCMMirrorTileFilter        |   ✅
| MTShiftOverlayFilter       | BCMShiftOverlayFilter      |   ✅
| MTColorMonoChromeFilter    | BCMColorMonoChromeFilter   |   ✅
| MTLevelFilter              | BCMLevelFilter             |   ✅
| MTSineWaveGlitchFilter     | BCMSineWaveGlitchFilter    |   ✅
| MTSimpleFishEyeFilter      | BCMSimpleFishEyeFilter     |   ✅
| MTCRTFilter                | BCMCrtColorStripeFilter    |   ✅
| MTITimeFilter              | BCMTimeFilter       |  ✅
| ZoomBlurTiledMirrorTimedFilter       | BCMZoomBlurTiledMirrorTimedFilter     |  ✅
| -       | BCMMirrorFilter     |  ✅
| VideoOverlay      | BCMVideoOverlayFilter     |  ✅
| MTOverlay      | BCMOverlayFilter     |  ✅
| MTThresholdFilter       | BCMThresholdFilter     |  ✅
| MTBinaryThresholdFilter      | BCMBinaryThresholdFilter     |  ✅
| MTGreyThresholdFilter      | BCMGreyThresholdFilter     |  ✅
| ColorControlsTimeFilter       | BCMColorControlsTimeFilter          |  ✅
| MTKuwaharaFilter            | BCMKuwaharaFilter            |  ✅
| MTNoirFilter      | BCMNoirFilter     |  ✅
| MTSolidColorBlendFilter      | BCMSolidColorBlendFilter     |  ✅
| MTNoiseFilter      | BCMVCRNoiseFilter     |  ✅
| MTGaussNoiseFilter      | BCMGaussNoiseFilter     |  ✅
| MTMeanNoiseFilter      | BCMMeanNoiseFilter     |  ✅
| MTChromaticAbberation     | BCMChromaticAbberationFilter        | ✅
| MTChromaticAbberationTimedFilter      | BCMChromaticAbberationTimeFilter      |  ✅
| MTCAbbRotateTimedFilter       | BCMCAbbRotateTimeFilter       |  ✅
| MTRCShiftFilter       | BCMRCShiftFilter       | ✅
| MTHorizontalScrollFilter      | BCMHorizontalScrollFilter     | ✅
| MTVerticalScrollFilter       | BCMVerticalScrollFilter       | ✅
| VerticalOpeningTransition         | BCMVerticalOpeningTransitionFilter | ✅
| MTDotGlitchFilter         | BCMDotGlitchFilter         | ✅
| MTRandomGlitchFilter      | BCMRandomGlitchFilter      | ✅
| MTWaveFilter          | BCMWaveFilter          | ✅
| MTHorizontalWave      | BCMHorizontalWaveFilter      | ✅
| MTWaveDistortionGlitch        | BCMWaveDistortionGlitchFilter      | ✅
| MTWaveGlitchFilter        | BCMWaveGlitchFilter        | ✅
| MTColorBalanceFilter      | BCMColorBalanceFilter      | ✅
| MTColorBalanceMidToneFilter       | -         |
| TileZoomFilter        | BCMTileZoomFilter        | ✅
| TileZoomTimedFilter       | BCMTileZoomTimeFilter       | ✅
| TileZoomAnimateTimedFilter        | BCMTileZoomAnimateFilter        | ✅
| TileCropTimedFilter           | BCMTileCropTimeFilter           | ✅
| ZoomTimedFilter       | BCMZoomTimeFilter           | ✅
| ZoomOpacityTimedFilter        | BCMZoomOpacityTimeFilter        | ✅
| MultiEffectTimedFilter            | BCMMultiEffectTimeFilter            | ✅
| MTFourFrameMETimedFilter          | BCMFourFrameMultiEffectTimeFilter          | ✅
|  -          | BCMSharpenFilter| ✅
|  -         | BCMHighlightShadowFilter          | ✅
| -          | BCMLightFilter          | ✅
| -          | BCMBrightnessFilter          | ✅
|  -        | BCMContrastFilter          | ✅
|  -         | BCMVibranceFilter          | ✅
| -          | BCMExposureFilter          | ✅
| -          | BCMGrainFilter         | ✅
| -           | BCMHSLFilter          | ❕
| -          | BCMHighPassSkinSmoothingFilter          | ✅
| -           | BCMOpacityFilter          | ✅
| ChainFilter                             | BCMMultiChain  | ✅
| -                             | BCMPixellateFilter  | ✅
| -                             | BCMGaussBlurFilter  | ✅
|-                             | BCMImageOverlayFilter | ✅   
| -                             | BCMBoxBlurFilter  | ✅   
| MTHorizontalFrameAddFilter        | BCMHorizontalFrameAddFilter         | ✅   
| MTVerticalFrameAddFilter      | BCMVerticalFrameAddFilter     | ✅   
| MTFourFrameAddFilter      | BCMFourFrameAddFilter      | ✅   
| LineGenerator      | BCMLineGenerator        | ✅   
| -         | BCMColorMatrixFilter      | ✅
| VideoMaskEffectFilter     | BCMVideoMaskEffectFilter     | ✅
| MaskEffectFilter      | BCMMaskEffectFilter      | ✅
| RainEffectWithVideoMask       | BCMRainEffectWithVideoMask       | ✅
| MTStripesGenerator | BCMStripeGenerator | ✅
| MTStripeGlitchFilter       | BCMStripeGlitchFilter       | ✅
| MTStripeGlitchTimedFilter       | BCMStripeGlitchTimeFilter       | ✅
| MTDisplacementWithMask       | BCMDisplacementWithMaskFilter       | ✅
|        | BCMDuoToneFilter       | ✅
|        | BCMDuoToneColorFilter       | ✅
|  CICrystallize      | BCMCICrystallizeFilter       | ✅
|  CIMotionBlur      | BCMCIMotionBlurFilter       | ✅
|  CIPhotoEffectProcess      | BCMCIPhotoEffectProcessFilter       | ✅
|  CIPointillize      | BCMCIPointillizeFilter       | ✅
|  CIZoomBlur      | BCMCIZoomBlurFilter       | ✅
|  CIHexagonalPixellate     | BCMCIHexagonalPixelate       | ✅
