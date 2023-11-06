//
//  ViewController.swift
//  MaskingTestSKU
//
//  Created by BCL Device 8 on 30/5/23.
//

import UIKit
import PocketSVG
import PhotosUI

class ViewController: UIViewController {
    
    @IBOutlet weak var tempView: UIView!
    private var insetView:UIView = UIView(frame: .zero)
    private let cellInset = 0.0
    private let borderInset = 5.0
    private let colors = [UIColor.red, UIColor.blue, UIColor.green, UIColor.purple]
    private let images = ["image1.jpg", "image2.jpg", "image3.jpg", "image4.jpg"]
    private let configArray = ["config1", "config2", "config3", "config4", "config5", "config6", "config74x"]
    private var allImage = [UIImage]()
    private var maskSize = CGSizeMake(100.0, 100.0)
    
    private var borderSlider:CGFloat = 0
    private var insetSlider:CGFloat = 0
    
    private let bgColor:UIColor = .red
    
    private var dataModel:LayoutConfig!
    
    private var testLater = CALayer()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.tempView.backgroundColor = bgColor
//        if let dm:LayoutConfig = decodePlist(plistName: "config4"){
//            dataModel = dm
//            maskSize = dataModel.getMaskSize()
//        }
        let mask = getMaskPath(maskName: "nmask3", bounds: self.tempView.bounds, scaleW: 4.0, scaleH: 4.0, translate: CGVector(dx: 0, dy: 0))
        testLater.frame = self.tempView.bounds
        testLater.backgroundColor = UIColor.orange.cgColor
        self.tempView.layer.addSublayer(testLater)
        
//        let rmask = roundCorners(of: mask, cornerRadius: 10.0)
//        let shapeLayer = CAShapeLayer()
//        shapeLayer.path = rmask.cgPath
//        shapeLayer.frame =  rmask.bounds
////        shapeLayer.backgroundColor = UIColor.red.cgColor
//        testLater.addSublayer(shapeLayer)
//        shapeLayer.position = CGPoint(x: self.tempView.bounds.width/2.0, y: self.tempView.bounds.height/2.0)
    }
    
    func roundCorners(of path: UIBezierPath, cornerRadius: CGFloat) -> UIBezierPath {
        let roundedPath = UIBezierPath()
        roundedPath.append(path)
        
        let cornerRadiusAdjusted = min(cornerRadius, path.bounds.width / 2.0, path.bounds.height / 2.0)
        
        let corners = path.cgPath.copy(strokingWithWidth: 0, lineCap: .butt, lineJoin: .bevel, miterLimit: 0)
        let cornerPath = UIBezierPath(roundedPath: corners, cornerRadius: cornerRadiusAdjusted)
        
        roundedPath.append(cornerPath)
        roundedPath.usesEvenOddFillRule = true
        
        return roundedPath
    }

    func roundedPolygonPath(squareLength: CGFloat, lineWidth: CGFloat, sides: Int, cornerRadius: CGFloat) -> UIBezierPath {
        let path = UIBezierPath()
        // how much to turn at every corner
        let theta = 2.0 * CGFloat.pi / CGFloat(sides)
        // offset from which to start rounding corners
        let offset = cornerRadius * tan(theta / 2.0)
        let sideLength: CGFloat = {
            // calculate the length of the sides of the polygon
            var length = squareLength - lineWidth
            // if not dealing with polygon which will be square with all sides...
            if sides % 4 != 0 {
                // offset it inside a circle inside the square
                length = length * cos(theta / 2.0) + offset/2.0
            }
            return length * tan(theta / 2.0)
        }()

        // start drawing at `point` in lower right corner
        var point = CGPoint(x: squareLength / 2.0 + sideLength / 2.0 - offset, y: squareLength - (squareLength - sideLength) / 2.0)
        var angle = CGFloat.pi
        path.move(to: point)

        // draw the sides and rounded corners of the polygon
        for _ in 0..<sides {
            point = CGPoint(x: point.x + (sideLength - offset * 2.0) * cos(angle), y: point.y + (sideLength - offset * 2.0) * sin(angle))
            path.addLine(to: point)
            let center = CGPoint(x: point.x + cornerRadius * cos(angle + .pi/2), y: point.y + cornerRadius * sin(angle + .pi/2))

            path.addArc(withCenter: center, radius: cornerRadius, startAngle: angle - .pi/2, endAngle: angle + theta - .pi/2, clockwise: true)
            point = path.currentPoint // we don't have to calculate where the arc ended ... UIBezierPath did that for us
            angle += theta
        }
        path.close()
        return path
    }
    
    private func setUpView(){
        let size = self.tempView.frame.size
        let borderInsetSize = CGSize(width: size.width - borderInset*2.0,
                                     height: size.height - borderInset*2.0)
        insetView.removeFromSuperview()
        insetView = UIView(frame: CGRect(origin: CGPoint(x: borderInset,
                                                         y: borderInset),
                                         size: borderInsetSize))
        for (ii, _) in dataModel.cellConfigs.enumerated(){
//            let childView = UIImageView()
            let childView = UIImageView(image: UIImage(named: images[ii]))
            childView.contentMode = .scaleAspectFill
            childView.clipsToBounds = true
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
            let relativeSize = dataModel.cellConfigs[ii].getRelativeCellSize()
            let cvSize:CGSize = CGSize(width: relativeSize.width * insetView.frame.width,
                                       height: relativeSize.height * insetView.frame.height)
            let shift = CGPoint(x: insetView.frame.width - cvSize.width,
                                y: insetView.frame.height - cvSize.height)
            let posFactor = dataModel.cellConfigs[ii].getRelativeCellPosition()
            let cvOrigin:CGPoint = CGPoint(x: shift.x * posFactor.x,
                                           y: shift.y * posFactor.y)
            childView.frame = CGRect(origin: cvOrigin, size: cvSize)
            
            setMaskInView(maskName:  dataModel.cellConfigs[ii].maskName,
                          view: childView as! UIImageView,
                          transformFactor: dataModel.cellConfigs[ii].getTranformFactor(),
                          positionFactor:dataModel.cellConfigs[ii].getRelativeMaskPosition(),
                          relativeCellSize:relativeSize,
                          sliderValue: insetSlider)
        }
    }
    
    override func viewDidAppear(_ animated: Bool) {
//        self.setUpView()
    }
    
    private func setMaskInView(maskName:String,
                               view:UIImageView,
                               transformFactor:CGPoint,
                               positionFactor:CGPoint,
                               relativeCellSize:CGSize,
                               sliderValue:CGFloat){
        
        let maskChildViewSize = CGSize(width: relativeCellSize.width*maskSize.width,
                                       height: relativeCellSize.height*maskSize.height)
        
        let scale = sliderValue*0.1
//            let scaleW = (view.bounds.width/maskChildViewSize.width)/(1.0+scale*transformFactor.x)
//            let scaleH = (view.bounds.height/maskChildViewSize.height)/(1.0+scale*transformFactor.y)
        let scaleW = (insetView.frame.width/maskSize.width)/(1.0+scale*transformFactor.x)
        let scaleH = (insetView.frame.height/maskSize.height)/(1.0+scale*transformFactor.y)
        let transform = CGAffineTransform(scaleX:scaleW,
                                          y: scaleH)
        let tranW = view.frame.width - CGSizeApplyAffineTransform(maskChildViewSize, transform).width
        let tranH = view.frame.height - CGSizeApplyAffineTransform(maskChildViewSize, transform).height
        let translate = CGVector(dx: tranW*positionFactor.x, dy: tranH*positionFactor.y)
        view.layer.mask = getMask(maskName: maskName,
                                  bounds: view.bounds,
                                  scaleW: scaleW,
                                  scaleH: scaleH,
                                  translate: translate)
    
    }
    
    private func getMask(maskName:String,
                         bounds:CGRect,
                         scaleW:CGFloat,
                         scaleH:CGFloat,
                         translate:CGVector)->CAShapeLayer{
        let svgURL = Bundle.main.url(forResource: maskName, withExtension: "svg")!
        let paths = SVGBezierPath.pathsFromSVG(at: svgURL)
        let shapeLayer = CAShapeLayer()
        shapeLayer.frame = bounds
        shapeLayer.masksToBounds = true
        for path in paths {
            let transform = CGAffineTransform(scaleX:scaleW,
                                              y: scaleH)
            path.apply(transform)
            let roundedPath = path.cgPath.mutableCopy(using: nil)
            let rp = UIBezierPath(roundedPath: roundedPath!, cornerRadius: 20.0)
            let newPath = shiftPath(rp.cgPath, by: translate)
            
            
            
            shapeLayer.path = newPath
            shapeLayer.fillColor = UIColor.gray.cgColor
        }
        return shapeLayer
    }
    
    private func getMaskPath(maskName:String,
                         bounds:CGRect,
                         scaleW:CGFloat,
                         scaleH:CGFloat,
                         translate:CGVector)->UIBezierPath{
        let svgURL = Bundle.main.url(forResource: maskName, withExtension: "svg")!
        let paths = SVGBezierPath.pathsFromSVG(at: svgURL)
        for path in paths {
            let transform = CGAffineTransform(scaleX:scaleW,
                                              y: scaleH)
            path.apply(transform)
            return path
        }
        return paths[0]
    }
    
    @IBAction func sliderValueChanged(_ sender: UISlider) {
        insetSlider = CGFloat(sender.value)
        for (index, view) in self.insetView.subviews.enumerated(){
            setMaskInView(maskName:  dataModel.cellConfigs[index].maskName,
                          view: view as! UIImageView,
                          transformFactor: dataModel.cellConfigs[index].getTranformFactor(),
                          positionFactor: dataModel.cellConfigs[index].getRelativeMaskPosition(),
                          relativeCellSize:dataModel.cellConfigs[index].getRelativeCellSize(),
                          sliderValue: CGFloat(sender.value)
            )
        }
    }
    
    @IBAction func borderSliderChanged(_ sender: UISlider) {
        updateViewFrame(value: CGFloat(sender.value))
    }
    
    @IBAction func cornerSliderChanged(_ sender: UISlider) {
        let value = 30.0 - (Double(sender.value) - 15.0)
        let mask = getRightAngleTriangleShape(rect: self.tempView.bounds,
                                              withRadius: CGFloat(value))
        testLater.mask = mask
    }
    
    private func shiftPath(_ path: CGPath, by translation: CGVector) -> CGPath {
        let transformedPath = CGMutablePath()
        let transform = CGAffineTransform(translationX: translation.dx, y: translation.dy)
        transformedPath.addPath(path, transform: transform)
        return transformedPath
    }
   
    func decodePlist<T: Decodable>(plistName: String) -> T? {
        guard let plistURL = Bundle.main.url(forResource: plistName, withExtension: "plist") else {
            print("Error: Plist file '\(plistName)' not found.")
            return nil
        }

        guard let plistData = try? Data(contentsOf: plistURL) else {
            print("Error: Unable to read plist data.")
            return nil
        }

        let decoder = PropertyListDecoder()
        do {
            let decodedData = try decoder.decode(T.self, from: plistData)
            return decodedData
        } catch {
            print("Error decoding plist: \(error)")
            return nil
        }
    }

    @IBAction func configButtonPressed(_ sender: UIButton) {
        let actionSheet = UIAlertController(title: "Layouts",
                                            message: "Select Layout",
                                            preferredStyle: .actionSheet)
        actionSheet.addAction(UIAlertAction(title: "Close Picker", style: .cancel, handler: { action in
            self.dismiss(animated: true)
        }))
        for config in configArray{
            actionSheet.addAction(UIAlertAction(title: config,
                                                style: .default,
                                                handler: { action in
                self.dismiss(animated: true) {
                    self.didSelectLayout(layout: config)
                }
            }))
        }
        self.present(actionSheet, animated: true)
    }
    
    func didSelectLayout(layout:String){
        if let dm:LayoutConfig = decodePlist(plistName: layout){
            dataModel = dm
        }
        setUpView()
    }
    
}

