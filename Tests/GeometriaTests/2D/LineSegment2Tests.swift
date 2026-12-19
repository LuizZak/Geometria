import Testing
import Geometria
import TestCommons

struct LineSegment2Tests {
    typealias LineSegment = LineSegment2D
    
    @Test
    func initWithCoordinates() {
        let sut = LineSegment(x1: 1, y1: 2, x2: 3, y2: 5)
        
        #expect(sut.start.x == 1)
        #expect(sut.start.y == 2)
        #expect(sut.end.x == 3)
        #expect(sut.end.y == 5)
    }
}
