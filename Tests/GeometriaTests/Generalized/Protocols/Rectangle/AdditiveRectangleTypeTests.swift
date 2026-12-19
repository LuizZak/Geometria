import Testing
import Geometria
import TestCommons

struct AdditiveRectangleTypeTests {
    typealias Rectangle = Rectangle2D

    @Test
    func offsetBy() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 5)

        let result = sut.offsetBy(.init(x: 7, y: 11))

        #expect(result.location == .init(x: 8, y: 13))
        #expect(result.size == .init(x: 3, y: 5))
    }

    @Test
    func resizedBy() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 5)

        let result = sut.resizedBy(.init(x: 7, y: 11))

        #expect(result.location == .init(x: 1, y: 2))
        #expect(result.size == .init(x: 10, y: 16))
    }

    @Test
    func vertices_2d() {
        let sut = Rectangle(
            minimum: .init(x: 1, y: 2),
            maximum: .init(x: 3, y: 5)
        )

        let result = sut.vertices

        #expect(Set(result) == [
            .init(x: 1, y: 2),
            .init(x: 3, y: 2),
            .init(x: 1, y: 5),
            .init(x: 3, y: 5),
        ])
    }

    @Test
    func vertices_3d() {
        let sut = NRectangle<Vector3D>(
            minimum: .init(x: 1, y: 2, z: 3),
            maximum: .init(x: 5, y: 7, z: 11)
        )

        let result = sut.vertices

        #expect(Set(result) == [
            .init(x: 1, y: 2, z: 3),
            .init(x: 5, y: 2, z: 3),
            .init(x: 1, y: 7, z: 3),
            .init(x: 5, y: 7, z: 3),

            .init(x: 1, y: 2, z: 11),
            .init(x: 5, y: 2, z: 11),
            .init(x: 1, y: 7, z: 11),
            .init(x: 5, y: 7, z: 11),
        ] as Set<Vector3D>)
    }
}
