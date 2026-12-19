import Testing
import Geometria
import TestCommons

struct ProjectivePointNormalPlane3Tests {
    typealias Vector = Vector3D
    typealias Vector2 = Vector2D
    typealias Plane = ProjectivePointNormalPlane3D
    
    @Test
    func pointOnPlane() {
        let sut = Plane(
            point: .init(x: 13, y: 3, z: 17),
            normal: .unitY,
            upAxis: .unitZ,
            rightAxis: .unitX
        )
        
        #expect(sut.pointOnPlane == .init(x: 13, y: 3, z: 17))
    }
    
    @Test
    func changePoint() {
        var sut = Plane(
            point: .init(x: 13, y: 3, z: 17),
            normal: .unitY,
            upAxis: .unitZ,
            rightAxis: .unitX
        )
        
        sut.changePoint(.init(x: 1, y: 2, z: 3))
        
        #expect(sut.point == .init(x: 1, y: 2, z: 3))
        #expect(sut.normal == .unitY)
        #expect(sut.upAxis == .unitZ)
        #expect(sut.rightAxis == .unitX)
    }
    
    @Test
    func changingPoint() {
        let sut = Plane(
            point: .init(x: 13, y: 3, z: 17),
            normal: .unitY,
            upAxis: .unitZ,
            rightAxis: .unitX
        )
        
        let result = sut.changingPoint(.init(x: 1, y: 2, z: 3))
        
        #expect(result.point == .init(x: 1, y: 2, z: 3))
        #expect(result.normal == sut.normal)
        #expect(result.upAxis == sut.upAxis)
        #expect(result.rightAxis == sut.rightAxis)
    }
    
    @Test
    func changeNormal() {
        var sut = Plane(
            point: .init(x: 13, y: 3, z: 17),
            normal: .unitY,
            upAxis: .unitZ,
            rightAxis: .unitX
        )
        
        sut.changeNormal(-.unitZ, upAxis: .unitY)
        
        #expect(sut.point == .init(x: 13, y: 3, z: 17))
        #expect(sut.normal == -.unitZ)
        #expect(sut.upAxis == .unitY)
        #expect(sut.rightAxis == .unitX)
    }
    
    @Test
    func changeNormal_correctsUpAxis() {
        var sut = Plane(
            point: .init(x: 13, y: 3, z: 17),
            normal: .unitY,
            upAxis: .unitZ,
            rightAxis: .unitX
        )
        
        sut.changeNormal(.init(x: 0, y: 1, z: -3), upAxis: .init(x: 0, y: 3, z: 1))
        
        #expect(sut.point == .init(x: 13, y: 3, z: 17))
        #expect(sut.normal == .init(x: 0, y: 0.316227766016838, z: -0.9486832980505139))
        #expect(sut.upAxis == .init(x: 0, y: 0.9486832980505139, z: 0.31622776601683794))
        #expect(sut.rightAxis == .unitX)
    }
    
    @Test
    func changeNormal_lookUpZAxis_correctsRightAxis() {
        var sut = Plane(
            point: .init(x: 13, y: 3, z: 17),
            normal: .unitY,
            upAxis: .unitZ,
            rightAxis: .unitX
        )
        
        sut.changeNormal(.unitZ, upAxis: .unitY)
        
        #expect(sut.point == .init(x: 13, y: 3, z: 17))
        #expect(sut.normal == .unitZ)
        #expect(sut.upAxis == .unitY)
        #expect(sut.rightAxis == -.unitX)
    }
    
    @Test
    func changingNormal() {
        let sut = Plane(
            point: .init(x: 13, y: 3, z: 17),
            normal: .unitY,
            upAxis: .unitZ,
            rightAxis: .unitX
        )
        
        let result = sut.changingNormal(-.unitZ, upAxis: .unitY)
        
        #expect(result.point == sut.point)
        #expect(result.normal == -.unitZ)
        #expect(result.upAxis == .unitY)
        #expect(result.rightAxis == .unitX)
    }
    
    @Test
    func changingNormal_correctsUpAxis() {
        let sut = Plane(
            point: .init(x: 13, y: 3, z: 17),
            normal: .unitY,
            upAxis: .unitZ,
            rightAxis: .unitX
        )
        
        let result = sut.changingNormal(.init(x: 0, y: 1, z: -3), upAxis: .init(x: 0, y: 3, z: 1))
        
        #expect(result.point == sut.point)
        #expect(result.normal == .init(x: 0, y: 0.316227766016838, z: -0.9486832980505139))
        #expect(result.upAxis == .init(x: 0, y: 0.9486832980505139, z: 0.31622776601683794))
        #expect(result.rightAxis == .unitX)
    }
    
    @Test
    func makeCorrectedPlane_skewed_correctsUpAxis() {
        let sut = Plane
            .makeCorrectedPlane(
                point: .init(x: 13.0, y: 3.0, z: 17.0),
                normal: .init(x: 0.0, y: 5, z: -0.3),
                upAxis: .unitZ
            )
        
        #expect(sut.upAxis == .init(x: 0.0, y: 0.05989229072794671, z: 0.9982048454657786))
    }
    
