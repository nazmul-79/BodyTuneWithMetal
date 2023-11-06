//
//  ViewController.swift
//  CustomVideoTest
//
//  Created by BCL Device 8 on 23/7/23.
//

import UIKit
import BCFilterLibrary

class ViewController: UIViewController {
    
    @IBOutlet weak var mainImageView: MTIImageView!
    private var context:MTIContext!
  
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let foregroundImagePath = Bundle.main.path(forResource: "sample", ofType: "jpeg"),
           let backgroundImagePath = Bundle.main.path(forResource: "background", ofType: "png")
        {
            let foregroundImageURL = URL(filePath: foregroundImagePath)
            let foregroundImage = MTIImage(contentsOf: foregroundImageURL, isOpaque: true)
            
            let backgroundImageURL = URL(filePath: backgroundImagePath)
            let backgroundImage = MTIImage(contentsOf: backgroundImageURL, isOpaque: true)
            
            let filter = MTIMultilayerCompositingFilter()
            filter.inputBackgroundImage = backgroundImage
            let sz = CGSize(width: foregroundImage!.size.width/backgroundImage!.size.width,
                            height: foregroundImage!.size.height/backgroundImage!.size.height)
            filter.layers = [
                MTILayer(content: foregroundImage!,
                         layoutUnit: .fractionOfBackgroundSize,
                         position: CGPoint(x: 0.5, y: 0.5),
                         size:CGSize(width: 0.66, height: 0.5),
                         rotation: 0,
                         opacity: 1.0,
                         blendMode: .normal)
            ]
            
            mainImageView.image = filter.outputImage
            mainImageView.resizingMode = .aspect
        }
        
    }
}

