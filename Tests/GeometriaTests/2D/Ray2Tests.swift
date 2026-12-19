import Testing
import Geometria
import TestCommons

struct Ray2Tests {
    typealias Ray = Ray2D
    
    @Test
    func initWithCoordinates() {
        let sut = Ray(x: 1, y: 2, dx: 3, dy: 5)
        
        #expect(sut.start.x == 1)
        #expect(sut.start.y == 2)
        #expect(sut.b.x == 4)
        #expect(sut.b.y == 7)
    }
}
