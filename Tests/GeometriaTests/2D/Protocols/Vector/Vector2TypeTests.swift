import Testing
import Geometria
import TestCommons

struct Vector2TypeTests {
    @Test
    func scalarCount() {
        #expect(Vector2D().scalarCount == 2)
    }
    
    @Test
    func subscript_x() {
        #expect(Vector2D(x: 0, y: 2)[0] == 0)
    }
    
    @Test
    func subscript_x_set() {
        var sut = Vector2D.zero
        
        sut[0] = 2
        
        #expect(sut == .init(x: 2, y: 0))
    }
    
    @Test
    func subscript_y() {
        #expect(Vector2D(x: 0, y: 2)[1] == 2)
    }
    
    @Test
    func subscript_y_set() {
        var sut = Vector2D.zero
        
        sut[1] = 2
        
        #expect(sut == .init(x: 0, y: 2))
    }
    
    @Test
    func initWithVector() {
        struct TestVec2: Vector2Type {
            // swiftlint:ignore:next nesting
            typealias TakeDimensions = Vector2D.TakeDimensions
            typealias Scalar = Double
            
            var x: Double
            var y: Double
            
            init(x: Double, y: Double) {
                (self.x, self.y) = (x, y)
            }
            
            init(repeating scalar: Double) {
                (x, y) = (scalar, scalar)
            }
        }
        
        let testVec = TestVec2(x: 1, y: 2)
        let sut = Vector2D(testVec)
        
        #expect(sut.x == 1)
        #expect(sut.y == 2)
    }
    
    @Test
    func minimalComponentIndex() {
        #expect(Vector2D(x: -1, y: 2).minimalComponentIndex == 0)
        #expect(Vector2D(x: 1, y: -2).minimalComponentIndex == 1)
    }
    
    @Test
    func minimalComponentIndex_equalXY() {
        #expect(Vector2D(x: 1, y: 1).minimalComponentIndex == 1)
    }
    
    @Test
    func maximalComponentIndex() {
        #expect(Vector2D(x: -1, y: 2).maximalComponentIndex == 1)
        #expect(Vector2D(x: 1, y: -2).maximalComponentIndex == 0)
    }
    
    @Test
    func maximalComponentIndex_equalXY() {
        #expect(Vector2D(x: 1, y: 1).maximalComponentIndex == 1)
    }
    
    @Test
    func minimalComponent() {
        #expect(Vector2D(x: -1, y: 2).minimalComponent == -1)
        #expect(Vector2D(x: 1, y: -2).minimalComponent == -2)
    }
    
    @Test
    func maximalComponent() {
        #expect(Vector2D(x: -1, y: 2).maximalComponent == 2)
        #expect(Vector2D(x: 1, y: -2).maximalComponent == 1)
    }
}
