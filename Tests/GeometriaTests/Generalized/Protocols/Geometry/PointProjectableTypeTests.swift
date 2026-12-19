import Testing
import Geometria
import TestCommons

struct PointProjectableTypeTests {
    @Test
    func distanceSquaredTo() {
        let sut = TestPointProjective()
        
        #expect(sut.distanceSquared(to: .init(x: 3, y: 4)) == 25)
    }
    
    @Test
    func distanceTo() {
        let sut = TestPointProjective()
        
        #expect(sut.distance(to: .init(x: 3, y: 4)) == 5)
    }
}

private struct TestPointProjective: PointProjectableType {
    typealias Vector = Vector2D
    
    func project(_ vector: Vector2D) -> Vector2D {
        .zero
    }
}
