import Testing
import Geometria
import TestCommons

struct Torus3Tests {
    let accuracy = 1e-13
    typealias Vector = Vector3D
    typealias Torus = Torus3<Vector>

    @Test
    func equatable() {
        let diff = 9.0

        #expect(Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ) == Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ))

        #expect(Torus(
                center: .init(x: diff, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ) != Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ))
        #expect(Torus(
                center: .init(x: 1, y: diff, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ) != Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ))
        #expect(Torus(
                center: .init(x: 1, y: 2, z: diff),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ) != Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ))
        #expect(Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: diff, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ) != Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ))
        #expect(Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: diff, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ) != Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ))
        #expect(Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: diff),
                majorRadius: 7,
                minorRadius: 8
            ) != Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ))
        #expect(Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: diff,
                minorRadius: 8
            ) != Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ))
        #expect(Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: diff
            ) != Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ))
    }
    
    @Test
    func hashable() {
        let diff = 9.0

        #expect(Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ).hashValue == Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ).hashValue)

        #expect(Torus(
                center: .init(x: diff, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ).hashValue != Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ).hashValue)
        #expect(Torus(
                center: .init(x: 1, y: diff, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ).hashValue != Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ).hashValue)
        #expect(Torus(
                center: .init(x: 1, y: 2, z: diff),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ).hashValue != Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ).hashValue)
        #expect(Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: diff, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ).hashValue != Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ).hashValue)
        #expect(Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: diff, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ).hashValue != Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ).hashValue)
        #expect(Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: diff),
                majorRadius: 7,
                minorRadius: 8
            ).hashValue != Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ).hashValue)
        #expect(Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: diff,
                minorRadius: 8
            ).hashValue != Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ).hashValue)
        #expect(Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: diff
            ).hashValue != Torus(
                center: .init(x: 1, y: 2, z: 3),
                axis: .init(x: 4, y: 5, z: 6),
                majorRadius: 7,
                minorRadius: 8
            ).hashValue)
    }
}

// MARK: BoundableType Conformance

extension Torus3Tests {
    @Test
    func bounds_xyAxisAlignedTorus() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )

        let result = sut.bounds

        #expect(result == AABB(
                minimum: .init(x: -25, y: -25, z: -5),
                maximum: .init(x: 25, y: 25, z: 5)
            ))
    }

    @Test
    func bounds_xyAxisAlignedTorus_offCenter() {
        let sut = Torus(
            center: .init(x: 1, y: 2, z: 3),
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )

        let result = sut.bounds

        #expect(result == AABB(
                minimum: .init(x: -24, y: -23, z: -2),
                maximum: .init(x: 26, y: 27, z: 8)
            ))
    }
    
    @Test
    func bounds_tiltedTorus() {
        let sut = Torus(
            center: .zero,
            axis: .one,
            majorRadius: 20,
            minorRadius: 5
        )

        let result = sut.bounds

        #expect(result == AABB(
                minimum: .init(x: -23.299165869141277, y: -20.564420875611816, z: -20.564420875611816),
                maximum: .init(x: 23.299165869141277, y: 20.564420875611816, z: 20.564420875611816)
            ))
    }

    @Test
    func bounds_majorRadiusZero() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 0,
            minorRadius: 10
        )

        let result = sut.bounds

        #expect(result == AABB(
                minimum: .init(x: -10, y: -10, z: -10),
                maximum: .init(x: 10, y: 10, z: 10)
            ))
    }

    @Test
    func bounds_minorRadiusZero() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 10,
            minorRadius: 0
        )

        let result = sut.bounds

        #expect(result == AABB(
                minimum: .init(x: -10, y: -10, z: 0),
                maximum: .init(x: 10, y: 10, z: 0)
            ))
    }
}

// MARK: VolumetricType Conformance

extension Torus3Tests {
    @Test
    func contains_pointOnTubeCenter() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 20, y: 0, z: 0)

        #expect(sut.contains(point))
    }

    @Test
    func contains_pointOnCenter_degenerateTorus() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 0,
            minorRadius: 5
        )
        let point = Vector(x: 0, y: 0, z: 0)

        #expect(sut.contains(point))
    }

    @Test
    func contains_pointOnCenter_majorRadiusLessThanMinorRadius() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 4,
            minorRadius: 5
        )
        let point = Vector(x: 0, y: 0, z: 0)

        #expect(sut.contains(point))
    }

    @Test
    func contains_tiltedTorus_pointInTube() {
        let sut = Torus(
            center: .init(x: 10, y: 20, z: 30),
            axis: .one,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 5, y: 9.22, z: 43.4)

        #expect(sut.contains(point))
    }

    @Test
    func contains_tiltedTorus_pointOutsideTube() {
        let sut = Torus(
            center: .init(x: 10, y: 20, z: 30),
            axis: .one,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 5, y: 17, z: 43)

        #expect(!sut.contains(point))
    }

    @Test
    func contains_pointOutsideOfBounds() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 30, y: 30, z: 15)

        #expect(!sut.contains(point))
    }

    @Test
    func contains_pointOnCenter() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 0, y: 0, z: 0)

        #expect(!sut.contains(point))
    }
}

