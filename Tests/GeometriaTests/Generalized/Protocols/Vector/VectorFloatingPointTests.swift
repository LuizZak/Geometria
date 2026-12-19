import Testing
import Geometria
import TestCommons

struct VectorFloatingPointTests {
    @Test
    func round() {
        let vec = Vector2D(x: 0.5, y: 1.6)

        #expect(Geometria.round(vec) == Vector2D(x: 1, y: 2))
    }

    @Test
    func floor() {
        let vec = Vector2D(x: 0.5, y: 1.6)

        #expect(Geometria.floor(vec) == Vector2D(x: 0, y: 1))
    }

    @Test
    func ceil() {
        let vec = Vector2D(x: 0.5, y: 1.6)

        #expect(vec.ceil() == Vector2D(x: 1, y: 2))
        #expect(Geometria.ceil(vec) == Vector2D(x: 1, y: 2))
    }
}
