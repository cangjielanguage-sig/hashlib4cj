package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.SuperFast
import hashlib4cj.*

@Test
class SuperFastTest <: HashesBaseTest {
    @TestCase
    func superfast_test(): Unit {
        testAll(SuperFast())
    }
}
