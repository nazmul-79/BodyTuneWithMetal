//
//  ViewController.swift
//  FontTest
//
//  Created by BCL Device 8 on 17/8/23.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var fontCollectionView: UICollectionView!
    private var fontDataSource:[String] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        for familyName in UIFont.familyNames{
            for fontName in UIFont.fontNames(forFamilyName: familyName){
                fontDataSource.append(fontName)
            }
        }
        fontCollectionView.delegate = self
        fontCollectionView.dataSource = self
    }
}

extension ViewController:UICollectionViewDelegate, UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return fontDataSource.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "FontCollectionViewCell", for: indexPath)
        cell.backgroundColor = .black
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        //
    }
}
