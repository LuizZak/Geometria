import Testing
import Geometria
import TestCommons

struct RectangleType_2DTests {
    @Test
    func x() {
        let sut = TestRectangle2Type(
            location: .init(x: 1, y: 2),
            size: .init(x: 3, y: 4)
        )
        
        #expect(sut.x == 1)
    }
    
    @Test
    func y() {
        let sut = TestRectangle2Type(
            location: .init(x: 1, y: 2),
            size: .init(x: 3, y: 4)
        )
        
        #expect(sut.y == 2)
    }
    
    @Test
    func width() {
        let sut = TestRectangle2Type(
            location: .init(x: 1, y: 2),
            size: .init(x: 3, y: 4)
        )
        
        #expect(sut.width == 3)
    }
    
    @Test
    func height() {
        let sut = TestRectangle2Type(
            location: .init(x: 1, y: 2),
            size: .init(x: 3, y: 4)
        )
        
        #expect(sut.height == 4)
    }
    
    @Test
    func top() {
        let sut = TestRectangle2Type(
            location: .init(x: 1, y: 2),
            size: .init(x: 3, y: 4)
        )
        
        #expect(sut.top == 2)
    }
    
    @Test
    func left() {
        let sut = TestRectangle2Type(
            location: .init(x: 1, y: 2),
            size: .init(x: 3, y: 4)
        )
        
        #expect(sut.left == 1)
    }
    
    @Test
    func topLeft() {
        let sut = TestRectangle2Type(
            location: .init(x: 1, y: 2),
            size: .init(x: 3, y: 4)
        )
        
        #expect(sut.topLeft == .init(x: 1, y: 2))
    }
}

private struct TestRectangle2Type: RectangleType {
    typealias Vector = Vector2D
    
    var location: Vector2D
    var size: Vector2D
}
