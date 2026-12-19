import Testing
import Geometria
import TestCommons

struct NCapsuleTests {
    typealias Stadium = NCapsule<Vector2D>
    typealias Capsule = NCapsule<Vector3D>
    
    @Test
    func asLine() {
        let sut = Stadium(
            start: .init(x: 1, y: 2),
            end: .init(x: 3, y: 5),
            radius: 1
        )
        
        let result = sut.asLineSegment
        
        #expect(result.start == .init(x: 1, y: 2))
        #expect(result.end == .init(x: 3, y: 5))
    }
    
    @Test
    func isValid() {
        let sut = Stadium(
            start: .init(x: 1, y: 2),
            end: .init(x: 1, y: 3),
            radius: 1
        )
        
        #expect(sut.isValid)
    }
    
    @Test
    func isValid_zeroLengthStadium_returnsTrue() {
        let sut = Stadium(
            start: .init(x: 1, y: 2),
            end: .init(x: 1, y: 2),
            radius: 1
        )
        
        #expect(sut.isValid)
    }
    
    @Test
    func isValid_zeroRadiusStadium_returnsFalse() {
        let sut = Stadium(
            start: .init(x: 1, y: 2),
            end: .init(x: 1, y: 2),
            radius: 0
        )
        
        #expect(!sut.isValid)
    }
    
    @Test
    func isValid_negativeRadiusStadium_returnsFalse() {
        let sut = Stadium(
            start: .init(x: 1, y: 2),
            end: .init(x: 1, y: 2),
            radius: -4
        )
        
        #expect(!sut.isValid)
    }
    
    @Test
    func startAsSphere() {
        let sut = Stadium(
            start: .init(x: 1, y: 2),
            end: .init(x: 29, y: 31),
            radius: 5
        )
        
        let result = sut.startAsSphere
        
        #expect(result.center == .init(x: 1, y: 2))
        #expect(result.radius == 5)
    }
    
    @Test
    func endAsSphere() {
        let sut = Stadium(
            start: .init(x: 1, y: 2),
            end: .init(x: 29, y: 31),
            radius: 5
        )
        
        let result = sut.endAsSphere
        
        #expect(result.center == .init(x: 29, y: 31))
        #expect(result.radius == 5)
    }
}

// MARK: BoundableType Conformance

extension NCapsuleTests {
    @Test
    func bounds_zeroLength_returnsRadiusBounds() {
        let sut = Stadium(
            start: .one,
            end: .one,
            radius: 3
        )
        
        let result = sut.bounds
        
        #expect(result.minimum == .init(x: -2, y: -2))
        #expect(result.maximum == .init(x: 4, y: 4))
    }
    
    @Test
    func bounds_unitLengthStadium() {
        let sut = Stadium(
            start: .zero,
            end: .unitY,
            radius: 1
        )
        
        let result = sut.bounds
        
        #expect(result.minimum == .init(x: -1, y: -1))
        #expect(result.maximum == .init(x: 1, y: 2))
    }
    
    @Test
    func bounds_verticalStadium() {
        let sut = Stadium(
            start: .zero,
            end: .unitY * 20,
            radius: 3
        )
        
        let result = sut.bounds
        
        #expect(result.minimum == .init(x: -3, y: -3))
        #expect(result.maximum == .init(x: 3, y: 23))
    }
    
    @Test
    func bounds_skewedStadium() {
        let sut = Stadium(
            start: .init(x: -2, y: 0),
            end: .init(x: 3, y: 5),
            radius: 4
        )
        
        let result = sut.bounds
        
        #expect(result.minimum == .init(x: -6.0, y: -4.0))
        #expect(result.maximum == .init(x: 7.0, y: 9.0))
    }
}

// MARK: VolumetricType Conformance

extension NCapsuleTests {
    @Test
    func contains_withinLineProjection_returnsTrue() {
        let sut = Stadium(
            start: .init(x: 13, y: 17),
            end: .init(x: 13, y: 29),
            radius: 3
        )
        
        #expect(sut.contains(x: 12, y: 20))
        #expect(sut.contains(x: 14, y: 20))
    }
    
    @Test
    func contains_outOfBounds_returnsFalse() {
        let sut = Stadium(
            start: .init(x: 13, y: 17),
            end: .init(x: 13, y: 29),
            radius: 3
        )
        
        #expect(!sut.contains(.init(x: 9, y: 20)))
        #expect(!sut.contains(.init(x: 17, y: 20)))
        #expect(!sut.contains(.init(x: 13, y: 13)))
        #expect(!sut.contains(.init(x: 13, y: 33)))
    }
    
    @Test
    func contains_withinLineDistanceAtEnds_returnsTrue() {
        let sut = Stadium(
            start: .init(x: 13, y: 17),
            end: .init(x: 13, y: 29),
            radius: 3
        )
        
        #expect(sut.contains(x: 12, y: 16))
        #expect(sut.contains(x: 14, y: 30))
    }
    
    @Test
    func contains_equalStartEnd_withinLineProjection_returnsTrue() {
        let sut = Stadium(
            start: .init(x: 13, y: 17),
            end: .init(x: 13, y: 17),
            radius: 3
        )
        
        #expect(sut.contains(x: 12, y: 17))
        #expect(sut.contains(x: 14, y: 17))
    }
    
