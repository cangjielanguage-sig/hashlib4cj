package hashlib4cj.test.LLT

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
import hashlib4cj.crypto.sha3.echo.*
import hashlib4cj.crypto.sha3.keccak.*
import hashlib4cj.crypto.sha3.luffa.*
import hashlib4cj.crypto.ripemd.*
import hashlib4cj.crypto.snefru.*
import hashlib4cj.crypto.tiger.*
import hashlib4cj.crypto.*

@Test
class CryptoTest <: HashesLLTBaseTest {
    @TestCase
    func test_crypto_sha3_blake224(): Unit {
        testLLT(Blake224())
    }

    @TestCase
    func test_crypto_sha3_blake256(): Unit {
        testLLT(Blake256())
    }

    @TestCase
    func test_crypto_sha3_blake384(): Unit {
        testLLT(Blake384())
    }

    @TestCase
    func test_crypto_sha3_blake512(): Unit {
        testLLT(Blake512())
    }

    @TestCase
    func test_crypto_sha3_blueMidnightWish224(): Unit {
        testLLT(BlueMidnightWish224())
    }

    @TestCase
    func test_crypto_sha3_blueMidnightWish256(): Unit {
        testLLT(BlueMidnightWish256())
    }

    @TestCase
    func test_crypto_sha3_blueMidnightWish384(): Unit {
        testLLT(BlueMidnightWish384())
    }

    @TestCase
    func test_crypto_sha3_blueMidnightWish512(): Unit {
        testLLT(BlueMidnightWish512())
    }

    @TestCase
    func test_crypto_sha3_cubeHash224(): Unit {
        testLLT(CubeHash224())
    }

    @TestCase
    func test_crypto_sha3_cubeHash256(): Unit {
        testLLT(CubeHash256())
    }

    @TestCase
    func test_crypto_sha3_cubeHash384(): Unit {
        testLLT(CubeHash384())
    }

    @TestCase
    func test_crypto_sha3_cubeHash512(): Unit {
        testLLT(CubeHash512())
    }

    @TestCase
    func test_crypto_sha3_groestl224(): Unit {
        testLLT(Groestl224())
    }

    @TestCase
    func test_crypto_sha3_groestl256(): Unit {
        testLLT(Groestl256())
    }

    @TestCase
    func test_crypto_sha3_groestl384(): Unit {
        testLLT(Groestl384())
    }

    @TestCase
    func test_crypto_sha3_groestl512(): Unit {
        testLLT(Groestl512())
    }

    @TestCase
    func test_crypto_sha3_JH224(): Unit {
        testLLT(JH224())
    }

    @TestCase
    func test_crypto_sha3_JH256(): Unit {
        testLLT(JH256())
    }

    @TestCase
    func test_crypto_sha3_JH384(): Unit {
        testLLT(JH384())
    }

    @TestCase
    func test_crypto_sha3_JH512(): Unit {
        testLLT(JH512())
    }

    @TestCase
    func test_crypto_sha3_shabal224(): Unit {
        testLLT(Shabal224())
    }
    @TestCase
    func test_crypto_sha3_shabal256(): Unit {
        testLLT(Shabal256())
    }

    @TestCase
    func test_crypto_sha3_shabal384(): Unit {
        testLLT(Shabal384())
    }

    @TestCase
    func test_crypto_sha3_shabal512(): Unit {
        testLLT(Shabal512())
    }

    @TestCase
    func test_crypto_sha3_hamsi224(): Unit {
        testLLT(Hamsi224())
    }

    @TestCase
    func test_crypto_sha3_hamsi256(): Unit {
        testLLT(Hamsi256())
    }

    @TestCase
    func test_crypto_sha3_hamsi384(): Unit {
        testLLT(Hamsi384())
    }
    @TestCase
    func test_crypto_sha3_hamsi512(): Unit {
        testLLT(Hamsi512())
    }

    @TestCase
    func test_crypto_sha3_simd224(): Unit {
        testLLT(SIMD224())
    }

    @TestCase
    func test_crypto_sha3_simd256(): Unit {
        testLLT(SIMD256())
    }

    @TestCase
    func test_crypto_sha3_simd384(): Unit {
        testLLT(SIMD384())
    }

    @TestCase
    func test_crypto_sha3_simd512(): Unit {
        testLLT(SIMD512())
    }

    @TestCase
    func test_crypto_sha3_echo256_(): Unit {
        testLLT(Echo256())
    }

    @TestCase
    func test_crypto_sha3_echo512(): Unit {
        testLLT(Echo512())
    }
    @TestCase
    func test_crypto_gost(): Unit {
        testLLT(Gost())
    }

    @TestCase
    func test_crypto_has160(): Unit {
        testLLT(HAS160())
    }

    @TestCase
    func test_crypto_sha3_keccak224(): Unit {
        testLLT(Keccak224())
    }

    @TestCase
    func test_crypto_sha3_keccak256(): Unit {
        testLLT(Keccak256())
    }

    @TestCase
    func test_crypto_sha3_keccak384(): Unit {
        testLLT(Keccak384())
    }

    @TestCase
    func test_crypto_sha3_keccak512(): Unit {
        testLLT(Keccak512())
    }

    @TestCase
    func test_crypto_sha3_luffa256(): Unit {
        testLLT(Luffa256())
    }
    @TestCase
    func test_crypto_sha3_luffa224(): Unit {
        testLLT(Luffa224())
    }
    @TestCase
    func test_crypto_sha3_luffa384(): Unit {
        testLLT(Luffa384())
    }
    @TestCase
    func test_crypto_sha3_luffa512(): Unit {
        testLLT(Luffa512())
    }
    @TestCase
    func test_crypto_snefruRounds4Size128(): Unit {
        testLLT(SnefruRounds4Size128())
    }

    @TestCase
    func test_crypto_snefruRounds4Size256(): Unit {
        testLLT(SnefruRounds4Size256())
    }

    @TestCase
    func test_crypto_snefruRounds8Size128(): Unit {
        testLLT(SnefruRounds8Size128())
    }

    @TestCase
    func test_crypto_snefruRound84Size256(): Unit {
        testLLT(SnefruRounds8Size256())
    }

    @TestCase
    func test_crypto_tiger3Rounds(): Unit {
        testLLT(TigerRounds3())
    }
    @TestCase
    func test_crypto_tiger4Rounds(): Unit {
        testLLT(TigerRounds4())
    }

    @TestCase
    func test_crypto_tiger2(): Unit {
        testLLT(Tiger2())
    }

    @TestCase
    func test_crypto_panama(): Unit {
        testLLT(Panama())
    }

    @TestCase
    func test_crypto_radioGatun32(): Unit {
        testLLT(RadioGatun32())
    }

    @TestCase
    func test_crypto_radioGatun64(): Unit {
        testLLT(RadioGatun64())
    }

    @TestCase
    func test_crypto_whirlpool(): Unit {
        testLLT(Whirlpool())
    }

    @TestCase
    func test_crypto_ripemd(): Unit {
        testLLT(RIPEMD())
    }

    @TestCase
    func test_crypto_ripemd128(): Unit {
        testLLT(RIPEMD128())
    }

    @TestCase
    func test_crypto_ripemd160(): Unit {
        testLLT(RIPEMD160())
    }
    
    @TestCase
    func test_crypto_ripemd256(): Unit {
        testLLT(RIPEMD256())
    }

    @TestCase
    func test_crypto_ripemd320(): Unit {
        testLLT(RIPEMD320())
    }

    // @TestCase
    // func test_crypto_skein_256(): Unit {
    //     testMultipleTransformsWithRandomData(Skein256())
    // }
}
