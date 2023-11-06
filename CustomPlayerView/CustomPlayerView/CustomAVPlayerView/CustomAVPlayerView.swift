//
//  CustomAVPlayerView.swift
//  CustomPlayerView
//
//  Created by BCL Device 8 on 31/10/23.
//

import UIKit
import AVFoundation

class CustomAVPlayerView: UIView {
    
    @IBOutlet weak var playerContainerView: UIView!
    @IBOutlet weak var overlayView: UIView!
    @IBOutlet weak var btnImageView: UIImageView!
    @IBOutlet weak var btnWidthConstraints: NSLayoutConstraint!
    @IBOutlet weak var btnContainerView: UIView!
    
    var playButtonImage:UIImage?{
        didSet{
            updateButtonImages()
        }
    }
    var pauseButtonImage:UIImage?{
        didSet{
            updateButtonImages()
        }
    }
    var videoURL:URL?{
        didSet{
            setUpVideoPlayer()
        }
    }
    private var avplayer = AVPlayer()
    private var playerLayer = AVPlayerLayer()
    private var isPlaying:Bool = false
    private var controlShown = true
    private var skipDissolveAnimation = false
    private var overlayStartDelay = 3.0
    private var btnAppearDuration = 0.2
    private var overlayAppearDuration = 1.0
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        commonInit()
    }
    
    private func setUpVideoPlayer(){
        guard let vURL = videoURL else { return }
        avplayer = AVPlayer(url: vURL)
        playerLayer = AVPlayerLayer(player: avplayer)
        playerLayer.frame = bounds
        playerLayer.videoGravity = AVLayerVideoGravity.resizeAspectFill
        playerContainerView.layer.addSublayer(playerLayer)
        addPlayerObserver()
    }
    
    private func updateButtonImages(){
        btnImageView.image = playButtonImage
    }
    
    private func commonInit(){
        if let viewsToLoad = Bundle.main.loadNibNamed("CustomAVPlayerView", owner: self){
            if let contentView = viewsToLoad.first as? UIView{
                contentView.frame = bounds
                contentView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
                self.addSubview(contentView)
            }
        }
        layoutIfNeeded()
        overlayView.alpha = 0.4
        btnImageView.image = playButtonImage
        btnWidthConstraints.constant = min(frame.width, frame.height)/3.0
        //        btnContainerView.layer.cornerRadius = btnContainerView.bounds.width/2.0
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapGesture(gesture:)))
        playerContainerView.addGestureRecognizer(tapGesture)
    }
    
    private func addPlayerObserver(){
        NotificationCenter.default
            .addObserver(self,
                         selector: #selector(playerDidFinishPlaying),
                         name: .AVPlayerItemDidPlayToEndTime,
                         object: avplayer.currentItem
            )
    }
    
    @objc func playerDidFinishPlaying(){
        avplayer.seek(to: .zero)
        isPlaying = false
        btnImageView.image = playButtonImage
        UIView.animate(withDuration: btnAppearDuration, delay: 0.0) {
            self.showControllBtns()
        } completion: { isCompleted in
            if isCompleted{
                self.controlShown = true
            }
        }
    }
    
    @objc func handleTapGesture(gesture:UITapGestureRecognizer){
        if !controlShown{
            UIView.animate(withDuration: btnAppearDuration, delay: 0.0) {
                self.showControllBtns()
            }completion: { showCompleted in
                if showCompleted{
                    self.controlShown = true
                    UIView.animate(withDuration: self.overlayAppearDuration,
                                   delay: self.overlayStartDelay) {
                        if !self.skipDissolveAnimation{
                            self.hideControllBtns()
                            self.controlShown = false
                        }
                        else{
                            self.skipDissolveAnimation = false
                        }
                    }
                }
            }
        }
        else{
            if insidePlayerView(gesture: gesture){
                handlePlayPause()
            }
            else{
                if !isPlaying{
                    UIView.animate(withDuration: self.btnAppearDuration, delay: 0.0) {
                        self.showControllBtns()
                    } completion: { isCompleted in
                        if isCompleted{
                            self.controlShown = true
                        }
                    }
                }
                else{
//                    UIView.animate(withDuration: btnAppearDuration, delay: 0.0) {
//                        self.showControllBtns()
//                    }completion: { showCompleted in
//                        if showCompleted{
//                            self.controlShown = true
//                            UIView.animate(withDuration: self.overlayAppearDuration,
//                                           delay: self.overlayStartDelay) {
//                                self.hideControllBtns()
//                            } completion: { hideCompleted in
//                                if hideCompleted{
////                                    self.alphaAnimationOngoing = false
//                                    self.controlShown = false
//                                }
//                            }
//                        }
//                    }
                }
            }
        }
    }
    
    private func insidePlayerView(gesture:UITapGestureRecognizer)->Bool{
        let pt = gesture.location(in: playerContainerView)
        let cp = playerContainerView.convert(pt, to: btnContainerView)
        return btnContainerView.bounds.contains(cp)
    }
    
    private func showControllBtns(){
        self.overlayView.alpha = 0.4
        self.btnContainerView.alpha = 1.0
    }
    
    private func hideControllBtns(){
        self.overlayView.alpha = 0.0
        self.btnContainerView.alpha = 0.0
    }
    
    private func handlePlayPause(){
        if isPlaying{
            isPlaying = false
            btnImageView.image = playButtonImage
            avplayer.pause()
            skipDissolveAnimation = true
            UIView.animate(withDuration: btnAppearDuration, delay: 0.0) {
                self.showControllBtns()
            }completion: { isCompleted in
                if isCompleted{
                    self.controlShown = true
                }
            }
        }
        else{
            isPlaying = true
            btnImageView.image = pauseButtonImage
            avplayer.play()
            UIView.animate(withDuration: overlayAppearDuration, delay: overlayStartDelay) {
                self.hideControllBtns()
            } completion: { isCompleted in
                if isCompleted{
                    self.controlShown = false
                }
            }
        }
    }
    
}
