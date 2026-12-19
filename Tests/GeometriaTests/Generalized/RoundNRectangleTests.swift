import Foundation
import Testing
import Geometria
import TestCommons

struct RoundNRectangleTests {
    typealias RoundRectangle = RoundNRectangle<Vector2D>

    @Test
    func codable() throws {
        let sut = RoundRectangle(rectangle: .init(x: 1, y: 2, width: 3, height: 5), radius: .init(x: 7, y: 11))
        let encoder = JSONEncoder()
        let decoder = JSONDecoder()

        let data = try encoder.encode(sut)
        let result = try decoder.decode(RoundRectangle.self, from: data)

        #expect(sut == result)
    }

    @Test
    func initWithRadiusXY() {
        let sut = RoundRectangle(rectangle: .init(x: 1, y: 2, width: 3, height: 5), radiusX: 7, radiusY: 11)

        #expect(sut.bounds.x == 1)
        #expect(sut.bounds.y == 2)
        #expect(sut.bounds.width == 3)
        #expect(sut.bounds.height == 5)
        #expect(sut.radius.x == 7)
        #expect(sut.radius.y == 11)
    }

    @Test
    func equals() {
        #expect(RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ) == RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ))
    }

    @Test
    func unequals() {
        #expect(RoundRectangle(
                rectangle: .init(x: 999, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ) != RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ))

        #expect(RoundRectangle(
                rectangle: .init(x: 1, y: 999, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ) != RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ))

        #expect(RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 999, height: 5),
                radius: .init(x: 7, y: 11)
            ) != RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ))

        #expect(RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 999),
                radius: .init(x: 7, y: 11)
            ) != RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ))

        #expect(RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 999, y: 11)
            ) != RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ))

        #expect(RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 999)
            ) != RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ))
    }

    @Test
    func hashable() {
        #expect(RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ).hashValue == RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ).hashValue)

        #expect(RoundRectangle(
                rectangle: .init(x: 999, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ).hashValue != RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ).hashValue)

        #expect(RoundRectangle(
                rectangle: .init(x: 1, y: 999, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ).hashValue != RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ).hashValue)

        #expect(RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 999, height: 5),
                radius: .init(x: 7, y: 11)
            ).hashValue != RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ).hashValue)

        #expect(RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 999),
                radius: .init(x: 7, y: 11)
            ).hashValue != RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ).hashValue)

        #expect(RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 999, y: 11)
            ).hashValue != RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ).hashValue)

        #expect(RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 999)
            ).hashValue != RoundRectangle(
                rectangle: .init(x: 1, y: 2, width: 3, height: 5),
                radius: .init(x: 7, y: 11)
            ).hashValue)
    }
}
