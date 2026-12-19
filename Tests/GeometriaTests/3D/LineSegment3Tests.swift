import Testing
import Geometria
import TestCommons

struct LineSegment3Tests {
    typealias LineSegment = LineSegment3D
    
    @Test
    func initWithCoordinates() {
        let sut = LineSegment(x1: 1, y1: 2, z1: 3, x2: 5, y2: 7, z2: 11)
        
        #expect(sut.start.x == 1)
        #expect(sut.start.y == 2)
        #expect(sut.start.z == 3)
        #expect(sut.end.x == 5)
        #expect(sut.end.y == 7)
        #expect(sut.end.z == 11)
    }
    
    @Test
    func make2DLine() {
        let result =
        LineSegment.make2DLine(
            .init(x: 1, y: 2),
            .init(x: 3, y: 5)
        )
        
        #expect(result.start == .init(x: 1, y: 2))
        #expect(result.end == .init(x: 3, y: 5))
        #expect(result.category == .lineSegment)
    }
}
