import Testing
import Geometria
import TestCommons

struct Line3Tests {
    typealias Line = Line3D
    
    @Test
    func initWithCoordinates() {
        let sut = Line(x1: 1, y1: 2, z1: 3, x2: 5, y2: 7, z2: 11)
        
        #expect(sut.a.x == 1)
        #expect(sut.a.y == 2)
        #expect(sut.a.z == 3)
        #expect(sut.b.x == 5)
        #expect(sut.b.y == 7)
        #expect(sut.b.z == 11)
    }
    
    @Test
    func make2DLine() {
        let result =
        Line.make2DLine(
            .init(x: 1, y: 2),
            .init(x: 3, y: 5)
        )
        
        #expect(result.a == .init(x: 1, y: 2))
        #expect(result.b == .init(x: 3, y: 5))
        #expect(result.category == .line)
    }
}
