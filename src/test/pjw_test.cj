package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.PJW
@Test
class PJWBTest <: HashesBaseTest {
    @TestCase
    func pjw_test(): Unit {
        testAll(PJW())
    }
}