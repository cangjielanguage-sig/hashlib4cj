package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.crypto.sha3.keccak.Keccak224
import hashlib4cj.*

@Test
class KeccakTest <: HashesBaseTest {
    @TestCase
    func keccak224_test(): Unit {
        testAll(Keccak224())
    }
}