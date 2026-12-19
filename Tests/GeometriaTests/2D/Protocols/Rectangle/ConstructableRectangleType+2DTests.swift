import Testing
import Geometria
import TestCommons

struct ConstructableRectangleType_2DTests {
    typealias Rectangle = Rectangle2D
    
    @Test
    func x_set() {
        var sut = Rectangle(location: .init(x: 1, y: 2), size: .init(x: 3, y: 4))
        
        sut.x = 5
        
        #expect(sut.location == .init(x: 5, y: 2))
        #expect(sut.size == .init(x: 3, y: 4))
    }
    
    @Test
    func y_set() {
        var sut = Rectangle(location: .init(x: 1, y: 2), size: .init(x: 3, y: 4))
        
        sut.y = 5
        
        #expect(sut.location == .init(x: 1, y: 5))
        #expect(sut.size == .init(x: 3, y: 4))
    }
    
    @Test
    func width_set() {
        var sut = Rectangle(location: .init(x: 1, y: 2), size: .init(x: 3, y: 4))
        
        sut.width = 5
        
        #expect(sut.location == .init(x: 1, y: 2))
        #expect(sut.size == .init(x: 5, y: 4))
    }
    
    @Test
    func height_set() {
        var sut = Rectangle(location: .init(x: 1, y: 2), size: .init(x: 3, y: 4))
        
        sut.height = 5
        
        #expect(sut.location == .init(x: 1, y: 2))
        #expect(sut.size == .init(x: 3, y: 5))
    }
    
    @Test
    func initWithXYWidthHeight() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)
        
        #expect(sut.location == .init(x: 1, y: 2))
        #expect(sut.size == .init(x: 3, y: 4))
    }
    
    @Test
    func withSizeWidthHeight() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)
        
        let result = sut.withSize(width: 5, height: 6)
        
        #expect(result.location == .init(x: 1, y: 2))
        #expect(result.size == .init(x: 5, y: 6))
    }
    
    @Test
    func withLocationXY() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)
        
        let result = sut.withLocation(x: 5, y: 6)
        
        #expect(result.location == .init(x: 5, y: 6))
        #expect(result.size == .init(x: 3, y: 4))
    }
    
    @Test
    func movingTopTo() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)
        
        let result = sut.movingTop(to: 5)
        
        #expect(result.location == .init(x: 1, y: 5))
        #expect(result.size == .init(x: 3, y: 4))
    }
    
    @Test
    func movingLeftTo() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)
        
        let result = sut.movingLeft(to: 5)
        
        #expect(result.location == .init(x: 5, y: 2))
        #expect(result.size == .init(x: 3, y: 4))
    }
}

// MARK: Self: AdditiveRectangleType, Vector: Vector2Type Conformance

extension ConstructableRectangleType_2DTests {
    @Test
    func offsetByXY() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)
        
        let result = sut.offsetBy(x: 5, y: 6)
        
        #expect(result.location == .init(x: 6, y: 8))
        #expect(result.size == .init(x: 3, y: 4))
    }
}
