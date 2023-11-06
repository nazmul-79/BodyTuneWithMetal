//
//  BCMFilterEnums.h
//  Pods
//
//  Created by BCL Device 8 on 16/2/23.
//

typedef NS_ENUM(NSInteger, BCMScanFilterDirection) {
    BCMScanLeft,
    BCMScanRight,
    BCMScanTop,
    BCMScanBottom
};

typedef NS_ENUM(NSInteger, BCMNeoGrainBlendMode){
    BCMNeoGrainBlendModeAddition,
    BCMNeoGrainBlendModeSubtraction,
    BCMNeoGrainBlendModeScreen,
    BCMNeoGrainBlendModeOverlay,
    BCMNeoGrainBlendModeSoftLight,
    BCMNeoGrainBlendModeSoftLightReverse,
    BCMNeoGrainBlendModeMultiply,
    BCMNeoGrainBlendModeLightenOnly
};
