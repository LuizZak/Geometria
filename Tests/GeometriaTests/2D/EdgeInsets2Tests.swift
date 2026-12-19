import Foundation
import Testing
import Geometria
import TestCommons

struct EdgeInsets2Tests {
    typealias EdgeInsets = EdgeInsets2D

    @Test
    func codable() throws {
        let sut = EdgeInsets(left: 1, top: 2, right: 3, bottom: 5)
        let encoder = JSONEncoder()
        let decoder = JSONDecoder()

        let data = try encoder.encode(sut)
        let result = try decoder.decode(EdgeInsets.self, from: data)

        #expect(sut == result)
    }

    @Test
    func initWithScalar() {
        let sut = EdgeInsets(2)

        #expect(sut.left == 2)
        #expect(sut.top == 2)
        #expect(sut.right == 2)
        #expect(sut.bottom == 2)
    }

    @Test
    func equals() {
        #expect(EdgeInsets(left: 1, top: 2, right: 3, bottom: 5) == EdgeInsets(left: 1, top: 2, right: 3, bottom: 5))
    }

    @Test
    func unequals() {
        #expect(EdgeInsets(left: 2, top: 999, right: 5, bottom: 3) != EdgeInsets(left: 1, top: 2, right: 3, bottom: 5))
        #expect(EdgeInsets(left: 999, top: 1, right: 5, bottom: 3) != EdgeInsets(left: 1, top: 2, right: 3, bottom: 5))
        #expect(EdgeInsets(left: 2, top: 1, right: 5, bottom: 999) != EdgeInsets(left: 1, top: 2, right: 3, bottom: 5))
        #expect(EdgeInsets(left: 2, top: 1, right: 999, bottom: 3) != EdgeInsets(left: 1, top: 2, right: 3, bottom: 5))
    }

    @Test
    func hashable() {
        #expect(EdgeInsets(left: 1, top: 2, right: 3, bottom: 5).hashValue == EdgeInsets(left: 1, top: 2, right: 3, bottom: 5).hashValue)
        #expect(EdgeInsets(left: 2, top: 999, right: 3, bottom: 5).hashValue != EdgeInsets(left: 1, top: 2, right: 3, bottom: 5).hashValue)
        #expect(EdgeInsets(left: 999, top: 1, right: 3, bottom: 5).hashValue != EdgeInsets(left: 1, top: 2, right: 3, bottom: 5).hashValue)
        #expect(EdgeInsets(left: 1, top: 2, right: 3, bottom: 999).hashValue != EdgeInsets(left: 1, top: 2, right: 3, bottom: 5).hashValue)
        #expect(EdgeInsets(left: 1, top: 2, right: 999, bottom: 5).hashValue != EdgeInsets(left: 1, top: 2, right: 3, bottom: 5).hashValue)
    }

    @Test
    func zero() {
        let result = EdgeInsets.zero

        #expect(result.left == 0)
        #expect(result.top == 0)
        #expect(result.right == 0)
        #expect(result.bottom == 0)
    }

    @Test
    func insetRectangle() {
        let rect = Rectangle2D(x: 1, y: 2, width: 13, height: 17)
        let sut = EdgeInsets(left: 1, top: 2, right: 3, bottom: 5)

        let result = sut.inset(rectangle: rect)

        #expect(result.x == 2)
        #expect(result.y == 4)
        #expect(result.width == 9)
        #expect(result.height == 10)
    }
}
