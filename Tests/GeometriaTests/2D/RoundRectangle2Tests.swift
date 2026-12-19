import Testing
import Geometria
import TestCommons

struct RoundRectangle2Tests {
    typealias RoundRectangle = RoundRectangle2D
    
    @Test
    func initWithRadiusXY() {
        let sut = RoundRectangle(
            rectangle: .init(x: 1, y: 2, width: 3, height: 5),
            radiusX: 7,
            radiusY: 11
        )
        
        #expect(sut.bounds.x == 1)
        #expect(sut.bounds.y == 2)
        #expect(sut.bounds.width == 3)
        #expect(sut.bounds.height == 5)
        #expect(sut.radius.x == 7)
        #expect(sut.radius.y == 11)
    }
}