//extension UIBezierPath {
//    convenience init(roundedPath path: CGPath, cornerRadius: CGFloat) {
//        self.init()
//
//        let roundedPath = CGMutablePath()
//        var currentPoint: CGPoint? = nil
//
//        path.applyWithBlock { element in
//            switch element.pointee.type {
//            case .moveToPoint:
//                let point = element.pointee.points[0]
//                roundedPath.move(to: CGPoint(x: point.x, y: point.y))
//                currentPoint = CGPoint(x: point.x, y: point.y)
//            case .addLineToPoint:
//                let point = element.pointee.points[0]
//                let previousPoint = currentPoint ?? CGPoint(x: 0, y: 0)
//                
//                // Add rounded corner only if it's part of the pointy shape
//                if previousPoint.y == point.y {
//                    roundedPath.addLine(to: CGPoint(x: point.x, y: point.y))
//                } else {
//                    roundedPath.addRoundedCorner(from: previousPoint, to: CGPoint(x: point.x, y: point.y), cornerRadius: cornerRadius)
//                }
//                
//                currentPoint = CGPoint(x: point.x, y: point.y)
//            case .closeSubpath:
//                roundedPath.closeSubpath()
//                currentPoint = nil
//            default:
//                break
//            }
//        }
//
//        self.init(cgPath: roundedPath)
//    }
//}


