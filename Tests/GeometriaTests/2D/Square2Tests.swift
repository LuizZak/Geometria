import Testing
import Geometria
import TestCommons

struct Square2Tests {
    typealias Square = Square2D
    
    @Test
    func initWithXYSideLength() {
        let sut = Square(x: 1, y: 2, sideLength: 3)
        
        #expect(sut.location.x == 1)
        #expect(sut.location.y == 2)
        #expect(sut.sideLength == 3)
    }
}
