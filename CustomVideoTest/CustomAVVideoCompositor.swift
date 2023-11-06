//
//  CustomAVComposition.swift
//  CustomVideoTest
//
//  Created by BCL Device 8 on 23/7/23.
//

import AVFoundation
import MetalPetal
import BCFilterLibrary

class CustomAVVideoCompositor: NSObject, AVVideoCompositing {

    var sourcePixelBufferAttributes: [String : Any]?{
        get{
            return [
                kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange,
                kCVPixelBufferOpenGLESCompatibilityKey as String: true
            ]
        }
    }
    var requiredPixelBufferAttributesForRenderContext: [String : Any] = [
        kCVPixelBufferPixelFormatTypeKey as String: NSNumber(value: kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange),
        kCVPixelBufferOpenGLESCompatibilityKey as String: NSNumber(value: true)
    ]
    
    var renderingQueue = DispatchQueue(label: "com.apple.aplcustomvideocompositor.renderingqueue")
    var renderContextQueue = DispatchQueue(label: "com.apple.aplcustomvideocompositor.rendercontextqueue")
    var renderContext:AVVideoCompositionRenderContext?
    var previousBuffer: CVPixelBuffer?
    var renderContextDidChange = false
    var pixelBufferPool: CVPixelBufferPool!
    var shouldCancelAllRequests:Bool = false
    var mtiContext:MTIContext!
    
    override init() {
        super.init()
        createCVPixelBufferPool()
    }
    
    init(context:MTIContext) {
        super.init()
        createCVPixelBufferPool()
    }
    
    private func createCVPixelBufferPool(){
        
        do{
            mtiContext = try MTIContext(device: MTLCreateSystemDefaultDevice()!)
        }catch{
            print(error)
        }
        
        let pixelBufferPoolAttributes: [String: Any] = [
            kCVPixelBufferPoolMinimumBufferCountKey as String: 30
        ]
        let pixelBufferAttributes: [String: Any] = [
            kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
            kCVPixelBufferHeightKey as String: 720,
            kCVPixelBufferWidthKey as String: 1280,
            kCVPixelBufferIOSurfacePropertiesKey as String: [:]
        ]
        CVPixelBufferPoolCreate(kCFAllocatorDefault,
                                pixelBufferPoolAttributes as CFDictionary,
                                pixelBufferAttributes as CFDictionary,
                                &pixelBufferPool)
        assert(pixelBufferPool != nil, "Failed to create pixel buffer pool")
    }
    
    func renderContextChanged(_ newRenderContext: AVVideoCompositionRenderContext) {
        renderContextQueue.sync {
            print("New context")
            self.renderContext = newRenderContext
            self.renderContextDidChange = true
        }
    }
    
    func startRequest(_ asyncVideoCompositionRequest: AVAsynchronousVideoCompositionRequest) {
        print("hello world")
        renderingQueue.async {
            // Check if all pending requests have been canceled
            if self.shouldCancelAllRequests {
                asyncVideoCompositionRequest.finishCancelledRequest()
            } else {
                do {
                    // Get the next rendered pixel buffer
                    if let resultPixels = try self.newRenderedPixelBuffer(for: asyncVideoCompositionRequest) {
                        // The resulting pixel buffer from OpenGL renderer is passed along to the request
                        asyncVideoCompositionRequest.finish(withComposedVideoFrame: resultPixels)
                    } else {
                        // Failed to render, finish with an error
                        let error = NSError(domain: "CustomAVVideoCompositorErrorDomain", code: -1, userInfo: nil)
                        asyncVideoCompositionRequest.finish(with: error)
                    }
                } catch {
                    // Failed to render, finish with the error
                    asyncVideoCompositionRequest.finish(with: error)
                }
            }
        }

    }
    
    func cancelAllPendingVideoCompositionRequests() {
        // Pending requests will call finishCancelled, those already rendering will call finish(withComposedVideoFrame:)
        shouldCancelAllRequests = true
        renderingQueue.async(flags: .barrier) {
            // Start accepting requests again
            self.shouldCancelAllRequests = false
        }
    }
    
    func newRenderedPixelBuffer(for request: AVAsynchronousVideoCompositionRequest) throws -> CVPixelBuffer? {
        guard let instruction = request.videoCompositionInstruction as? CustomInstruction else {
            return nil
        }
        var outputImage:MTIImage?
        if let sourceBuffer = request.sourceFrame(byTrackID: instruction.trackID) {
            outputImage = MTIImage(cvPixelBuffer: sourceBuffer, alphaType: .alphaIsOne)
        } else {
            //            let outputImage = filterApplyHelper.getImage(for: request.compositionTime)
            //            let imageAlphaType: MTIAlphaType = .alphaIsOne
            //            let outputImageWithAlpha = MTIImagfe(cvPixelBuffer: outputImage, alphaType: imageAlphaType)
            //            pixelBuffer = try renderImage(outputImageWithAlpha, to: CVPixelBuffer.self)
            return nil
        }
        outputImage = outputImage?.withCachePolicy(.transient)
        // apply filter
        instruction.filter.inputImage = outputImage
        outputImage = instruction.filter.outputImage
        
        if self.renderContextDidChange {
            //            CVPixelBufferPoolRelease(pixelBufferPool)
            let pixelBufferPoolAttributes: [String: Any] = [
                kCVPixelBufferPoolMinimumBufferCountKey as String: 30
            ]
            let pixelBufferAttributes: [String: Any] = [
                kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
                kCVPixelBufferHeightKey as String: self.renderContext?.size.height ?? 0,
                kCVPixelBufferWidthKey as String: self.renderContext?.size.width ?? 0,
                kCVPixelBufferIOSurfacePropertiesKey as String: [:]
            ]
            CVPixelBufferPoolCreate(kCFAllocatorDefault,
                                    pixelBufferPoolAttributes as CFDictionary,
                                    pixelBufferAttributes as CFDictionary,
                                    &pixelBufferPool)
            self.renderContextDidChange = false
        }
        
        // Make a pixel buffer
        var outputPixelBuffer: CVPixelBuffer?
        // Fetch a CVPixelBuffer from CVPixelBufferPool or create a CVPixelBuffer.
        CVPixelBufferPoolCreatePixelBuffer(kCFAllocatorDefault, pixelBufferPool, &outputPixelBuffer)
        // Note: Autorelease not needed in Swift.
        if outputPixelBuffer == nil || outputImage == nil {
            return nil
        }
        // Render the output image to the pixel buffer.
        do {
            try mtiContext.render(outputImage!, to: outputPixelBuffer!)
        } catch {
            // Handle the error
            throw error
        }
        
        return outputPixelBuffer
    }
    
}