extension CGMutablePath {
    func addRoundedCorner(from startPoint: CGPoint, to endPoint: CGPoint, cornerRadius: CGFloat) {
        let angle = atan2(endPoint.y - startPoint.y, endPoint.x - startPoint.x)
        let controlPoint1 = CGPoint(x: startPoint.x + cornerRadius * cos(angle - .pi / 2),
                                    y: startPoint.y + cornerRadius * sin(angle - .pi / 2))
        let controlPoint2 = CGPoint(x: endPoint.x + cornerRadius * cos(angle + .pi / 2),
                                    y: endPoint.y + cornerRadius * sin(angle + .pi / 2))
        self.addCurve(to: endPoint, control1: controlPoint1, control2: controlPoint2)
    }
}


//////////////////////////////
func getRightAngleTriangleShape(rect: CGRect, withRadius rValue: CGFloat) -> CAShapeLayer {
    let MAX_CORNER_RADIUS = 30.0
    let shapeLayer = CAShapeLayer()
    
    let scaledRect = CGRect(x: 0, y: 0, width: rect.size.width, height: rect.size.height)
    shapeLayer.frame = scaledRect
    let tPath = UIBezierPath()
    
    let startingPoint = CGPoint(x: 0, y: 0)
    let uLeftPoint = CGPoint(x: scaledRect.size.width, y: scaledRect.size.height)
    
    let startPoint = CGPoint(x: ((MAX_CORNER_RADIUS - rValue) * uLeftPoint.x + rValue * startingPoint.x) / MAX_CORNER_RADIUS, y: ((MAX_CORNER_RADIUS - rValue) * uLeftPoint.y + rValue * startingPoint.y) / MAX_CORNER_RADIUS)
    tPath.move(to: startPoint)
    
    let tempPoint1 = CGPoint(x: (rValue * uLeftPoint.x + (MAX_CORNER_RADIUS - rValue) * startingPoint.x) / MAX_CORNER_RADIUS, y: (rValue * uLeftPoint.y + (MAX_CORNER_RADIUS - rValue) * startingPoint.y) / MAX_CORNER_RADIUS)
    tPath.addLine(to: tempPoint1)
    
    let midUpPoint = CGPoint(x: 0, y: scaledRect.size.height)
    let uleftClose = CGPoint(x: ((MAX_CORNER_RADIUS - rValue) * midUpPoint.x + rValue * uLeftPoint.x) / MAX_CORNER_RADIUS, y: ((MAX_CORNER_RADIUS - rValue) * midUpPoint.y + rValue * uLeftPoint.y) / MAX_CORNER_RADIUS)
    tPath.addQuadCurve(to: uleftClose, controlPoint: uLeftPoint)
    
    let tempPoint2 = CGPoint(x: (rValue * midUpPoint.x + (MAX_CORNER_RADIUS - rValue) * uLeftPoint.x) / MAX_CORNER_RADIUS, y: (rValue * midUpPoint.y + (MAX_CORNER_RADIUS - rValue) * uLeftPoint.y) / MAX_CORNER_RADIUS)
    tPath.addLine(to: tempPoint2)
    
    let startPoint2 = CGPoint(x: ((MAX_CORNER_RADIUS - rValue) * startingPoint.x + rValue * midUpPoint.x) / MAX_CORNER_RADIUS, y: ((MAX_CORNER_RADIUS - rValue) * startingPoint.y + rValue * midUpPoint.y) / MAX_CORNER_RADIUS)
    tPath.addQuadCurve(to: startPoint2, controlPoint: midUpPoint)
    
    let tempPoint3 = CGPoint(x: (rValue * startingPoint.x + (MAX_CORNER_RADIUS - rValue) * midUpPoint.x) / MAX_CORNER_RADIUS, y: (rValue * startingPoint.y + (MAX_CORNER_RADIUS - rValue) * midUpPoint.y) / MAX_CORNER_RADIUS)
    tPath.addLine(to: tempPoint3)
    tPath.addQuadCurve(to: startPoint, controlPoint: startingPoint)
    tPath.close()
    
    tPath.apply(CGAffineTransform(translationX: 6 * (MAX_CORNER_RADIUS - rValue), y: -6 * (MAX_CORNER_RADIUS - rValue)))
    
    shapeLayer.path = tPath.cgPath
    
    return shapeLayer
}

