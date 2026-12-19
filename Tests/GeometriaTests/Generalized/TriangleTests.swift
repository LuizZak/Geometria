import Testing
import Geometria
import TestCommons

struct TriangleTests {
    typealias Triangle = Geometria.Triangle<Vector2D>
    
    @Test
    func lineAB() {
        let sut = Triangle(a: .zero, b: .one, c: .init(x: 0.5, y: 0.5))
        
        let result = sut.lineAB
        
        #expect(result.start == .init(x: 0, y: 0))
        #expect(result.end == .init(x: 1, y: 1))
    }
    
    @Test
    func lineAC() {
        let sut = Triangle(a: .zero, b: .one, c: .init(x: 0.5, y: 0.5))
        
        let result = sut.lineAC
        
        #expect(result.start == .init(x: 0, y: 0))
        #expect(result.end == .init(x: 0.5, y: 0.5))
    }
    
    @Test
    func lineBC() {
        let sut = Triangle(a: .zero, b: .one, c: .init(x: 0.5, y: 0.5))
        
        let result = sut.lineBC
        
        #expect(result.start == .init(x: 1, y: 1))
        #expect(result.end == .init(x: 0.5, y: 0.5))
    }
    
    @Test
    func lineBA() {
        let sut = Triangle(a: .zero, b: .one, c: .init(x: 0.5, y: 0.5))
        
        let result = sut.lineBA
        
        #expect(result.start == .init(x: 1, y: 1))
        #expect(result.end == .init(x: 0, y: 0))
    }
    
    @Test
    func lineCA() {
        let sut = Triangle(a: .zero, b: .one, c: .init(x: 0.5, y: 0.5))
        
        let result = sut.lineCA
        
        #expect(result.start == .init(x: 0.5, y: 0.5))
        #expect(result.end == .init(x: 0, y: 0))
    }
    
    @Test
    func lineCB() {
        let sut = Triangle(a: .zero, b: .one, c: .init(x: 0.5, y: 0.5))
        
        let result = sut.lineCB
        
        #expect(result.start == .init(x: 0.5, y: 0.5))
        #expect(result.end == .init(x: 1, y: 1))
    }
}

// MARK: BoundableType Conformance

extension TriangleTests {
    @Test
    func bounds_zeroTriangle() {
        let sut = Triangle(a: .zero, b: .zero, c: .zero)
        
        let result = sut.bounds
        
        #expect(result.minimum == .zero)
        #expect(result.maximum == .zero)
    }
    
    @Test
    func bounds() {
        let sut = Triangle(a: .zero, b: .one, c: .init(x: 1, y: -1))
        
        let result = sut.bounds
        
        #expect(result.minimum == .init(x: 0, y: -1))
        #expect(result.maximum == .init(x: 1, y: 1))
    }
}

// MARK: Vector: VectorDivisible

extension TriangleTests {
    @Test
    func center() {
        let sut = Triangle(
            a: .init(x: 1, y: 2),
            b: .init(x: 3, y: 5),
            c: .init(x: 7, y: 11)
        )
        
        let result = sut.center
        
        #expect(result.x == 3.6666666666666665)
        #expect(result.y == 6.0)
    }
    
    @Test
    func center_zeroTriangle_returnsZero() {
        let sut = Triangle(a: .zero, b: .zero, c: .zero)
        
        let result = sut.center
        
        #expect(result.x == 0.0)
        #expect(result.y == 0.0)
    }
}

// MARK: Vector: VectorFloatingPoint

extension TriangleTests {
    @Test
    func area_emptyTriangle() {
        let sut = Triangle(a: .zero, b: .one, c: .init(x: 0.5, y: 0.5))
        
        #expect(sut.area == 0.0)
    }
    
    @Test
    func area_allZerosTriangle() {
        let sut = Triangle(a: .zero, b: .zero, c: .zero)
        
        #expect(sut.area == 0.0)
    }
    
    @Test
    func area_simpleRightTriangle() {
        let sut = Triangle(a: .zero, b: .one, c: .init(x: 1, y: 0))
        
        #expect(sut.area == 0.5)
    }
    
    @Test
    func area_largeTriangle() {
        let sut = Triangle(
            a: .zero,
            b: .init(x: 131, y: 230),
            c: .init(x: 97, y: 10)
        )
        
        #expect(sut.area == 10500.0)
    }
    
    @Test
    func area_largeTriangle_counterClockwise() {
        let sut = Triangle(
            a: .zero,
            b: .init(x: 97, y: 10),
            c: .init(x: 131, y: 230)
        )
        
        #expect(sut.area == 10500.0)
    }
}
