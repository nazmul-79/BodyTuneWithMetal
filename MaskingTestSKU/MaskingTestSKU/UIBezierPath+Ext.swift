//
//  UIBezierPath+Ext.swift
//  MaskingTestSKU
//
//  Created by BCL Device 8 on 1/6/23.
//

import UIKit

extension UIBezierPath {
    func addRoundedLine(startPoint: CGPoint, endPoint: CGPoint, cornerRadius: CGFloat) {
        let path = UIBezierPath()
        path.move(to: startPoint)
        path.addLine(to: endPoint)
        appendRoundedPath(path, cornerRadius: cornerRadius)
    }
    
    func addRoundedQuadCurve(startPoint: CGPoint, controlPoint: CGPoint, endPoint: CGPoint, cornerRadius: CGFloat) {
        let path = UIBezierPath()
        path.move(to: startPoint)
        path.addQuadCurve(to: endPoint, controlPoint: controlPoint)
        appendRoundedPath(path, cornerRadius: cornerRadius)
    }
    
    func addRoundedCurve(startPoint: CGPoint, controlPoint1: CGPoint, controlPoint2: CGPoint, endPoint: CGPoint, cornerRadius: CGFloat) {
        let path = UIBezierPath()
        path.move(to: startPoint)
        path.addCurve(to: endPoint, controlPoint1: controlPoint1, controlPoint2: controlPoint2)
        appendRoundedPath(path, cornerRadius: cornerRadius)
    }

    func appendRoundedPath(_ path: UIBezierPath, cornerRadius: CGFloat) {
        let flattenedPath = path.cgPath.copy(strokingWithWidth: 0, lineCap: .butt, lineJoin: .miter, miterLimit: 0)
        let flattenedBezierPath = UIBezierPath(cgPath: flattenedPath)
        
        let length = approximatePathLength(flattenedBezierPath)
        let segments = max(1, Int(length / cornerRadius))
        
        for i in 0..<segments {
            let startT = CGFloat(i) / CGFloat(segments)
            let endT = CGFloat(i + 1) / CGFloat(segments)
            
            let startPoint = pointOnPath(flattenedBezierPath, at: startT)
            let endPoint = pointOnPath(flattenedBezierPath, at: endT)
            
            let controlPoint1 = pointOnPath(flattenedBezierPath, at: startT + 0.3 / CGFloat(segments))
            let controlPoint2 = pointOnPath(flattenedBezierPath, at: startT + 0.7 / CGFloat(segments))
            
            let segmentPath = UIBezierPath()
            segmentPath.move(to: startPoint)
            segmentPath.addCurve(to: endPoint, controlPoint1: controlPoint1, controlPoint2: controlPoint2)
            
            path.append(segmentPath)
        }
    }

    func approximatePathLength(_ path: UIBezierPath) -> CGFloat {
        var length: CGFloat = 0.0
        
        let flattenedPath = path.cgPath.copy(strokingWithWidth: 0, lineCap: .butt, lineJoin: .miter, miterLimit: 0)
        let flattenedBezierPath = UIBezierPath(cgPath: flattenedPath)
        
        var previousPoint: CGPoint?
        
        flattenedBezierPath.cgPath.applyWithBlock { element in
            guard let previous = previousPoint else {
                previousPoint = element.pointee.points[0]
                return
            }
            
            let currentPoint = element.pointee.points[0]
            length += hypot(currentPoint.x - previous.x, currentPoint.y - previous.y)
            
            previousPoint = currentPoint
        }
        
        return length
    }

    func pointOnPath(_ path: UIBezierPath, at t: CGFloat) -> CGPoint {
        var point: CGPoint = .zero
        
        let flattenedPath = path.cgPath.copy(strokingWithWidth: 0, lineCap: .butt, lineJoin: .miter, miterLimit: 0)
        let flattenedBezierPath = UIBezierPath(cgPath: flattenedPath)
        
        flattenedBezierPath.cgPath.applyWithBlock { element in
            let points = element.pointee.points
            
            if element.pointee.type == .moveToPoint || element.pointee.type == .addLineToPoint {
                point = points[0]
            } else if element.pointee.type == .addQuadCurveToPoint {
                let controlPoint = points[0]
                let endPoint = points[1]
                point = quadraticBezierPoint(startPoint: point, controlPoint: controlPoint, endPoint: endPoint, t: t)
            } else if element.pointee.type == .addCurveToPoint {
                let controlPoint1 = points[0]
                let controlPoint2 = points[1]
                let endPoint = points[2]
                point = cubicBezierPoint(startPoint: point, controlPoint1: controlPoint1, controlPoint2: controlPoint2, endPoint: endPoint, t: t)
            }
        }
        
        return point
    }

    func quadraticBezierPoint(startPoint: CGPoint, controlPoint: CGPoint, endPoint: CGPoint, t: CGFloat) -> CGPoint {
        let u = 1 - t
        let tt = t * t
        let uu = u * u
        
        let x = uu * startPoint.x + 2 * u * t * controlPoint.x + tt * endPoint.x
        let y = uu * startPoint.y + 2 * u * t * controlPoint.y + tt * endPoint.y
        
        return CGPoint(x: x, y: y)
    }

    func cubicBezierPoint(startPoint: CGPoint, controlPoint1: CGPoint, controlPoint2: CGPoint, endPoint: CGPoint, t: CGFloat) -> CGPoint {
        let u = 1 - t
        let uu = u * u
        let tt = t * t
        let uuu = uu * u
        let ttt = tt * t
        
        let x = uuu * startPoint.x + 3 * uu * t * controlPoint1.x + 3 * u * tt * controlPoint2.x + ttt * endPoint.x
        let y = uuu * startPoint.y + 3 * uu * t * controlPoint1.y + 3 * u * tt * controlPoint2.y + ttt * endPoint.y
        
        return CGPoint(x: x, y: y)
    }
}

