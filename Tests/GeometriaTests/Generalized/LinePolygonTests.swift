import Foundation
import Testing
import Geometria
import TestCommons

struct LinePolygonTests {
    typealias LinePolygon = LinePolygon2D

    @Test
    func codable() throws {
        let sut = LinePolygon(vertices: [
            .init(x: 0, y: 0),
            .init(x: 1, y: 0),
            .init(x: 1, y: 1),
        ])
        let encoder = JSONEncoder()
        let decoder = JSONDecoder()

        let data = try encoder.encode(sut)
        let result = try decoder.decode(LinePolygon.self, from: data)

        #expect(sut == result)
    }

    @Test
    func equals() {
        #expect(LinePolygon() == LinePolygon())
        #expect(LinePolygon(vertices: [.init(x: 0, y: 0)]) == LinePolygon(vertices: [.init(x: 0, y: 0)]))
    }

    @Test
    func unequals() {
        #expect(LinePolygon(vertices: []) != LinePolygon(vertices: [.init(x: 0, y: 0)]))

        #expect(LinePolygon(vertices: [.init(x: 999, y: 0)]) != LinePolygon(vertices: [.init(x: 0, y: 0)]))

        #expect(LinePolygon(vertices: [.init(x: 0, y: 999)]) != LinePolygon(vertices: [.init(x: 0, y: 0)]))
    }

    @Test
    func hashable() {
        #expect(LinePolygon(vertices: []).hashValue != LinePolygon(vertices: [.init(x: 0, y: 0)]).hashValue)

        #expect(LinePolygon(vertices: [.init(x: 999, y: 0)]).hashValue != LinePolygon(vertices: [.init(x: 0, y: 0)]).hashValue)

        #expect(LinePolygon(vertices: [.init(x: 0, y: 999)]).hashValue != LinePolygon(vertices: [.init(x: 0, y: 0)]).hashValue)
    }

    @Test
    func addVertex() {
        var sut = LinePolygon(vertices: [])

        sut.addVertex(.init(x: 1, y: 2))
        sut.addVertex(.init(x: 3, y: 5))

        #expect(sut.vertices == [
            .init(x: 1, y: 2),
            .init(x: 3, y: 5),
        ])
    }

    @Test
    func reverse() {
        var sut = LinePolygon(vertices: [
            .init(x: 0, y: 0),
            .init(x: 1, y: 0),
            .init(x: 1, y: 1),
        ])

        sut.reverse()

        #expect(sut.vertices == [
            .init(x: 1, y: 1),
            .init(x: 1, y: 0),
            .init(x: 0, y: 0),
        ])
    }

    @Test
    func reversed() {
        let sut = LinePolygon(vertices: [
            .init(x: 0, y: 0),
            .init(x: 1, y: 0),
            .init(x: 1, y: 1),
        ])

        let result = sut.reversed()

        #expect(result.vertices == [
            .init(x: 1, y: 1),
            .init(x: 1, y: 0),
            .init(x: 0, y: 0),
        ])
    }
}

// MARK: BoundableType Conformance

extension LinePolygonTests {
    @Test
    func bounds() {
        let sut = LinePolygon(vertices: [
            .init(x: -2, y: 3),
            .init(x: 4, y: 1),
            .init(x: 3, y: -4),
        ])

        let result = sut.bounds

        #expect(result.minimum == .init(x: -2, y: -4))
        #expect(result.maximum == .init(x: 4, y: 3))
    }

    @Test
    func bounds_empty() {
        let sut = LinePolygon()

        let result = sut.bounds

        #expect(result.minimum == .zero)
        #expect(result.maximum == .zero)
    }
}

// MARK: VectorFloatingPoint Conformance

extension LinePolygonTests {
    @Test
    func average_emptyVertices() {
        let sut = LinePolygon(vertices: [])

        #expect(sut.average == .zero)
    }

    @Test
    func average_singleVertex() {
        let sut = LinePolygon(vertices: [
            .init(x: 1, y: 2),
        ])

        #expect(sut.average == .init(x: 1, y: 2))
    }

    @Test
    func average_multiVertices() {
        let sut = LinePolygon(vertices: [
            .init(x: 1, y: 2),
            .init(x: 3, y: 5),
            .init(x: 7, y: 11),
            .init(x: 13, y: 17),
        ])

        #expect(sut.average == .init(x: 6, y: 8.75))
    }

    @Test
    func project() {
        let sut = LinePolygon(vertices: [
            .init(x: 0, y: 0),
            .init(x: 1, y: 1),
            .init(x: 2, y: 0),
            .init(x: 2, y: 2),
            .init(x: 0, y: 2),
        ])
        let test1 = Vector2D(x: 0, y: 0)
        let test2 = Vector2D(x: 1, y: 1)
        let test3 = Vector2D(x: 2, y: 1)
        let test4 = Vector2D(x: 1, y: 1.5)
        let test5 = Vector2D(x: 2.32, y: 2.32)

        TestFixture.beginFixture(lineScale: 100, renderScale: 50) { fixture in
            fixture.add(sut)

            fixture.assertions(on: test1)
                .assertEquals(sut.project(test1), .init(x: 0.0, y: 0.0))

            fixture.assertions(on: test2)
                .assertEquals(sut.project(test2), .init(x: 1.0, y: 1.0))

            fixture.assertions(on: test3)
                .assertEquals(sut.project(test3), .init(x: 2.0, y: 1.0))

            fixture.assertions(on: test4)
                .assertEquals(sut.project(test4), .init(x: 1.0, y: 1.0))

            fixture.assertions(on: test5)
                .assertEquals(sut.project(test5), .init(x: 2.0, y: 2.0))
        }
    }
}
