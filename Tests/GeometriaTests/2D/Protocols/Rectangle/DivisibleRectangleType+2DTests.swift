import Testing
import Geometria
import TestCommons

struct DivisibleRectangleType_2DTests {
    typealias Rectangle = Rectangle2D
    
    @Test
    func centerX() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)
        
        #expect(sut.centerX == 2.5)
    }
    
    @Test
    func centerX_set() {
        var sut = Rectangle(x: 1, y: 2, width: 3, height: 4)
        
        sut.centerX = 3
        
        #expect(sut.location == .init(x: 1.5, y: 2))
        #expect(sut.size == .init(x: 3, y: 4))
    }
    
    @Test
    func centerY() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)
        
        #expect(sut.centerY == 4)
    }
    
    @Test
    func centerY_set() {
        var sut = Rectangle(x: 1, y: 2, width: 3, height: 4)
        
        sut.centerY = 5
        
        #expect(sut.location == .init(x: 1, y: 3))
        #expect(sut.size == .init(x: 3, y: 4))
    }
    
    @Test
    func inflatedByXY() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 5)
        
        let result = sut.inflatedBy(x: 7, y: 11)
        
        #expect(result.location == .init(x: -2.5, y: -3.5))
        #expect(result.size == .init(x: 10, y: 16))
    }
    
    @Test
    func inflatedByXY_maintainsCenter() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 5)
        
        let result = sut.inflatedBy(x: 7, y: 11)
        
        #expect(result.center == sut.center)
    }
    
    @Test
    func insetByXY() {
        let sut = Rectangle(x: 1, y: 2, width: 7, height: 11)
        
        let result = sut.insetBy(x: 3, y: 5)
        
        #expect(result.location == .init(x: 2.5, y: 4.5))
        #expect(result.size == .init(x: 4, y: 6))
    }
    
    @Test
    func insetByXY_maintainsCenter() {
        let sut = Rectangle(x: 1, y: 2, width: 7, height: 11)
        
        let result = sut.insetBy(x: 3, y: 5)
        
        #expect(result.center == sut.center)
    }
    
    @Test
    func movingCenterToXY() {
        let sut = Rectangle(x: 1, y: 2, width: 7, height: 11)
        
        let result = sut.movingCenter(toX: 5, y: 13)
        
        #expect(result.location == .init(x: 1.5, y: 7.5))
        #expect(result.size == .init(x: 7, y: 11))
    }
}
