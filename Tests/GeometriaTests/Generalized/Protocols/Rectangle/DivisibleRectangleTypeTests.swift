import Testing
import Geometria
import TestCommons

struct DivisibleRectangleTypeTests {
    typealias Rectangle = Rectangle2D
    
    @Test
    func center() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 5)
        
        #expect(sut.center == .init(x: 2.5, y: 4.5))
    }
    
    @Test
    func center_set() {
        var sut = Rectangle(x: 1, y: 2, width: 3, height: 5)
        
        sut.center = .init(x: 11, y: 13)
        
        #expect(sut.location == .init(x: 9.5, y: 10.5))
        #expect(sut.size == .init(x: 3, y: 5))
    }
    
    @Test
    func inflatedByVector() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 5)
        
        let result = sut.inflatedBy(.init(x: 7, y: 11))
        
        #expect(result.location == .init(x: -2.5, y: -3.5))
        #expect(result.size == .init(x: 10, y: 16))
    }
    
    @Test
    func inflatedByVector_maintainsCenter() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 5)
        
        let result = sut.inflatedBy(.init(x: 7, y: 11))
        
        #expect(result.center == sut.center)
    }
    
    @Test
    func insetByVector() {
        let sut = Rectangle(x: 1, y: 2, width: 7, height: 11)
        
        let result = sut.insetBy(.init(x: 3, y: 5))
        
        #expect(result.location == .init(x: 2.5, y: 4.5))
        #expect(result.size == .init(x: 4, y: 6))
    }
    
    @Test
    func insetByVector_maintainsCenter() {
        let sut = Rectangle(x: 1, y: 2, width: 7, height: 11)
        
        let result = sut.insetBy(.init(x: 3, y: 5))
        
        #expect(result.center == sut.center)
    }
    
    @Test
    func movingCenterToVector() {
        let sut = Rectangle(x: 1, y: 2, width: 7, height: 11)
        
        let result = sut.movingCenter(to: .init(x: 5, y: 13))
        
        #expect(result.location == .init(x: 1.5, y: 7.5))
        #expect(result.size == .init(x: 7, y: 11))
    }
    
    @Test
    func scaledBy() {
        let sut = Rectangle(x: 1, y: 2, width: 7, height: 11)
        
        let result = sut.scaledBy(0.5, around: .zero)

        #expect(result.location == .init(x: 0.5, y: 1.0))
        #expect(result.size == .init(x: 3.5, y: 5.5))
    }
    
    @Test
    func scaledAroundCenterBy() {
        let sut = Rectangle(x: 1, y: 2, width: 7, height: 11)
        
        let result = sut.scaledAroundCenterBy(2.0)
        
        #expect(result.location == .init(x: -2.5, y: -3.5))
        #expect(result.size == .init(x: 14.0, y: 22.0))
    }

    @Test
    func subdivided() {
        let sut = Rectangle(
            minimum: .init(x: -5, y: -2),
            maximum: .init(x: 7, y: 12)
        )
        
        let result = sut.subdivided()

        #expect(result == [
            .init(minimum: .init(x: -5.0, y: -2.0), maximum: .init(x: 1.0, y: 5.0)),
            .init(minimum: .init(x: 1.0, y: -2.0), maximum: .init(x: 7.0, y: 5.0)),
            .init(minimum: .init(x: -5.0, y: 5.0), maximum: .init(x: 1.0, y: 12.0)),
            .init(minimum: .init(x: 1.0, y: 5.0), maximum: .init(x: 7.0, y: 12.0)),
        ])
    }
}
