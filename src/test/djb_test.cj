package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.DJB
@Test
class DJBTest <: HashesBaseTest {
    @TestCase
    func djb_test(): Unit {
        testAll(DJB())
    }
}