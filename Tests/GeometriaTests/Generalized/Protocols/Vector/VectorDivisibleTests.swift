import Testing
import Geometria
import TestCommons

struct VectorDivisibleTests {
    typealias Vector = Vector2D

    @Test
    func averageVector() {
        let list = [
            Vector(x: -1, y: -1),
            Vector(x: 0, y: 0),
            Vector(x: 10, y: 7)
        ]
        
        #expect(list.averageVector() == Vector(x: 3, y: 2))
    }
    
    @Test
    func averageVector_emptyCollection() {
        let list: [Vector] = []
        
        #expect(list.averageVector() == Vector.zero)
    }

    @Test
    func division_inPlace() {
        var vec1 = Vector2i(x: 3, y: 5)
        
        vec1 /= Vector2i(x: 2, y: 3)
        
        #expect(vec1 == Vector2i(x: 1, y: 1))
    }
    
    @Test
    func division_withScalar_inPlace() {
        var vec1 = Vector2i(x: 1, y: 4)
        
        vec1 /= 3
        
        #expect(vec1 == Vector2i(x: 0, y: 1))
    }
}
