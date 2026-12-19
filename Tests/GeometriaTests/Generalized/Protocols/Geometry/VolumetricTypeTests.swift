import Testing
import Geometria
import TestCommons

struct VolumetricTypeTests {
    @Test
    func containsXY() {
        let sut = TestVolumetricType<Vector2D>()
        
        #expect(sut.contains(x: 1, y: 2))
        
        #expect(sut.queriedPoint == .init(x: 1, y: 2))
    }
    
    @Test
    func containsXYZ() {
        let sut = TestVolumetricType<Vector3D>()
        
        #expect(sut.contains(x: 1, y: 2, z: 3))
        
        #expect(sut.queriedPoint == .init(x: 1, y: 2, z: 3))
    }
}

private class TestVolumetricType<Vector: VectorComparable>: VolumetricType {
    var queriedPoint: Vector?
    
    func contains(_ vector: Vector) -> Bool {
        queriedPoint = vector
        return true
    }
}
