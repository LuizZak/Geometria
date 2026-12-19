import Testing
import Geometria
import TestCommons

struct Line2Tests {
    typealias Line = Line2D
    
    @Test
    func initWithCoordinates() {
        let sut = Line(x1: 1, y1: 2, x2: 3, y2: 5)
        
        #expect(sut.a.x == 1)
        #expect(sut.a.y == 2)
        #expect(sut.b.x == 3)
        #expect(sut.b.y == 5)
    }
}