// MARK: PointProjectableType Conformance

extension Torus3Tests {
    @Test
    func project_pointOutsideTorus() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 30, y: 30, z: 5)

        let result = sut.project(point)

        assertEqual(
            result,
            .init(x: 17.592944348069327, y: 17.592944348069327, z: 1.0880433337235615),
            accuracy: accuracy
        )
    }

    @Test
    func project_pointInTube() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 23, y: 0, z: 1)

        let result = sut.project(point)

        assertEqual(
            result,
            .init(x: 24.74341649025257, y: 0.0, z: 1.5811388300841898),
            accuracy: accuracy
        )
    }

    @Test
    func project_pointInsideMajorRadius() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 5, y: 0, z: 5)

        let result = sut.project(point)

        assertEqual(
            result,
            .init(x: 15.256583509747431, y: 0.0, z: 1.5811388300841898),
            accuracy: accuracy
        )
    }

    @Test
    func project_pointOnTubeCenter() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 20, y: 0, z: 0)

        let result = sut.project(point)

        assertEqual(
            result,
            .init(x: 25.0, y: 0.0, z: 0.0),
            accuracy: accuracy
        )
    }

    @Test
    func project_pointOnCenter() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 0, y: 0, z: 0)

        let result = sut.project(point)

        assertEqual(
            result,
            .init(x: -15.0, y: 0.0, z: 0.0),
            accuracy: accuracy
        )
    }

    @Test
    func project_tiltedTorus() {
        let sut = Torus(
            center: .init(x: 10, y: 20, z: 30),
            axis: .one,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 5, y: 17, z: 43)

        let result = sut.project(point)

        assertEqual(
            result,
            .init(x: 3.843224223335116, y: 16.063316446105986, z: 43.824054228272956),
            accuracy: accuracy
        )
    }

    @Test
    func project_tiltedTorus_pointInTube() {
        let sut = Torus(
            center: .init(x: 10, y: 20, z: 30),
            axis: .one,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 5, y: 9.22, z: 43.4)

        let result = sut.project(point)

        assertEqual(
            result,
            .init(x: 4.7217654385894265, y: 9.61053532781247, z: 40.99280938985172),
            accuracy: accuracy
        )
    }
}

// MARK: SignedDistanceMeasurableType Conformance

extension Torus3Tests {
    @Test
    func signedDistance_pointOutsideTorus() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 30, y: 30, z: 5)

        let result = sut.signedDistance(to: point)

        #expect(abs(result - 17.977026029325163) <= accuracy)
    }

    @Test
    func signedDistance_pointInTube() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 23, y: 0, z: 1)

        let result = sut.signedDistance(to: point)

        #expect(abs(result - -1.8377223398316205) <= accuracy)
    }

    @Test
    func signedDistance_pointInsideMajorRadius() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 5, y: 0, z: 5)

        let result = sut.signedDistance(to: point)

        #expect(abs(result - 10.811388300841896) <= accuracy)
    }

    @Test
    func signedDistance_pointOnTubeCenter() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 20, y: 0, z: 0)

        let result = sut.signedDistance(to: point)

        #expect(abs(result - -5.0) <= accuracy)
    }

    @Test
    func signedDistance_pointOnCenter() {
        let sut = Torus(
            center: .zero,
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 0, y: 0, z: 0)

        let result = sut.signedDistance(to: point)

        #expect(abs(result - 15.0) <= accuracy)
    }

    @Test
    func signedDistance_offCenterTorus_pointInTube() {
        let sut = Torus(
            center: .init(x: 10, y: 20, z: 30),
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 30, y: 20, z: 30)

        let result = sut.signedDistance(to: point)

        #expect(abs(result - -5.0) <= accuracy)
    }

    @Test
    func signedDistance_offCenterTorus_pointOnCenter() {
        let sut = Torus(
            center: .init(x: 10, y: 20, z: 30),
            axis: .unitZ,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = sut.center

        let result = sut.signedDistance(to: point)

        #expect(abs(result - 15.0) <= accuracy)
    }

    @Test
    func signedDistance_tiltedTorus_pointInTube() {
        let sut = Torus(
            center: .init(x: 10, y: 20, z: 30),
            axis: .one,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = Vector(x: 5, y: 9.22, z: 43.4)

        let result = sut.signedDistance(to: point)

        #expect(abs(result - -2.4544854750067215) <= accuracy)
    }

    @Test
    func signedDistance_tiltedTorus_pointOnCenter() {
        let sut = Torus(
            center: .init(x: 10, y: 20, z: 30),
            axis: .one,
            majorRadius: 20,
            minorRadius: 5
        )
        let point = sut.center

        let result = sut.signedDistance(to: point)

        #expect(abs(result - 15.0) <= accuracy)
    }
}
