package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.crypto.sha3.keccak.*
import hashlib4cj.*

@Test
class KeccakTest <: HashesBaseTest {
    @TestCase
    func keccak224_test(): Unit {
        testAll(Keccak224())
    }

    @TestCase
    func keccak256_test(): Unit {
        testAll(Keccak256())
    }

    @TestCase
    func keccak384_test(): Unit {
        testAll(Keccak384())
    }

    @TestCase
    func keccak512_test(): Unit {
        testAll(Keccak512())
    }
}
