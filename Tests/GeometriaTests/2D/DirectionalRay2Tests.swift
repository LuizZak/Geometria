import Testing
import Geometria
import TestCommons

struct DirectionalRay2Tests {
    typealias DirectionalRay = DirectionalRay2D
    
    @Test
    func initWithCoordinates() {
        let sut = DirectionalRay(x1: 1, y1: 2, x2: 1, y2: -2)
        
        #expect(sut.start.x == 1)
        #expect(sut.start.y == 2)
        #expect(sut.direction.x == 0)
        #expect(sut.direction.y == -1)
    }
    
    @Test
    func initWithCenterDirection() {
        let sut = DirectionalRay(x: 1, y: 2, dx: 3, dy: 5)
        
        #expect(sut.start.x == 1)
        #expect(sut.start.y == 2)
        #expect(sut.direction.x == 0.5144957554275265)
        #expect(sut.direction.y == 0.8574929257125441)
    }
    
    @Test
    func initWithCenterDirection_normalization() {
        #expect(DirectionalRay(x: 1, y: 2, dx: 3, dy: 5).direction == .init(x: 0.5144957554275265, y: 0.8574929257125441))
        #expect(DirectionalRay(x: 1, y: 2, dx: 1, dy: 0).direction == .init(x: 1, y: 0))
        #expect(DirectionalRay(x: 1, y: 2, dx: 0, dy: 1).direction == .init(x: 0, y: 1))
        #expect(DirectionalRay(x: 1, y: 2, dx: -1, dy: 0).direction == .init(x: -1, y: 0))
        #expect(DirectionalRay(x: 1, y: 2, dx: 0, dy: -1).direction == .init(x: 0, y: -1))
    }
    
    @Test
    func angle() {
        #expect(abs(DirectionalRay(x: 1, y: 2, dx: 3, dy: 5).angle - 1.0303768265243125) <= 1e-13)
        #expect(abs(DirectionalRay(x: 1, y: 2, dx: 1, dy: 0).angle - 0) <= 1e-13)
        #expect(abs(DirectionalRay(x: 1, y: 2, dx: 0, dy: 1).angle - .pi / 2) <= 1e-13)
        #expect(abs(DirectionalRay(x: 1, y: 2, dx: -1, dy: 0).angle - .pi) <= 1e-13)
        #expect(abs(DirectionalRay(x: 1, y: 2, dx: 0, dy: -1).angle - -.pi / 2) <= 1e-13)
    }
}
