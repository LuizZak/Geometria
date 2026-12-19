import Testing
import Geometria
import TestCommons

struct LineDivisibleTests {
    typealias Line = Line2D
    typealias Line3 = Line3D
    
    @Test
    func distanceSquaredTo2D() {
        let sut = Line(x1: 0, y1: 0, x2: 1, y2: 1)
        let point = Vector2D(x: 0, y: 1)
        
        #expect(abs(sut.distanceSquared(to: point) - 0.5) <= 1e-15)
    }
    
    @Test
    func distanceSquaredTo2D_pastStart() {
        let sut = Line(x1: 0, y1: 0, x2: 1, y2: 1)
        let point = Vector2D(x: -1, y: 0)
        
        #expect(abs(sut.distanceSquared(to: point) - 0.5) <= 1e-15)
    }
    
    @Test
    func distanceSquaredTo2D_pastEnd() {
        let sut = Line(x1: 0, y1: 0, x2: 1, y2: 1)
        let point = Vector2D(x: 1, y: 3)
        
        #expect(abs(sut.distanceSquared(to: point) - 2) <= 1e-15)
    }
    
    @Test
    func distanceSquaredTo3D() {
        let sut = Line3(x1: 0, y1: 0, z1: 0, x2: 1, y2: 1, z2: 1)
        let point = Vector3D(x: 1, y: 1, z: 0)
        
        #expect(abs(sut.distanceSquared(to: point) - 0.6666666666666667) <= 1e-15)
    }
}
