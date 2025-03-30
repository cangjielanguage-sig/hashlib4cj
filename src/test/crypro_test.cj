package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.crypto.sha3.blake.*
import hashlib4cj.crypto.sha3.blue_midnight_wish.*
import hashlib4cj.crypto.sha3.cube_hash.*
import hashlib4cj.crypto.sha3.groestl.*
import hashlib4cj.crypto.sha3.jh.*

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

    @TestCase
    func crypto_sha3_blueMidnightWish224_test(): Unit {
        testAll(BlueMidnightWish224())
    }

    @TestCase
    func crypto_sha3_blueMidnightWish256_test(): Unit {
        testAll(BlueMidnightWish256())
    }

    @TestCase
    func crypto_sha3_blueMidnightWish384_test(): Unit {
        testAll(BlueMidnightWish384())
    }

    @TestCase
    func crypto_sha3_blueMidnightWish512_test(): Unit {
        testAll(BlueMidnightWish512())
    }

    @TestCase
    func crypto_sha3_cubeHash224_test(): Unit {
        testAll(CubeHash224())
    }

    @TestCase
    func crypto_sha3_cubeHash256_test(): Unit {
        testAll(CubeHash256())
    }

    @TestCase
    func crypto_sha3_cubeHash384_test(): Unit {
        testAll(CubeHash384())
    }

    @TestCase
    func crypto_sha3_cubeHash512_test(): Unit {
        testAll(CubeHash512())
    }

    @TestCase
    func crypto_sha3_groestl224__test(): Unit {
        testAll(Groestl224())
    }

    @TestCase
    func crypto_sha3_groestl256__test(): Unit {
        testAll(Groestl256())
    }

    @TestCase
    func crypto_sha3_groestl384__test(): Unit {
        testAll(Groestl384())
    }

    @TestCase
    func crypto_sha3_groestl512__test(): Unit {
        testAll(Groestl512())
    }

    @TestCase
    func crypto_sha3_JH224__test(): Unit {
        testAll(JH224())
    }

    @TestCase
    func crypto_sha3_JH256__test(): Unit {
        testAll(JH256())
    }

    @TestCase
    func crypto_sha3_JH384__test(): Unit {
        testAll(JH384())
    }

    @TestCase
    func crypto_sha3_JH512__test(): Unit {
        testAll(JH512())
    }
}
