//
//  TestViewController.swift
//  MaskingTestSKU
//
//  Created by BCL Device 8 on 18/6/23.
//

import Foundation
import UIKit
import PocketSVG

class TestViewController: UIViewController {
    @IBOutlet weak var containerView: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()
//        let url = Bundle.main.url(forResource: "bg1", withExtension: "svg")!
//        let svgImageView = SVGImageView.init(contentsOf: url)
//        svgImageView.frame = containerView.bounds
//        svgImageView.contentMode = .scaleAspectFill
//        containerView.addSubview(svgImageView)
        let mask = getMaskPath(maskName: "nmask3",
                               bounds: self.containerView.bounds,
                               scaleW: 4.0,
                               scaleH: 4.0,
                               translate: CGVector(dx: 0, dy: 0))
        let maskLayer = CALayer()
        maskLayer.frame = containerView.bounds
        containerView.layer.addSublayer(maskLayer)

        let mshapeLayer = CAShapeLayer()
        mshapeLayer.opacity = 0.5
        mshapeLayer.path = mask.cgPath
        mshapeLayer.frame =  mask.bounds
        maskLayer.addSublayer(mshapeLayer)
        mshapeLayer.position = CGPoint(x: maskLayer.bounds.width/2.0,
                                      y: maskLayer.bounds.height/2.0)

        let rmask = UIBezierPath(roundedPath: mask.cgPath, cornerRadius: 10)
        let shapeLayer = CAShapeLayer()
        shapeLayer.path = rmask.cgPath
        shapeLayer.frame =  rmask.bounds
        maskLayer.addSublayer(shapeLayer)
        shapeLayer.position = CGPoint(x: maskLayer.bounds.width/2.0,
                                      y: maskLayer.bounds.height/2.0)

        let path1 = createCurvedPath(point1: CGPoint(x: 0, y: 0), point2: CGPoint(x: 100, y: 100))

        let path2 = createCurvedPathBetweenPoints(startPoint: CGPoint(x: 100, y: 100),
                                                  endPoint: CGPoint(x: 0, y: 0),
                                                  curveHeight: 0)
        let path = UIBezierPath()
        path.append(path1)
//        path.append(path2)
        let layer = CAShapeLayer()
        layer.path = path.cgPath
        layer.bounds = path.bounds
        let sx = self.containerView.layer.frame.size
        layer.position = CGPoint(x: sx.width/2.0, y: sx.height/2.0)
        self.containerView.layer.addSublayer(layer)
    }

    func createCurvedPath(point1: CGPoint, point2: CGPoint) -> UIBezierPath {
        let path = UIBezierPath()
        path.move(to: point1)
        
        let distance = point1.distance(to: point2)  // Calculate the distance between the points
        
        // Calculate the control points based on the distance and angle between the points
        let controlPointOffset = distance * 0.2  // Adjust this value to control the curve's smoothness
        
        let angle = point1.angle(to: point2)  // Calculate the angle between the points
        let controlPoint1 = CGPoint(x: point1.x + controlPointOffset * cos(angle), y: point1.y + controlPointOffset * sin(angle))
        let controlPoint2 = CGPoint(x: point2.x - controlPointOffset * cos(angle), y: point2.y - controlPointOffset * sin(angle))
        
        path.addCurve(to: point2, controlPoint1: controlPoint1, controlPoint2: controlPoint2)
        
        return path
    }

    
    func createCurvedPathBetweenPoints(startPoint: CGPoint, endPoint: CGPoint, curveHeight: CGFloat) -> UIBezierPath {
        let path = UIBezierPath()
        path.move(to: startPoint)
        
        // Calculate the control point
        let controlPoint = CGPoint(x: (startPoint.x + endPoint.x), y: -startPoint.x)
        
        // Add the curve to the path
        path.addQuadCurve(to: endPoint, controlPoint: controlPoint)
        
        return path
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
    
    func roundCorners(of path: UIBezierPath, cornerRadius: CGFloat) -> UIBezierPath {
        let roundedPath = UIBezierPath()
        roundedPath.move(to: path.currentPoint)
        
        let points = path.cgPath.getPathElementsPoints()
        let pointCount = points.count
        
        for i in 0..<pointCount {
            let currentPoint = points[i]
            var nextPoint: CGPoint!
            
            if i < pointCount - 1 {
                nextPoint = points[i + 1]
            } else {
                nextPoint = points[0]
            }
            
            roundedPath.addLine(to: currentPoint)
            
            if shouldRoundCorner(currentPoint: currentPoint, nextPoint: nextPoint, cornerRadius: cornerRadius) {
                let controlPoint1 = CGPoint(x: currentPoint.x + cornerRadius, y: currentPoint.y)
                let controlPoint2 = CGPoint(x: nextPoint.x, y: nextPoint.y - cornerRadius)
                roundedPath.addCurve(to: nextPoint, controlPoint1: controlPoint1, controlPoint2: controlPoint2)
            }
        }
        
        roundedPath.close()
        return roundedPath
    }

    func shouldRoundCorner(currentPoint: CGPoint, nextPoint: CGPoint, cornerRadius: CGFloat) -> Bool {
        let distance = CGPoint.distance(from: currentPoint, to: nextPoint)
        return distance >= cornerRadius
    }
}

