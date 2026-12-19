import Testing

@testable import Geometria
import TestCommons

struct LineCategoryTests {
    @Test
    func equals() {
        #expect(LineCategory.line == LineCategory.line)
        #expect(LineCategory.ray == LineCategory.ray)
        #expect(LineCategory.lineSegment == LineCategory.lineSegment)
    }

    @Test
    func unequals() {
        #expect(LineCategory.line != LineCategory.lineSegment)
        #expect(LineCategory.line != LineCategory.ray)
        #expect(LineCategory.ray != LineCategory.lineSegment)
    }

    @Test
    func hashable() {
        #expect(LineCategory.line.hashValue == LineCategory.line.hashValue)
        #expect(LineCategory.ray.hashValue == LineCategory.ray.hashValue)
        #expect(LineCategory.lineSegment.hashValue == LineCategory.lineSegment.hashValue)
        //
        #expect(LineCategory.line.hashValue != LineCategory.lineSegment.hashValue)
        #expect(LineCategory.line.hashValue != LineCategory.ray.hashValue)
        #expect(LineCategory.ray.hashValue != LineCategory.lineSegment.hashValue)
    }

    @Test
    func isOpenStart() {
        #expect(LineCategory.line.isOpenStart)
        #expect(!LineCategory.ray.isOpenStart)
        #expect(!LineCategory.lineSegment.isOpenStart)
    }

    @Test
    func isOpenEnd() {
        #expect(LineCategory.line.isOpenEnd)
        #expect(LineCategory.ray.isOpenEnd)
        #expect(!LineCategory.lineSegment.isOpenEnd)
    }
}
