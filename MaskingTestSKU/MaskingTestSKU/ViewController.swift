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
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    override func viewDidAppear(_ animated: Bool) {
        let maskNames = ["mask1", "mask2", "mask3", "mask4"]
        let images = ["image1.jpg", "image2.jpg", "image3.jpg", "image4.jpg"]
        let colors = [UIColor.red, UIColor.blue, UIColor.green, UIColor.purple]
        let transFactor = [CGPoint(x: 0, y: 0),CGPoint(x: 1, y: 0), CGPoint(x: 0, y: 1), CGPoint(x: 1, y: 1)]
        let sz = CGSizeMake(100.0, 100.0)
        let maskSize = CGSizeMake(100.0, 100.0)
        for (ii, name) in maskNames.enumerated(){
//            let childView = UIImageView()
            let childView = UIImageView(image: UIImage(named: images[ii]))
            childView.frame = tempView.bounds
            childView.backgroundColor = colors[ii]
            tempView.addSubview(childView)
            setMaskInView(maskName: name, view: childView, maskSize: maskSize, initSize: sz, factor: transFactor[ii])
        }
    }
    
    func setMaskInView(maskName:String, view:UIImageView,
                       maskSize:CGSize, initSize:CGSize,
                       factor:CGPoint){
        let svgURL = Bundle.main.url(forResource: maskName, withExtension: "svg")!
        let paths = SVGBezierPath.pathsFromSVG(at: svgURL)
        for path in paths {
            let shapeLayer = CAShapeLayer()
            shapeLayer.frame = view.bounds
            let transform = CGAffineTransform(scaleX:view.bounds.width/maskSize.width,
                                              y: view.bounds.height/maskSize.height)
            path.apply(transform)
            let tran = view.bounds.width * ((maskSize.width - initSize.width)/initSize.width)
            let newPath = shiftPath(path.cgPath, by: CGVectorMake(tran*factor.x, tran*factor.y))
            shapeLayer.path = newPath
            shapeLayer.fillColor = UIColor.gray.cgColor
            view.layer.mask = shapeLayer
        }
    }
    
    @IBAction func sliderValueChanged(_ sender: UISlider) {
        let maskNames = ["mask1", "mask2", "mask3", "mask4"]
        let sz = CGSizeMake(100.0, 100.0)
        let maskSize = CGSizeMake(100.0+CGFloat(sender.value), 100.0+CGFloat(sender.value))
        let transFactor = [CGPoint(x: 0, y: 0),CGPoint(x: 1, y: 0), CGPoint(x: 0, y: 1), CGPoint(x: 1, y: 1)]
        for (index, view) in self.tempView.subviews.enumerated(){
            setMaskInView(maskName: maskNames[index],
                          view: view as! UIImageView,
                          maskSize: maskSize,
                          initSize: sz,
                          factor: transFactor[index])
        }
    }
    func shiftPath(_ path: CGPath, by translation: CGVector) -> CGPath {
        let transformedPath = CGMutablePath()
        let transform = CGAffineTransform(translationX: translation.dx, y: translation.dy)
        transformedPath.addPath(path, transform: transform)
        return transformedPath
    }
}

