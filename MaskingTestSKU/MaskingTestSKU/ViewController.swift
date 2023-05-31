//
//  ViewController.swift
//  MaskingTestSKU
//
//  Created by BCL Device 8 on 30/5/23.
//

import UIKit
import PocketSVG

class ViewController: UIViewController {
    
    @IBOutlet weak var tempView: UIView!
    private var insetView:UIView!
    private let cellInset = 0.0
    private let borderInset = 10.0
    private let maskNames = ["nmask1", "nmask2", "nmask3", "nmask4"]
    private let colors = [UIColor.red, UIColor.blue, UIColor.green, UIColor.purple]
    private let cvRelativeSizes = [CGSize(width: 0.53, height: 0.52),
                                   CGSize(width: 0.63, height: 0.53),
                                   CGSize(width: 0.57, height: 0.59),
                                   CGSize(width: 0.62, height: 0.61)]
    private let transFactor = [CGPoint(x: 0, y: 0),CGPoint(x: 1, y: 0), CGPoint(x: 0, y: 1), CGPoint(x: 1, y: 1)]
    private let relativePosFactor = [CGPoint(x: 0, y: 0),CGPoint(x: 1, y: 0), CGPoint(x: 0, y: 1), CGPoint(x: 1, y: 1)]
    private let images = ["image1.jpg", "image2.jpg", "image3.jpg", "image4.jpg"]
    private let maskSize = CGSizeMake(100.0, 100.0)
    
    private var borderSlider:CGFloat = 0
    private var insetSlider:CGFloat = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    private func setUpView(){
        let size = self.tempView.frame.size
        let borderInsetSize = CGSize(width: size.width - borderInset*2.0,
                                     height: size.height - borderInset*2.0)
        insetView = UIView(frame: CGRect(origin: CGPoint(x: borderInset,
                                                         y: borderInset),
                                         size: borderInsetSize))
        insetView.backgroundColor = UIColor.clear
        for (ii, _) in maskNames.enumerated(){
//            let childView = UIImageView()
            let childView = UIImageView(image: UIImage(named: images[ii]))
            childView.contentMode = .scaleAspectFill
            insetView.addSubview(childView)
        }
        self.updateViewFrame(value: insetSlider)
        self.tempView.addSubview(insetView)
    }
    
    private func updateViewFrame(value:CGFloat){
        let size = self.tempView.frame.size
        let borderInset = borderInset + borderInset*value
        let borderInsetSize = CGSize(width: size.width - borderInset*2.0,
                                     height: size.height - borderInset*2.0)
        insetView.frame = CGRect(origin: CGPoint(x: borderInset,
                                                 y: borderInset),
                                 size: borderInsetSize)
        for (ii,childView) in insetView.subviews.enumerated(){
            let relativeSize = cvRelativeSizes[ii]
            let cvSize:CGSize = CGSize(width: relativeSize.width * insetView.frame.width,
                                       height: relativeSize.height * insetView.frame.height)
            let shift = CGPoint(x: insetView.frame.width - cvSize.width,
                                y: insetView.frame.height - cvSize.height)
            let posFactor = relativePosFactor[ii]
            let cvOrigin:CGPoint = CGPoint(x: shift.x * posFactor.x,
                                           y: shift.y * posFactor.y)
            childView.frame = CGRect(origin: cvOrigin, size: cvSize)
            
            setMaskInView(maskName:  maskNames[ii],
                          view: childView as! UIImageView,
                          factor: transFactor[ii],
                          relativeCellSize:cvRelativeSizes[ii],
                          sliderValue: insetSlider)
        }
    }
    
    override func viewDidAppear(_ animated: Bool) {
        self.setUpView()
    }
    
    private func setMaskInView(maskName:String,
                               view:UIImageView,
                               factor:CGPoint,
                               relativeCellSize:CGSize,
                               sliderValue:CGFloat){
        let svgURL = Bundle.main.url(forResource: maskName, withExtension: "svg")!
        let paths = SVGBezierPath.pathsFromSVG(at: svgURL)
        for path in paths {
            let shapeLayer = CAShapeLayer()
            shapeLayer.frame = view.bounds
            let maskChildViewSize = CGSize(width: relativeCellSize.width*maskSize.width,
                                           height: relativeCellSize.height*maskSize.height)
            
            let scaleW = (view.bounds.width/maskChildViewSize.width)/(1.0+sliderValue*0.1)
            let scaleH = (view.bounds.height/maskChildViewSize.height)/(1.0+sliderValue*0.1)
            let transform = CGAffineTransform(scaleX:scaleW,
                                              y: scaleH)
            path.apply(transform)
            let tran = view.frame.width - CGSizeApplyAffineTransform(maskChildViewSize, transform).width
            let newPath = shiftPath(path.cgPath, by: CGVectorMake(tran*factor.x, tran*factor.y))
            shapeLayer.path = newPath
            shapeLayer.fillColor = UIColor.gray.cgColor
            view.layer.mask = shapeLayer
        }
    }
    
    @IBAction func sliderValueChanged(_ sender: UISlider) {
        insetSlider = CGFloat(sender.value)
        for (index, view) in self.insetView.subviews.enumerated(){
            setMaskInView(maskName:  maskNames[index],
                          view: view as! UIImageView,
                          factor: transFactor[index],
                          relativeCellSize:cvRelativeSizes[index],
                          sliderValue: CGFloat(sender.value)
            )
        }
    }
    
    @IBAction func borderSliderChanged(_ sender: UISlider) {
        updateViewFrame(value: CGFloat(sender.value))
    }
    
    private func shiftPath(_ path: CGPath, by translation: CGVector) -> CGPath {
        let transformedPath = CGMutablePath()
        let transform = CGAffineTransform(translationX: translation.dx, y: translation.dy)
        transformedPath.addPath(path, transform: transform)
        return transformedPath
    }
}

