import Testing
import Geometria
import TestCommons

struct Ray3Tests {
    typealias Ray = Ray3D

    @Test
    func initWithCoordinates() {
        let sut = Ray(x1: 1, y1: 2, z1: 3, x2: 7, y2: 11, z2: 13)

        #expect(sut.start.x == 1)
        #expect(sut.start.y == 2)
        #expect(sut.start.z == 3)
        #expect(sut.b.x == 7)
        #expect(sut.b.y == 11)
        #expect(sut.b.z == 13)
    }
    
    @Test
    func initWithPositionDirection() {
        let sut = Ray(x: 1, y: 2, z: 3, dx: 7, dy: 11, dz: 13)
        
        #expect(sut.start.x == 1)
        #expect(sut.start.y == 2)
        #expect(sut.start.z == 3)
        #expect(sut.b.x == 8)
        #expect(sut.b.y == 13)
        #expect(sut.b.z == 16)
    }
    
    @Test
    func make2DLine() {
        let result =
        Ray.make2DLine(
            .init(x: 1, y: 2),
            .init(x: 3, y: 5)
        )
        
        #expect(result.start == .init(x: 1, y: 2))
        #expect(result.b == .init(x: 3, y: 5))
        #expect(result.category == .ray)
    }
}
