import Testing
import Geometria
import TestCommons

struct Cube3Tests {
    typealias Cube = Cube3D
    
    @Test
    func initWithXYSideLength() {
        let sut = Cube(x: 1, y: 2, z: 3, sideLength: 4)
        
        #expect(sut.location.x == 1)
        #expect(sut.location.y == 2)
        #expect(sut.location.z == 3)
        #expect(sut.sideLength == 4)
    }
}
