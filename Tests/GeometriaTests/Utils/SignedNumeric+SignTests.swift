import Testing
@testable import Geometria
import TestCommons

struct SignedNumeric_SignTests {
    @Test
    func signValueFunction_integer() {
        #expect(signValue(-2.signValue) == -1)
        #expect(signValue(0.signValue) == 0)
        #expect(signValue(3.signValue) == 1)
    }
    
    @Test
    func signValueFunction_floatingPoint() {
        #expect(signValue(-2.0) == -1)
        #expect(signValue(-0.0) == 0)
        #expect(signValue(0.3) == 1)
    }
    
    @Test
    func signValue_integer() {
        #expect(-2.signValue == -1)
        #expect(0.signValue == 0)
        #expect(3.signValue == 1)
    }
    
    @Test
    func signValue_floatingPoint() {
        #expect(-2.0.signValue == -1)
        #expect(-0.0.signValue == 0)
        #expect(0.3.signValue == 1)
    }
}
