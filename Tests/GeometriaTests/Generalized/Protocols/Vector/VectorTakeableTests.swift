import Testing
import Geometria
import TestCommons

struct VectorTakeableTests {

    // MARK: - 2D

    @Test
    func subscript_2D_2D() {
        let sut = Vector2D(x: 1, y: 2)

        #expect(sut[.x, .y] == .init(x: 1, y: 2))
    }

    @Test
    func subscript_2D_3D() {
        let sut = Vector2D(x: 1, y: 2)

        #expect(sut[.x, .y, .x] == .init(x: 1, y: 2, z: 1))
    }

    @Test
    func subscript_2D_4D() {
        let sut = Vector3D(x: 1, y: 2, z: 3)

        #expect(sut[.x, .y, .x, .y] == .init(x: 1, y: 2, z: 1, w: 2))
    }

    // MARK: - 3D

    @Test
    func subscript_3D_2D() {
        let sut = Vector3D(x: 1, y: 2, z: 3)

        #expect(sut[.x, .y] == .init(x: 1, y: 2))
    }

    @Test
    func subscript_3D_3D() {
        let sut = Vector3D(x: 1, y: 2, z: 3)

        #expect(sut[.x, .y, .z] == .init(x: 1, y: 2, z: 3))
    }

    @Test
    func subscript_3D_4D() {
        let sut = Vector3D(x: 1, y: 2, z: 3)

        #expect(sut[.x, .y, .z, .x] == .init(x: 1, y: 2, z: 3, w: 1))
    }

    // MARK: - 3D

    @Test
    func subscript_4D_2D() {
        let sut = Vector4D(x: 1, y: 2, z: 3, w: 5)

        #expect(sut[.x, .y] == .init(x: 1, y: 2))
    }

    @Test
    func subscript_4D_3D() {
        let sut = Vector4D(x: 1, y: 2, z: 3, w: 5)

        #expect(sut[.x, .y, .z] == .init(x: 1, y: 2, z: 3))
    }

    @Test
    func subscript_4D_4D() {
        let sut = Vector4D(x: 1, y: 2, z: 3, w: 5)

        #expect(sut[.x, .y, .z, .w] == .init(x: 1, y: 2, z: 3, w: 5))
    }
}
