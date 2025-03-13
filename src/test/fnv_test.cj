package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.FNV
import hashlib4cj.*

@Test
class FNVTest <: HashesBaseTest {
    @TestCase
    func fnv_test(): Unit {
        testAll(FNV())
    }
}
