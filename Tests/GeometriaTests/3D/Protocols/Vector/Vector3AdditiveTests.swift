import Testing
import Geometria
import TestCommons

struct Vector3AdditiveTests {
    @Test
    func initWithVector2() {
        let v2 = Vector2D(x: 1, y: 2)
        
        let result = Vector3D(v2)
        
        #expect(result.x == 1)
        #expect(result.y == 2)
        #expect(result.z == 0)
    }
}
