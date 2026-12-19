import Geometria
import TestCommons
import Testing

@testable import GeometriaClipping

struct Circle2ParametricTests {
    typealias Sut = Circle2Parametric<Vector2D>
    let accuracy: Double = 1e-12

    @Test
    func ephemeral() {
        let sut = Sut(
            center: .init(x: 10, y: 20),
            radius: 150.0,
            startPeriod: 0.0,
            endPeriod: 1.0
        )

        TestFixture.beginFixture { fixture in
            fixture.add(sut, category: "input")

            fixture.assertions(on: sut)
                .assertSimplexes(
                    accuracy: accuracy,
                    [
                        .circleArc2(
                            .init(
                                circleArc: .init(
                                    center: .init(x: 10.0, y: 20.0),
                                    radius: 150.0,
                                    startAngle: Angle(radians: 0.0),
                                    sweepAngle: Angle(radians: 1.5707963267948966)
                                ),
                                startPeriod: 0.0,
                                endPeriod: 0.25
                            )
                        ),
                        .circleArc2(
                            .init(
                                circleArc: .init(
                                    center: .init(x: 10.0, y: 20.0),
                                    radius: 150.0,
                                    startAngle: Angle(radians: 1.5707963267948966),
                                    sweepAngle: Angle(radians: 1.5707963267948966)
                                ),
                                startPeriod: 0.25,
                                endPeriod: 0.5
                            )
                        ),
                        .circleArc2(
                            .init(
                                circleArc: .init(
                                    center: .init(x: 10.0, y: 20.0),
                                    radius: 150.0,
                                    startAngle: Angle(radians: 3.141592653589793),
                                    sweepAngle: Angle(radians: 1.5707963267948966)
                                ),
                                startPeriod: 0.5,
                                endPeriod: 0.75
                            )
                        ),
                        .circleArc2(
                            .init(
                                circleArc: .init(
                                    center: .init(x: 10.0, y: 20.0),
                                    radius: 150.0,
                                    startAngle: Angle(radians: 4.71238898038469),
                                    sweepAngle: Angle(radians: 1.5707963267948966)
                                ),
                                startPeriod: 0.75,
                                endPeriod: 1.0
                            )
                        ),
                    ]
                )
        }
    }

    @Test
    func clamped() {
        let sut = Sut(
            center: .zero,
            radius: 100,
            startPeriod: 0.0,
            endPeriod: 1.0
        )

        let result = sut.allContours().flatMap { $0.clampedSimplexes(in: 0.3..<0.73) }

        TestFixture.beginFixture { fixture in
            fixture.assertEquals(
                result,
                accuracy: accuracy,
                [
                    .circleArc2(
                        .init(
                            circleArc: .init(
                                center: .init(x: 0.0, y: 0.0),
                                radius: 100.0,
                                startAngle: Angle(radians: 1.8849555921538759),
                                sweepAngle: Angle(radians: 1.2566370614359172)
                            ),
                            startPeriod: 0.3,
                            endPeriod: 0.5
                        )
                    ),
                    .circleArc2(
                        .init(
                            circleArc: .init(
                                center: .init(x: 0.0, y: 0.0),
                                radius: 100.0,
                                startAngle: Angle(radians: 3.141592653589793),
                                sweepAngle: Angle(radians: 1.4451326206513047)
                            ),
                            startPeriod: 0.5,
                            endPeriod: 0.73
                        )
                    ),
                ]
            )
        }
    }
}
