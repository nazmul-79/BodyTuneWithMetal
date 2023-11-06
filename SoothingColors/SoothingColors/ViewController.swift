//
//  ViewController.swift
//  SoothingColors
//
//  Created by BCL Device 8 on 29/8/23.
//

import UIKit


class ViewController: UIViewController {
    
    @IBOutlet weak var colorCollectionView: UICollectionView!
    private var dataSource:[ColorData] = []
    let p:[UIColor] = [.black,
                       .white,
                       .systemRed,
                       .systemPink,
                       .systemGreen,
                       .systemBlue,
                       .cyan,
                       .systemCyan,
                       .systemTeal,
                       .systemMint,
                       .systemIndigo,
                       .purple,
                       .systemPurple,
                       .systemOrange,
                       .brown,
                       .systemYellow
                       ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        do {
            dataSource = try loadStructFromPlist(fileName: "SuperColorList",
                                                 fileExtension: "plist")
        } catch{
            print("Error = \(error)")
        }
        
        
        colorCollectionView.register(CollectionHeaderView.self, forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: "headerView")
        test()
    }
    
    func test(){
        for color in p{
            print(color.toHex())
        }
    }

    func loadStructFromPlist<T: Codable>(fileName: String, fileExtension: String) throws -> T {
        guard let plistPath = Bundle.main.path(forResource: fileName, ofType: fileExtension) else {
            fatalError("Unable to find plist file.")
        }
        
        guard let plistData = FileManager.default.contents(atPath: plistPath) else {
            fatalError("Unable to read plist data.")
        }
        
        let decoder = PropertyListDecoder()
        do {
            let myStruct = try decoder.decode(T.self, from: plistData)
            return myStruct
        } catch {
            throw error
        }
    }
    
    
}

extension ViewController:UICollectionViewDelegate, UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return dataSource.count
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        if section == 0{
//            return p.count
//        }
        return dataSource[section].items.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ColorCollectionViewCell", for: indexPath) as! ColorCollectionViewCell
        cell.widthConstraints.constant = (collectionView.frame.width - 10*2 - 4*10)/6.0
        var hex = ""
//        if indexPath.section != 0{
            hex = dataSource[indexPath.section].items[indexPath.row]
            if let color = UIColor(hexString: hex){
                cell.bgColorView.backgroundColor = color
            }
//        }
//        else{
//            cell.bgColorView.backgroundColor = p[indexPath.row]
//        }
        
        cell.layer.cornerRadius = (cell.frame.height/20.0)
        cell.layer.masksToBounds = true
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        if kind == UICollectionView.elementKindSectionHeader {
            let headerView = collectionView.dequeueReusableSupplementaryView(ofKind: kind, withReuseIdentifier: "headerView", for: indexPath) as! CollectionHeaderView
            headerView.titleLabel.text = dataSource[indexPath.section].category
            headerView.titleLabel.textColor = .white
            return headerView
        }
        return UICollectionReusableView()
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForHeaderInSection section: Int) -> CGSize {
        return CGSize(width: collectionView.frame.width, height: 50)
    }
    
}

