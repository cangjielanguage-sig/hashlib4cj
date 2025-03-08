package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.AP
import hashlib4cj.*

@Test
class APTest <: HashesBaseTest {
    @TestCase
    func ap_test(): Unit {
        testAll(AP())
    }
}