    @Test
    func contains_equalStartEnd_outOfBounds_returnsFalse() {
        let sut = Stadium(
            start: .init(x: 13, y: 17),
            end: .init(x: 13, y: 17),
            radius: 3
        )
        
        #expect(!sut.contains(.init(x: 9, y: 20)))
        #expect(!sut.contains(.init(x: 17, y: 20)))
        #expect(!sut.contains(.init(x: 13, y: 13)))
        #expect(!sut.contains(.init(x: 13, y: 33)))
    }
    
    @Test
    func contains_equalStartEnd_withinLineDistanceAtEnds_returnsTrue() {
        let sut = Stadium(
            start: .init(x: 13, y: 17),
            end: .init(x: 13, y: 17),
            radius: 3
        )
        
        #expect(sut.contains(x: 12, y: 16))
        #expect(sut.contains(x: 14, y: 18))
    }
}

// MARK: PointProjectableType

extension NCapsuleTests {
    @Test
    func project_withinCapsule_closerToLineSegment() {
        let sut = Capsule(
            start: .init(x: 0, y: 0, z: 0),
            end: .init(x: 0, y: 0, z: 50),
            radius: 5
        )
        let point = Vector3D(x: 3, y: 2, z: 25)
        
        let result = sut.project(point)
        
        #expect(result == .init(x: 4.160251471689219, y: 2.773500981126146, z: 25.0))
    }
    
    @Test
    func project_withinCapsule_withinStartSphere() {
        let sut = Capsule(
            start: .init(x: 0, y: 0, z: 0),
            end: .init(x: 0, y: 0, z: 50),
            radius: 5
        )
        let point = Vector3D(x: 3, y: 2, z: -3)
        
        let result = sut.project(point)
        
        #expect(result == .init(x: 3.1980107453341566, y: 2.132007163556104, z: -3.1980107453341566))
    }
    
    @Test
    func project_withinCapsule_withinEndSphere() {
        let sut = Capsule(
            start: .init(x: 0, y: 0, z: 0),
            end: .init(x: 0, y: 0, z: 50),
            radius: 5
        )
        let point = Vector3D(x: 3, y: 2, z: 53)
        
        let result = sut.project(point)
        
        #expect(result == .init(x: 3.1980107453341566, y: 2.132007163556104, z: 53.19801074533416))
    }
    
    @Test
    func project_withinCapsule_onLine() {
        let sut = Capsule(
            start: .init(x: 0, y: 0, z: 0),
            end: .init(x: 0, y: 0, z: 50),
            radius: 5
        )
        let point = Vector3D(x: 0, y: 0, z: 25)
        
        let result = sut.project(point)
        
        #expect(result == .init(x: -1.886751345948129, y: -1.886751345948129, z: 23.11324865405187))
    }
    
    @Test
    func project_onEdge_withinLineSegment() {
        let sut = Capsule(
            start: .init(x: 0, y: 0, z: 0),
            end: .init(x: 0, y: 0, z: 50),
            radius: 5
        )
        let point = Vector3D(x: 5, y: 0, z: 25)
        
        let result = sut.project(point)
        
        #expect(result == .init(x: 5, y: 0, z: 25))
    }
    
    @Test
    func project_onEdge_onStartSphere() {
        let sut = Capsule(
            start: .init(x: 0, y: 0, z: 0),
            end: .init(x: 0, y: 0, z: 50),
            radius: 5
        )
        let point = Vector3D(x: 1, y: 1, z: -1)
        
        let result = sut.project(point)
        
        #expect(result == .init(x: 2.886751345948129, y: 2.886751345948129, z: -2.886751345948129))
    }
    
    @Test
    func project_onEdge_onEndSphere() {
        let sut = Capsule(
            start: .init(x: 0, y: 0, z: 0),
            end: .init(x: 0, y: 0, z: 50),
            radius: 5
        )
        let point = Vector3D(x: 1, y: 1, z: 51)
        
        let result = sut.project(point)
        
        #expect(result == .init(x: 2.886751345948129, y: 2.886751345948129, z: 52.88675134594813))
    }
    
    @Test
    func project_outOfBounds_closerToLineSegment() {
        let sut = Capsule(
            start: .init(x: 0, y: 0, z: 0),
            end: .init(x: 0, y: 0, z: 50),
            radius: 5
        )
        let point = Vector3D(x: 10, y: 10, z: 25)
        
        let result = sut.project(point)
        
        #expect(result == .init(x: 3.5355339059327373, y: 3.5355339059327373, z: 25.0))
    }
    
    @Test
    func project_outOfBounds_closerToStartSphere() {
        let sut = Capsule(
            start: .init(x: 0, y: 0, z: 0),
            end: .init(x: 0, y: 0, z: 50),
            radius: 5
        )
        let point = Vector3D(x: 5, y: 5, z: -4)
        
        let result = sut.project(point)
        
        #expect(result == .init(x: 3.077287274483318, y: 3.077287274483318, z: -2.4618298195866544))
    }
    
    @Test
    func project_outOfBounds_closerToEndSphere() {
        let sut = Capsule(
            start: .init(x: 0, y: 0, z: 0),
            end: .init(x: 0, y: 0, z: 50),
            radius: 5
        )
        let point = Vector3D(x: 10, y: 10, z: 52)
        
        let result = sut.project(point)
        
        #expect(result == .init(x: 3.500700210070024, y: 3.500700210070024, z: 50.700140042014006))
    }
}
