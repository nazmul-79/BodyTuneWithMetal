//
//  MyQueue.swift
//  MaskingTestSKU
//
//  Created by BCL Device 8 on 18/6/23.
//

import Foundation

class MyQueue{
    private var queueSize:Int = 0
    private var points:[CGPoint] = []
    
    init(size:Int) {
        queueSize = size
    }
    
    func pushBack(point:CGPoint){
        points.append(point)
        let currCnt = size()
        var rm = currCnt - queueSize
        while rm > 0{
            points.remove(at: 0)
            rm -= 1
        }
    }
    
    func front()->CGPoint?{
        return points.first
    }
    
    func pop()->CGPoint?{
        let pt = points.first
        if points.count > 0{
            points.remove(at: 0)
        }
        return pt
    }
    
    func size()->Int{
        return points.count
    }
    
    func getPoints()->[CGPoint]{
        return points
    }
}
