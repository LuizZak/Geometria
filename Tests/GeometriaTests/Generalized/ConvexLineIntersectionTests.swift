import Testing
import Geometria
import TestCommons

struct ConvexLineIntersectionTests {
    typealias Vector = Vector2D
    typealias Sut = ConvexLineIntersection<Vector>
    typealias PointNormal = Geometria.LineIntersectionPointNormal<Vector>
    typealias Mapper = (LineIntersectionPointNormal<Vector>, Sut.LineIntersectionPointNormalKind) -> LineIntersectionPointNormal<Vector>
    //
    typealias Vector3 = Vector3D
    typealias OtherPointNormal = Geometria.LineIntersectionPointNormal<Vector3>
    typealias Transformer = (LineIntersectionPointNormal<Vector>, Sut.LineIntersectionPointNormalKind) -> OtherPointNormal

    // MARK: mappingPointNormals

    @Test
    func mappingPointNormals_noIntersection() {
        let sut = Sut.noIntersection
        var kinds: [Sut.LineIntersectionPointNormalKind] = []
        let mapper: Mapper = { (pn, k) in kinds.append(k); return pn }

        #expect(sut.mappingPointNormals(mapper) == .noIntersection)
        #expect(kinds == [])
    }

    @Test
    func mappingPointNormals_contained() {
        let sut = Sut.contained
        var kinds: [Sut.LineIntersectionPointNormalKind] = []
        let mapper: Mapper = { (pn, k) in kinds.append(k); return pn }

        #expect(sut.mappingPointNormals(mapper) == .contained)
        #expect(kinds == [])
    }

    @Test
    func mappingPointNormals_singlePoint() {
        let sut = Sut.singlePoint(.init(normalizedMagnitude: 0.0, point: .init(x: 1, y: 2), normal: .init(x: 3, y: 4)))
        var kinds: [Sut.LineIntersectionPointNormalKind] = []
        let mapper: Mapper = { (pn, k) in
            kinds.append(k)
            return .init(normalizedMagnitude: 0.0, point: pn.point * 2, normal: pn.normal * 2)
        }

        assertEqual(
            sut.mappingPointNormals(mapper),
            .singlePoint(
                .init(
                    normalizedMagnitude: 0.0,
                    point: .init(x: 2, y: 4),
                    normal: .init(x: 6, y: 8)
                )
            )
        )
        #expect(kinds == [.singlePoint])
    }

    @Test
    func mappingPointNormals_enter() {
        let sut = Sut.enter(.init(normalizedMagnitude: 0.0, point: .init(x: 1, y: 2), normal: .init(x: 3, y: 4)))
        var kinds: [Sut.LineIntersectionPointNormalKind] = []
        let mapper: Mapper = { (pn, k) in
            kinds.append(k)
            return .init(normalizedMagnitude: 0.0, point: pn.point * 2, normal: pn.normal * 2)
        }

        assertEqual(
            sut.mappingPointNormals(mapper),
            .enter(
                .init(
                    normalizedMagnitude: 0.0,
                    point: .init(x: 2, y: 4),
                    normal: .init(x: 6, y: 8)
                )
            )
        )
        #expect(kinds == [.enter])
    }

    @Test
    func mappingPointNormals_exit() {
        let sut = Sut.exit(.init(normalizedMagnitude: 0.0, point: .init(x: 1, y: 2), normal: .init(x: 3, y: 4)))
        var kinds: [Sut.LineIntersectionPointNormalKind] = []
        let mapper: Mapper = { (pn, k) in
            kinds.append(k)
            return .init(normalizedMagnitude: 0.0, point: pn.point * 2, normal: pn.normal * 2)
        }

        assertEqual(
            sut.mappingPointNormals(mapper),
            .exit(
                .init(
                    normalizedMagnitude: 0.0,
                    point: .init(x: 2, y: 4),
                    normal: .init(x: 6, y: 8)
                )
            )
        )
        #expect(kinds == [.exit])
    }

