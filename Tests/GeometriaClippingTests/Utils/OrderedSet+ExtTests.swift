import Testing
import TestCommons
import OrderedCollections

@testable import GeometriaClipping

struct OrderedSet_ExtTests {
    @Test
    func minimized_emptySet() {
        let sut: OrderedSet<OrderedSet<Int>> = []

        #expect(sut.minimized().isEmpty)
    }

    @Test
    func minimized_setOfEmptySets() {
        let sut: OrderedSet<OrderedSet<Int>> = [[], [], []]

        #expect(sut.minimized() == [[]])
    }

    @Test
    func minimized_fullyDisjoint() {
        let sut: OrderedSet<OrderedSet<Int>> = [[0, 1, 2], [3, 4], [5, 6]]

        assertEqualUnordered(
            sut.minimized(),
            [[0, 1, 2], [3, 4], [5, 6]],
            compare: ==
        )
    }

    @Test
    func minimized_partiallyDisjoint() {
        let sut: OrderedSet<OrderedSet<Int>> = [[0, 1, 2], [2, 3, 4], [5, 6]]

        assertEqualUnordered(
            sut.minimized(),
            [[0, 1, 2, 3, 4], [5, 6]],
            compare: ==
        )
    }

    @Test
    func minimized_common_across_2() {
        let sut: OrderedSet<OrderedSet<Int>> = [[0, 1, 2], [2, 3, 4]]

        assertEqualUnordered(
            sut.minimized(),
            [[0, 1, 2, 3, 4]],
            compare: ==
        )
    }

    @Test
    func minimized_common_across_3() {
        let sut: OrderedSet<OrderedSet<Int>> = [[0, 1, 2], [2, 3, 4], [4, 5, 6]]

        assertEqualUnordered(
            sut.minimized(),
            [[4, 5, 6, 0, 1, 2, 3]],
            compare: ==
        )
    }

    @Test
    func minimized_common_across_3_skip_one() {
        let sut: OrderedSet<OrderedSet<Int>> = [[0, 1, 2], [2, 3, 4], [5, 6, 0]]

        assertEqualUnordered(
            sut.minimized(),
            [[5, 6, 0, 1, 2, 3, 4]],
            compare: ==
        )
    }
}
