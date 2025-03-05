package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.RS
import hashlib4cj.*

@Test
class RsTest <: HashesBaseTest {
    @TestCase
    func RS_test(): Unit {
        testAll(RS())
    }
}