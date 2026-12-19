import Testing
import Geometria
import TestCommons

struct Line2Real_Tests {
    typealias Vector = Vector2D
    typealias Line = Line2<Vector>
    
    @Test
    func angle() {
        let sut = Line(a: .init(x: 1, y: 2), b: .init(x: 3, y: 5))
        
        #expect(abs(sut.angle - 0.982793723247329) <= 1e-13)
    }
}
