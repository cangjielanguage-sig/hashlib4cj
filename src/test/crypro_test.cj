package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.crypto.sha3.blake.*
import hashlib4cj.crypto.sha3.blue_midnight_wish.*
import hashlib4cj.crypto.sha3.cube_hash.*
import hashlib4cj.crypto.sha3.groestl.*
import hashlib4cj.crypto.sha3.jh.*
import hashlib4cj.crypto.sha3.shabal.*
import hashlib4cj.crypto.sha3.hamsi.*
import hashlib4cj.crypto.sha3.simd.*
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
    func crypto_sha3_groestl224_test(): Unit {
        testAll(Groestl224())
    }

    @TestCase
    func crypto_sha3_groestl256_test(): Unit {
        testAll(Groestl256())
    }

    @TestCase
    func crypto_sha3_groestl384_test(): Unit {
        testAll(Groestl384())
    }

    @TestCase
    func crypto_sha3_groestl512_test(): Unit {
        testAll(Groestl512())
    }

    @TestCase
    func crypto_sha3_JH224_test(): Unit {
        testAll(JH224())
    }

    @TestCase
    func crypto_sha3_JH256_test(): Unit {
        testAll(JH256())
    }

    @TestCase
    func crypto_sha3_JH384_test(): Unit {
        testAll(JH384())
    }

    @TestCase
    func crypto_sha3_JH512_test(): Unit {
        testAll(JH512())
    }

    @TestCase
    func crypto_sha3_shabal224_test(): Unit {
        testAll(Shabal224())
    }
    @TestCase
    func crypto_sha3_shabal256_test(): Unit {
        testAll(Shabal256())
    }

    @TestCase
    func crypto_sha3_shabal384_test(): Unit {
        testAll(Shabal384())
    }

    @TestCase
    func crypto_sha3_shabal512_test(): Unit {
        testAll(Shabal512())
    }

    @TestCase
    func crypto_sha3_hamsi224_test(): Unit {
        testAll(Hamsi224())
    }

    @TestCase
    func crypto_sha3_hamsi256_test(): Unit {
        testAll(Hamsi256())
    }

    @TestCase
    func crypto_sha3_hamsi384_test(): Unit {
        testAll(Hamsi384())
    }
    @TestCase
    func crypto_sha3_hamsi512_test(): Unit {
        testAll(Hamsi512())
    }


    @TestCase
    func crypto_sha3_simd224_test(): Unit {
        testAll(SIMD224())
    }

        @TestCase
    func crypto_sha3_simd256_test(): Unit {
        testAll(SIMD256())
    }

        @TestCase
    func crypto_sha3_simd384_test(): Unit {
        testAll(SIMD384())
    }

        @TestCase
    func crypto_sha3_simd512_test(): Unit {
        testAll(SIMD512())
    }
}
