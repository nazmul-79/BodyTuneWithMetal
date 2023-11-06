//
//  CustomVideoCompositionInstruction.swift
//  CustomVideoTest
//
//  Created by BCL Device 8 on 24/7/23.
//

import Foundation
import AVFoundation
import BCFilterLibrary

class CustomInstruction: NSObject, AVVideoCompositionInstructionProtocol {
    
    let timeRange: CMTimeRange
    
    let enablePostProcessing: Bool = false
    
    let containsTweening: Bool = true
    
    let requiredSourceTrackIDs: [NSValue]? = nil
    
    let passthroughTrackID: CMPersistentTrackID = kCMPersistentTrackID_Invalid
    
    var trackID:CMPersistentTrackID!
    var filter:BCMSaturationFilter!
    
    init(tID:CMPersistentTrackID, timeRange: CMTimeRange) {
        self.timeRange = timeRange
        trackID = tID
    }
}
