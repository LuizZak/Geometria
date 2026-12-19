import Testing
@testable import Geometria
import TestCommons

struct Vector3TypeTests {
    @Test
    func scalarCount() {
        #expect(Vector3D().scalarCount == 3)
    }
    
    @Test
    func subscript_x() {
        #expect(Vector3D(x: 0, y: 2, z: 3)[0] == 0)
    }
    
    @Test
    func subscript_x_set() {
        var sut = Vector3D.zero
        
        sut[0] = 3
        
        #expect(sut == .init(x: 3, y: 0, z: 0))
    }
    
    @Test
    func subscript_y() {
        #expect(Vector3D(x: 0, y: 2, z: 3)[1] == 2)
    }
    
    @Test
    func subscript_y_set() {
        var sut = Vector3D.zero
        
        sut[1] = 3
        
        #expect(sut == .init(x: 0, y: 3, z: 0))
    }
    
    @Test
    func subscript_z() {
        #expect(Vector3D(x: 0, y: 2, z: 3)[2] == 3)
    }
    
    @Test
    func subscript_z_set() {
        var sut = Vector3D.zero
        
        sut[2] = 3
        
        #expect(sut == .init(x: 0, y: 0, z: 3))
    }
    
    @Test
    func initRepeating() {
        let sut = Vector3D(repeating: 1)
        
        #expect(sut.x == 1)
        #expect(sut.y == 1)
        #expect(sut.z == 1)
    }
    
    @Test
    func initWithVector2Z() {
        let v2 = Vector2D(x: 1, y: 2)
        
        let result = Vector3D(v2, z: 3)
        
        #expect(result.x == 1)
        #expect(result.y == 2)
        #expect(result.z == 3)
    }
    
    @Test
    func maximalComponentIndex() {
        #expect(Vector3D(x: 4, y: 2, z: 3).maximalComponentIndex == 0)
        #expect(Vector3D(x: 4, y: 3, z: 2).maximalComponentIndex == 0)
        #expect(Vector3D(x: 1, y: 4, z: 3).maximalComponentIndex == 1)
        #expect(Vector3D(x: 3, y: 4, z: 1).maximalComponentIndex == 1)
        #expect(Vector3D(x: 1, y: 2, z: 4).maximalComponentIndex == 2)
        #expect(Vector3D(x: 3, y: 2, z: 4).maximalComponentIndex == 2)
    }
    
    @Test
    func maximalComponentIndex_equalMaxXY() {
        #expect(Vector3D(x: 4, y: 4, z: 3).maximalComponentIndex == 1)
    }
    
    @Test
    func maximalComponentIndex_equalMaxXZ() {
        #expect(Vector3D(x: 4, y: 2, z: 4).maximalComponentIndex == 2)
    }
    
    @Test
    func maximalComponentIndex_equalMaxYZ() {
        #expect(Vector3D(x: 1, y: 4, z: 4).maximalComponentIndex == 2)
    }
    
    @Test
    func minimalComponentIndex() {
        #expect(Vector3D(x: -1, y: 2, z: 3).minimalComponentIndex == 0)
        #expect(Vector3D(x: -1, y: 3, z: 2).minimalComponentIndex == 0)
        #expect(Vector3D(x: 1, y: -2, z: 3).minimalComponentIndex == 1)
        #expect(Vector3D(x: 3, y: -2, z: 1).minimalComponentIndex == 1)
        #expect(Vector3D(x: 1, y: 2, z: -3).minimalComponentIndex == 2)
        #expect(Vector3D(x: 2, y: 1, z: -3).minimalComponentIndex == 2)
    }
    
    @Test
    func minimalComponentIndex_equalMinXY() {
        #expect(Vector3D(x: -1, y: -1, z: 3).minimalComponentIndex == 1)
    }
    
    @Test
    func minimalComponentIndex_equalMinXZ() {
        #expect(Vector3D(x: -1, y: 2, z: -1).minimalComponentIndex == 2)
    }
    
    @Test
    func minimalComponentIndex_equalMinYZ() {
        #expect(Vector3D(x: 1, y: -1, z: -1).minimalComponentIndex == 2)
    }
    
    @Test
    func minimalComponent() {
        #expect(Vector3D(x: -1, y: 2, z: 3).minimalComponent == -1)
        #expect(Vector3D(x: 1, y: -2, z: 3).minimalComponent == -2)
        #expect(Vector3D(x: 1, y: 2, z: -3).minimalComponent == -3)
    }
    
    @Test
    func maximalComponent() {
        #expect(Vector3D(x: -1, y: 2, z: 3).maximalComponent == 3)
        #expect(Vector3D(x: 1, y: -2, z: 3).maximalComponent == 3)
        #expect(Vector3D(x: 1, y: 3, z: 2).maximalComponent == 3)
        #expect(Vector3D(x: 1, y: 2, z: -3).maximalComponent == 2)
    }
}
