import Testing
import Geometria
import TestCommons

struct UnitVectorTests {
    typealias UnitVector = Geometria.UnitVector<Vector2D>
    
    @Test
    func testInit() {
        #expect(UnitVector(wrappedValue: .init(x: 1, y: 0)).wrappedValue == .init(x: 1, y: 0))
        #expect(UnitVector(wrappedValue: .init(x: 0, y: 1)).wrappedValue == .init(x: 0, y: 1))
        #expect(UnitVector(wrappedValue: .init(x: -1, y: 0)).wrappedValue == .init(x: -1, y: 0))
        #expect(UnitVector(wrappedValue: .init(x: 0, y: -1)).wrappedValue == .init(x: 0, y: -1))
        #expect(UnitVector(wrappedValue: .init(x: 2, y: 3)).wrappedValue == .init(x: 0.5547001962252291, y: 0.8320502943378437))
        #expect(UnitVector(wrappedValue: .init(x: -2, y: 3)).wrappedValue == .init(x: -0.5547001962252291, y: 0.8320502943378437))
        #expect(UnitVector(wrappedValue: .init(x: -2, y: -3)).wrappedValue == .init(x: -0.5547001962252291, y: -0.8320502943378437))
        #expect(UnitVector(wrappedValue: .init(x: 2, y: -3)).wrappedValue == .init(x: 0.5547001962252291, y: -0.8320502943378437))
        
        #expect(UnitVector(wrappedValue: .init(x: 1, y: 0)).isValid)
    }
    
    @Test
    func set() {
        var sut = UnitVector(wrappedValue: .init(x: 1, y: 0))
        
        sut.wrappedValue = .init(x: 2, y: 3)
        
        #expect(sut.wrappedValue == .init(x: 0.5547001962252291, y: 0.8320502943378437))
        #expect(sut.isValid)
    }
    
    @Test
    func init_invalid() {
        let sut = UnitVector(wrappedValue: .zero)
        
        #expect(sut.wrappedValue == .zero)
        #expect(!sut.isValid)
    }
    
    @Test
    func set_invalidValue() {
        var sut = UnitVector(wrappedValue: .one)
        
        sut.wrappedValue = .zero
        
        #expect(sut.wrappedValue == .zero)
        #expect(!sut.isValid)
    }
    
    @Test
    func isValid_resetsAfterAssigningValidValue() {
        var sut = UnitVector(wrappedValue: .zero)
        
        sut.wrappedValue = .init(x: 1, y: 0)
        
        #expect(sut.wrappedValue == .init(x: 1, y: 0))
        #expect(sut.isValid)
    }
}
