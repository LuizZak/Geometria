import Testing
import Geometria
import TestCommons

struct AABB2Tests {
    typealias AABB = AABB2D
    
    @Test
    func description() {
        #expect(AABB(minimum: .init(x: 0, y: 1), maximum: .init(x: 2, y: 3)).description == "AABB<Vector2<Double>>(left: 0.0, top: 1.0, right: 2.0, bottom: 3.0)")
    }
    
    @Test
    func right() {
        let sut = AABB(minimum: .init(x: 1, y: 2), maximum: .init(x: 3, y: 6))
        
        #expect(sut.right == 3)
    }
    
    @Test
    func bottom() {
        let sut = AABB(minimum: .init(x: 1, y: 2), maximum: .init(x: 3, y: 6))
        
        #expect(sut.bottom == 6)
    }
    
    @Test
    func topRight() {
        let sut = AABB(minimum: .init(x: 1, y: 2), maximum: .init(x: 3, y: 6))
        
        #expect(sut.topRight == .init(x: 3, y: 2))
    }
    
    @Test
    func bottomRight() {
        let sut = AABB(minimum: .init(x: 1, y: 2), maximum: .init(x: 3, y: 6))
        
        #expect(sut.bottomRight == .init(x: 3, y: 6))
    }
    
    @Test
    func bottomLeft() {
        let sut = AABB(minimum: .init(x: 1, y: 2), maximum: .init(x: 3, y: 6))
        
        #expect(sut.bottomLeft == .init(x: 1, y: 6))
    }
    
    @Test
    func corners() {
        let sut = AABB(minimum: .init(x: 1, y: 2), maximum: .init(x: 3, y: 6))
        
        #expect(sut.corners == [
            .init(x: 1, y: 2),
            .init(x: 3, y: 2),
            .init(x: 3, y: 6),
            .init(x: 1, y: 6)
        ])
    }
    
    @Test
    func initWithLeftTopRightBottom() {
        let sut = AABB(left: 1, top: 2, right: 3, bottom: 5)
        
        #expect(sut.minimum == .init(x: 1, y: 2))
        #expect(sut.maximum == .init(x: 3, y: 5))
    }
}

// MARK: VectorComparable

extension AABB2Tests {
    @Test
    func containsXY() {
        let sut = AABB(minimum: .init(x: 1, y: 2), maximum: .init(x: 3, y: 6))
        
        #expect(sut.contains(x: 2, y: 3))
        #expect(sut.contains(x: 1, y: 2))
        #expect(sut.contains(x: 3, y: 2))
        #expect(sut.contains(x: 3, y: 6))
        #expect(sut.contains(x: 1, y: 6))
        #expect(!sut.contains(x: 0.9, y: 2))
        #expect(!sut.contains(x: 4.1, y: 2))
        #expect(!sut.contains(x: 4, y: 6.1))
        #expect(!sut.contains(x: 1, y: 6.1))
    }
}
