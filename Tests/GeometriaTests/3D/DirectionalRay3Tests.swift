import Testing
import Geometria
import TestCommons

struct DirectionalRay3Tests {
    typealias DirectionalRay = DirectionalRay3D
    
    @Test
    func initWithCoordinates() {
        let sut = DirectionalRay(x1: 1, y1: 2, z1: 3, x2: 7, y2: 11, z2: 13)
        
        #expect(sut.start.x == 1)
        #expect(sut.start.y == 2)
        #expect(sut.start.z == 3)
        #expect(sut.b.x == 1.4073065399812785)
        #expect(sut.b.y == 2.610959809971918)
        #expect(sut.b.z == 3.6788442333021307)
    }

    @Test
    func initWithPositionDirection() {
        let sut = DirectionalRay(x: 1, y: 2, z: 3, dx: 7, dy: 11, dz: 13)

        #expect(sut.start.x == 1)
        #expect(sut.start.y == 2)
        #expect(sut.start.z == 3)
        #expect(sut.b.x == 1.3801878126154978)
        #expect(sut.b.y == 2.5974379912529253)
        #expect(sut.b.z == 3.706063080571639)
    }
    
    @Test
    func make2DLine() {
        let result =
        DirectionalRay.make2DLine(
            .init(x: 1, y: 2),
            .init(x: 3, y: 5)
        )
        
        #expect(result.start == .init(x: 1, y: 2))
        #expect(result.direction == .init(x: 0.5547001962252291, y: 0.8320502943378437))
        #expect(result.category == .ray)
    }
}
