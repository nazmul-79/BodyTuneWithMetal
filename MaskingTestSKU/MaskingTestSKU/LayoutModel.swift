//
//  LayoutModel.swift
//  MaskingTestSKU
//
//  Created by BCL Device 8 on 4/6/23.
//

import Foundation

struct CellConfig:Codable{
    let maskName:String
    private let relativeCellSize:String
    private let transformFactor:String
    private let relativeMaskPosition:String
    private let relativeCellPosition:String
    
    func getRelativeCellSize()->CGSize{
        return NSCoder.cgSize(for: relativeCellSize)
    }
    
    func getTranformFactor()->CGPoint{
        return NSCoder.cgPoint(for: transformFactor)
    }
    
    func getRelativeMaskPosition()->CGPoint{
        return NSCoder.cgPoint(for: relativeMaskPosition)
    }
    
    func getRelativeCellPosition()->CGPoint{
        return NSCoder.cgPoint(for: relativeCellPosition)
    }
}

struct LayoutConfig:Codable{
    private let maskSize:String
    let cellConfigs:[CellConfig]
    
    func getMaskSize()->CGSize{
        return NSCoder.cgSize(for: maskSize)
    }
}
