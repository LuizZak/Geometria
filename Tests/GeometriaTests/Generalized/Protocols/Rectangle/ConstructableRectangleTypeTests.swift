import Testing
import Geometria
import TestCommons

struct ConstructableRectangleTypeTests {
    typealias Rectangle = Rectangle2D
    
    @Test
    func withLocation() {
        let sut = Rectangle(
            location: .init(x: 0, y: 0),
            size: .init(x: 3, y: 4)
        )
        
        let result = sut.withLocation(.init(x: 1, y: 2))
        
        #expect(result.location == .init(x: 1, y: 2))
        #expect(result.size == .init(x: 3, y: 4))
    }
    
    @Test
    func withSize() {
        let sut = Rectangle(
            location: .init(x: 1, y: 2),
            size: .init(x: 0, y: 0)
        )
        
        let result = sut.withSize(.init(x: 3, y: 4))
        
        #expect(result.location == .init(x: 1, y: 2))
        #expect(result.size == .init(x: 3, y: 4))
    }
}