    @Test
    func mappingPointNormals_enterExit() {
        let sut = Sut.enterExit(
            .init(
                normalizedMagnitude: 0.0,
                point: .init(x: 1, y: 2),
                normal: .init(x: 3, y: 4)),
            .init(
                normalizedMagnitude: 0.0,
                point: .init(x: 5, y: 6),
                normal: .init(x: 7, y: 8)
            )
        )
        var kinds: [Sut.LineIntersectionPointNormalKind] = []
        let mapper: Mapper = { (pn, k) in
            kinds.append(k)
            return .init(normalizedMagnitude: 0.0, point: pn.point * 2, normal: pn.normal * 2)
        }

        assertEqual(
            sut.mappingPointNormals(mapper),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.0,
                    point: .init(x: 2, y: 4),
                    normal: .init(x: 6, y: 8)
                ),
                .init(
                    normalizedMagnitude: 0.0,
                    point: .init(x: 10, y: 12),
                    normal: .init(x: 14, y: 16)
                )
            )
        )
        #expect(kinds == [.enter, .exit])
    }

    // MARK: replacingPointNormals

    @Test
    func replacingPointNormals_noIntersection() {
        let sut = Sut.noIntersection
        var kinds: [Sut.LineIntersectionPointNormalKind] = []
        let mapper: Transformer = { (pn, k) in kinds.append(k); return transform(pn) }

        #expect(sut.replacingPointNormals(mapper) == .noIntersection)
        #expect(kinds == [])
    }

    @Test
    func replacingPointNormals_contained() {
        let sut = Sut.contained
        var kinds: [Sut.LineIntersectionPointNormalKind] = []
        let mapper: Transformer = { (pn, k) in kinds.append(k); return transform(pn) }

        #expect(sut.replacingPointNormals(mapper) == .contained)
        #expect(kinds == [])
    }

    @Test
    func replacingPointNormals_singlePoint() {
        let sut = Sut.singlePoint(.init(normalizedMagnitude: 0.0, point: .init(x: 1, y: 2), normal: .init(x: 3, y: 4)))
        var kinds: [Sut.LineIntersectionPointNormalKind] = []
        let mapper: Transformer = { (pn, k) in
            kinds.append(k)
            return transform(.init(normalizedMagnitude: 0.0, point: pn.point * 2, normal: pn.normal * 2))
        }

        assertEqual(
            sut.replacingPointNormals(mapper),
            .singlePoint(
                .init(
                    normalizedMagnitude: 0.0,
                    point: .init(x: 2, y: 4, z: 0),
                    normal: .init(x: 6, y: 8, z: 0)
                )
            )
        )
        #expect(kinds == [.singlePoint])
    }

    @Test
    func replacingPointNormals_enter() {
        let sut = Sut.enter(.init(normalizedMagnitude: 0.0, point: .init(x: 1, y: 2), normal: .init(x: 3, y: 4)))
        var kinds: [Sut.LineIntersectionPointNormalKind] = []
        let mapper: Transformer = { (pn, k) in
            kinds.append(k)
            return transform(.init(normalizedMagnitude: 0.0, point: pn.point * 2, normal: pn.normal * 2))
        }

        assertEqual(
            sut.replacingPointNormals(mapper),
            .enter(
                .init(
                    normalizedMagnitude: 0.0,
                    point: .init(x: 2, y: 4, z: 0),
                    normal: .init(x: 6, y: 8, z: 0)
                )
            )
        )
        #expect(kinds == [.enter])
    }

    @Test
    func replacingPointNormals_exit() {
        let sut = Sut.exit(.init(normalizedMagnitude: 0.0, point: .init(x: 1, y: 2), normal: .init(x: 3, y: 4)))
        var kinds: [Sut.LineIntersectionPointNormalKind] = []
        let mapper: Transformer = { (pn, k) in
            kinds.append(k)
            return transform(.init(normalizedMagnitude: 0.0, point: pn.point * 2, normal: pn.normal * 2))
        }

        assertEqual(
            sut.replacingPointNormals(mapper),
            .exit(
                .init(
                    normalizedMagnitude: 0.0,
                    point: .init(x: 2, y: 4, z: 0),
                    normal: .init(x: 6, y: 8, z: 0)
                )
            )
        )
        #expect(kinds == [.exit])
    }

    @Test
    func replacingPointNormals_enterExit() {
        let sut = Sut.enterExit(
            .init(
                normalizedMagnitude: 0.0,
                point: .init(x: 1, y: 2),
                normal: .init(x: 3, y: 4)),
            .init(
                normalizedMagnitude: 0.0,
                point: .init(x: 5, y: 6),
                normal: .init(x: 7, y: 8)
            )
        )
        var kinds: [Sut.LineIntersectionPointNormalKind] = []
        let mapper: Transformer = { (pn, k) in
            kinds.append(k)
            return transform(.init(normalizedMagnitude: 0.0, point: pn.point * 2, normal: pn.normal * 2))
        }

        assertEqual(
            sut.replacingPointNormals(mapper),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.0,
                    point: .init(x: 2, y: 4, z: 0),
                    normal: .init(x: 6, y: 8, z: 0)
                ),
                .init(
                    normalizedMagnitude: 0.0,
                    point: .init(x: 10, y: 12, z: 0),
                    normal: .init(x: 14, y: 16, z: 0)
                )
            )
        )
        #expect(kinds == [.enter, .exit])
    }
}

private func transform(_ pn: ConvexLineIntersectionTests.PointNormal) -> ConvexLineIntersectionTests.OtherPointNormal {
    .init(
        normalizedMagnitude: pn.normalizedMagnitude,
        point: .init(pn.point),
        normal: .init(pn.normal)
    )
}
