import Testing
import Geometria
import TestCommons

struct Capsule3Tests {
    typealias Capsule = Capsule3D
    
    @Test
    func asCylinder() {
        let sut = Capsule(
            start: .init(x: 1, y: 2, z: 3),
            end: .init(x: 5, y: 7, z: 11),
            radius: 1
        )
        
        let result = sut.asCylinder
        
        #expect(result.start == sut.start)
        #expect(result.end == sut.end)
        #expect(result.radius == sut.radius)
    }
    
    @Test
    func signedDistance_withinBounds() {
        let sut = Capsule(
            start: .zero,
            end: .init(x: 10, y: 10, z: 10),
            radius: 5
        )
        let vector = Vector3D(x: 8, y: 8, z: 8)
        
        let result = sut.signedDistance(to: vector)
        
        #expect(result == -5)
    }
    
    @Test
    func signedDistance_outsideBounds() {
        let sut = Capsule(
            start: .zero,
            end: .init(x: 10, y: 10, z: 10),
            radius: 5
        )
        let vector = Vector3D(x: 10, y: 10, z: 0)
        
        let result = sut.signedDistance(to: vector)
        
        #expect(result == 3.164965809277259)
    }
    
    @Test
    func signedDistance_onEdge() {
        let sut = Capsule(
            start: .zero,
            end: .init(x: 10, y: 0, z: 0),
            radius: 5
        )
        let vector = Vector3D(x: 5, y: 0, z: 5)
        
        let result = sut.signedDistance(to: vector)
        
        #expect(result == 0.0)
    }
}
