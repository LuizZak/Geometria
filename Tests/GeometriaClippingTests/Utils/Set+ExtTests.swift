import Testing
import TestCommons

@testable import GeometriaClipping

struct Set_ExtTests {
    @Test
    func minimized_emptySet() {
        let sut: Set<Set<Int>> = []

        #expect(sut.minimized().isEmpty)
    }

    @Test
    func minimized_setOfEmptySets() {
        let sut: Set<Set<Int>> = [[], [], []]

        #expect(sut.minimized() == [[]])
    }

    @Test
    func minimized_fullyDisjoint() {
        let sut: Set<Set<Int>> = [[0, 1, 2], [3, 4], [5, 6]]

        assertEqualUnordered(
            sut.minimized(),
            [[0, 1, 2], [3, 4], [5, 6]],
            compare: ==
        )
    }

    @Test
    func minimized_partiallyDisjoint() {
        let sut: Set<Set<Int>> = [[0, 1, 2], [2, 3, 4], [5, 6]]

        assertEqualUnordered(
            sut.minimized(),
            [[0, 1, 2, 3, 4], [5, 6]],
            compare: ==
        )
    }

    @Test
    func minimized_common_across_2() {
        let sut: Set<Set<Int>> = [[0, 1, 2], [2, 3, 4]]

        assertEqualUnordered(
            sut.minimized(),
            [[0, 1, 2, 3, 4]],
            compare: ==
        )
    }

    @Test
    func minimized_common_across_3() {
        let sut: Set<Set<Int>> = [[0, 1, 2], [2, 3, 4], [4, 5, 6]]

        assertEqualUnordered(
            sut.minimized(),
            [[0, 1, 2, 3, 4, 5, 6]],
            compare: ==
        )
    }

    @Test
    func minimized_common_across_3_skip_one() {
        let sut: Set<Set<Int>> = [[0, 1, 2], [2, 3, 4], [5, 6, 0]]

        assertEqualUnordered(
            sut.minimized(),
            [[0, 1, 2, 3, 4, 5, 6]],
            compare: ==
        )
    }

    @Test
    func minimized_common_across_many() {
        let sut: Set<Set<Int>> = [[0, 1], [1, 2], [2, 3], [2, 3, 4], [5, 6], [6, 0]]

        assertEqualUnordered(
            sut.minimized(),
            [[0, 1, 2, 3, 4, 5, 6]],
            compare: ==
        )
    }
}