extension UIBezierPath {
    convenience init(roundedPath path: CGPath, cornerRadius: CGFloat) {
        self.init()
        
        let roundedPath = CGMutablePath()
        let queue = MyQueue(size: 3)
        
        
        path.applyWithBlock { element in
            switch element.pointee.type {
            case .moveToPoint:
                let point = element.pointee.points[0]
                roundedPath.move(to: CGPoint(x: point.x, y: point.y))
                queue.pushBack(point: CGPoint(x: point.x, y: point.y))
                print("move to point")
            case .addLineToPoint:
                let point = element.pointee.points[0]
                queue.pushBack(point: CGPoint(x: point.x, y: point.y))
                print("add line to point")
                if queue.size() == 3{
                    let pts = queue.getPoints()
                    let pt1 = pts[0]
                    let pt2 = pts[1]
                    let pt3 = pts[2]
                    let controlPoint1 = CGPoint(x: pt1.x + cornerRadius, y: pt1.y)
                    let controlPoint2 = CGPoint(x: pt3.x, y: pt3.y + cornerRadius)
                    roundedPath.addCurve(to: pt3, control1: controlPoint1, control2: controlPoint2)
                }
            case .closeSubpath:
                roundedPath.closeSubpath()
            default:
                break
            }
        }
        
        self.init(cgPath: roundedPath)
    }
    
    func shouldRoundCorner(currentPoint: CGPoint, nextPoint: CGPoint, cornerRadius: CGFloat) -> Bool {
        let distance = CGPoint.distance(from: currentPoint, to: nextPoint)
        return distance >= cornerRadius
    }
    
    func calculateAngle(p1: CGPoint, p2: CGPoint, p3: CGPoint) -> Double {
        let v1 = CGPoint(x: p1.x - p2.x, y: p1.y - p2.y)
        let v2 = CGPoint(x: p3.x - p2.x, y: p3.y - p2.y)
        
        let dotProduct = v1.x * v2.x + v1.y * v2.y
        let magnitudeProduct = sqrt((v1.x * v1.x + v1.y * v1.y) * (v2.x * v2.x + v2.y * v2.y))
        
        let cosTheta = dotProduct / magnitudeProduct
        let theta = acos(cosTheta)
        
        return theta
    }

    func pointsFormAngle(p1: CGPoint, p2: CGPoint, p3: CGPoint, tolerance: Double = 0.01) -> Bool {
        let angle = calculateAngle(p1: p1, p2: p2, p3: p3)
        let pi = Double.pi
        
        // Check if the angle is within the range (pi - tolerance, pi + tolerance)
        return angle > 0 && angle < 3.14
    }
    
    func calculateRadius(point1: CGPoint, point2: CGPoint, point3: CGPoint) -> CGFloat {
        let distance1 = hypot(point1.x - point2.x, point1.y - point2.y)
        let distance2 = hypot(point3.x - point2.x, point3.y - point2.y)
        return min(distance1, distance2)
    }

    func calculateStartAngle(point1: CGPoint, point2: CGPoint) -> CGFloat {
        let deltaX = point1.x - point2.x
        let deltaY = point1.y - point2.y
        return atan2(deltaY, deltaX)
    }

    func calculateEndAngle(point2: CGPoint, point3: CGPoint) -> CGFloat {
        let deltaX = point3.x - point2.x
        let deltaY = point3.y - point2.y
        return atan2(deltaY, deltaX)
    }
}

extension CGPath {
    func getPathElementsPoints() -> [CGPoint] {
        var points = [CGPoint]()
        self.applyWithBlock { element in
            let point = element.pointee.points[0]
            points.append(CGPoint(x: point.x, y: point.y))
        }
        return points
    }
}

extension CGPoint {
    static func distance(from point1: CGPoint, to point2: CGPoint) -> CGFloat {
        let dx = point2.x - point1.x
        let dy = point2.y - point1.y
        return sqrt(dx*dx + dy*dy)
    }
}


// Helper extension to calculate distance and angle between two points
extension CGPoint {
    func distance(to point: CGPoint) -> CGFloat {
        return hypot(point.x - self.x, point.y - self.y)
    }
    
    func angle(to point: CGPoint) -> CGFloat {
        return atan2(point.y - self.y, point.x - self.x)
    }
}
