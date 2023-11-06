//
//  ViewController.swift
//  CustomPlayerView
//
//  Created by BCL Device 8 on 31/10/23.
//

import UIKit
import AVFoundation

class ViewController: UIViewController {

    @IBOutlet weak var containerView: UIView!
    var avplayer = AVPlayer()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        guard let path = Bundle.main.path(forResource: "sample", ofType: "mp4") else { return }
        let pURL = NSURL.fileURL(withPath: path)
        let v = CustomAVPlayerView(frame: containerView.bounds)
        v.videoURL = pURL
        v.playButtonImage = UIImage(named: "playIcon")
        v.pauseButtonImage = UIImage(named: "pauseIcon")
        self.containerView.addSubview(v)
    }

    @IBAction func butonPressed(_ sender: Any) {
        avplayer.play()
    }
    
}

