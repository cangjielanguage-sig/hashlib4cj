package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.crypto.sha3.luffa.*
import hashlib4cj.*

@Test
class LuffaTest <: HashesBaseTest {
    @TestCase
    func luffa_test(): Unit {
        testAll(Luffa256())
    }
}