    @Test
    func asPointNormalPlane() {
        let sut = Plane(
            point: .init(x: 13, y: 3, z: 17),
            normal: .unitY,
            upAxis: .unitZ,
            rightAxis: .unitX
        )
        
        let result = sut.asPointNormalPlane
        
        #expect(result.point == sut.point)
        #expect(result.normal == sut.normal)
    }
}

// MARK: ProjectiveSpace Conformance

extension ProjectivePointNormalPlane3Tests {
    @Test
    func projectLineIntersection_line() {
        let sut = Plane(
            point: .init(x: 13, y: 3, z: 17),
            normal: .unitY,
            upAxis: .unitZ,
            rightAxis: .unitX
        )
        let line = Line3D(a: .zero, b: .one)
        
        let result = sut.projectLineIntersection(line)
        
        #expect(result == .init(x: -10.0, y: -14.0))
    }
    
    @Test
    func projectLineIntersection_line_parallelLine_returnsNil() {
        let sut = Plane(
            point: .init(x: 13, y: 3, z: 17),
            normal: .unitY,
            upAxis: .unitZ,
            rightAxis: .unitX
        )
        let line = Line3D(a: .zero, b: .unitZ)
        
        let result = sut.projectLineIntersection(line)
        
        #expect(result == nil)
    }
    
    @Test
    func projectLineIntersection_ray_beforeStart_returnsNil() {
        let sut = Plane(
            point: .init(x: 13, y: 3, z: 17),
            normal: .unitY,
            upAxis: .unitZ,
            rightAxis: .unitX
        )
        let line = Ray3D(start: sut.point + .unitY, b: sut.point + .unitY * 2)
        
        let result = sut.projectLineIntersection(line)
        
        #expect(result == nil)
    }
    
    @Test
    func projectLineIntersection_lineSegment_afterEnd_returnsNil() {
        let sut = Plane(
            point: .init(x: 13, y: 3, z: 17),
            normal: .unitY,
            upAxis: .unitZ,
            rightAxis: .unitX
        )
        let line = LineSegment3D(start: sut.point - .unitY * 2, end: sut.point - .unitY)
        
        let result = sut.projectLineIntersection(line)
        
        #expect(result == nil)
    }
    
    @Test
    func project2D() {
        let sut = Plane(
            point: .init(x: 13, y: 3, z: 17),
            normal: .unitY,
            upAxis: .unitZ,
            rightAxis: .unitX
        )
        let vec = Vector(x: 11, y: 12, z: 23)
        
        #expect(sut.project2D(vec) == .init(x: -2, y: 6.0))
    }
    
    @Test
    func project2D_skewed() {
        let sut = Plane
            .makeCorrectedPlane(
                point: .init(x: 13.0, y: 3.0, z: 17.0),
                normal: .init(x: 0.0, y: 5, z: -0.3),
                upAxis: .unitZ
            )
        let vec = Vector(x: 11, y: 12, z: 23)
        
        #expect(sut.project2D(vec) == .init(x: -2, y: 6.528259689346192))
    }
    
    @Test
    func attemptProject() {
        let sut = Plane(
            point: .init(x: 13, y: 3, z: 17),
            normal: .unitY,
            upAxis: .unitZ,
            rightAxis: .unitX
        )
        let vec = Vector(x: 11, y: 12, z: 23)
        
        #expect(sut.attemptProjection(vec) == .init(x: -2, y: 6.0))
    }
    
    @Test
    func attemptProject_skewed() {
        let sut = Plane
            .makeCorrectedPlane(
                point: .init(x: 13.0, y: 3.0, z: 17.0),
                normal: .init(x: 0.0, y: 5, z: -0.3),
                upAxis: .unitZ
            )
        let vec = Vector(x: 11, y: 12, z: 23)
        
        #expect(sut.attemptProjection(vec) == .init(x: -2, y: 6.528259689346192))
    }
    
    @Test
    func projectOut() {
        let sut = Plane(
            point: .init(x: 13, y: 3, z: 17),
            normal: .unitY,
            upAxis: .unitZ,
            rightAxis: .unitX
        )
        let coord = Vector2(x: 2, y: 7)
        
        #expect(sut.projectOut(coord) == .init(x: 15, y: 3, z: 24))
    }
    
    @Test
    func projectOut_skewed() {
        let sut = Plane
            .makeCorrectedPlane(
                point: .init(x: 13.0, y: 3.0, z: 17.0),
                normal: .init(x: 0.0, y: 5, z: -0.3),
                upAxis: .unitZ
            )
        let coord = Vector2(x: 2, y: 7)
        
        #expect(sut.projectOut(coord) == .init(x: 15, y: 3.419246035095627, z: 23.98743391826045))
    }
}
