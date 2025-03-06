package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.ShiftAndXor
import hashlib4cj.*

@Test
class ShiftAndXorTest <: HashesBaseTest {
    @TestCase
    func shiftandxor_test(): Unit {
        testAll(ShiftAndXor())
    }
}
