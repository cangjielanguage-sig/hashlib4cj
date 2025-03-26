package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.crypto.sha3.blake.*

@Test
class CryptoTest <: HashesBaseTest {
    @TestCase
    func crypto_sha3_blake224_test(): Unit {
        testAll(Blake224())
    }

    @TestCase
    func crypto_sha3_blake256_test(): Unit {
        testAll(Blake256())
    }

    @TestCase
    func crypto_sha3_blake384_test(): Unit {
        testAll(Blake384())
    }

    @TestCase
    func crypto_sha3_blake512_test(): Unit {
        testAll(Blake512())
    }
}
