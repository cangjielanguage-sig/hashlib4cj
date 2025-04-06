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
import hashlib4cj.crypto.sha3.echo.*
import hashlib4cj.crypto.sha3.keccak.*
import hashlib4cj.crypto.sha3.luffa.*
import hashlib4cj.crypto.ripemd.*
import hashlib4cj.crypto.snefru.*
import hashlib4cj.crypto.tiger.*
import hashlib4cj.crypto.*

@Test
class CryptoTest <: HashesBaseTest {
    @TestCase
    func test_crypto_sha3_blake224(): Unit {
        testAll(Blake224())
    }

    @TestCase
    func test_crypto_sha3_blake256(): Unit {
        testAll(Blake256())
    }

    @TestCase
    func test_crypto_sha3_blake384(): Unit {
        testAll(Blake384())
    }

    @TestCase
    func test_crypto_sha3_blake512(): Unit {
        testAll(Blake512())
    }

    @TestCase
    func test_crypto_sha3_blueMidnightWish224(): Unit {
        testAll(BlueMidnightWish224())
    }

    @TestCase
    func test_crypto_sha3_blueMidnightWish256(): Unit {
        testAll(BlueMidnightWish256())
    }

    @TestCase
    func test_crypto_sha3_blueMidnightWish384(): Unit {
        testAll(BlueMidnightWish384())
    }

    @TestCase
    func test_crypto_sha3_blueMidnightWish512(): Unit {
        testAll(BlueMidnightWish512())
    }

    @TestCase
    func test_crypto_sha3_cubeHash224(): Unit {
        testAll(CubeHash224())
    }

    @TestCase
    func test_crypto_sha3_cubeHash256(): Unit {
        testAll(CubeHash256())
    }

    @TestCase
    func test_crypto_sha3_cubeHash384(): Unit {
        testAll(CubeHash384())
    }

    @TestCase
    func test_crypto_sha3_cubeHash512(): Unit {
        testAll(CubeHash512())
    }

    @TestCase
    func test_crypto_sha3_groestl224(): Unit {
        testAll(Groestl224())
    }

    @TestCase
    func test_crypto_sha3_groestl256(): Unit {
        testAll(Groestl256())
    }

    @TestCase
    func test_crypto_sha3_groestl384(): Unit {
        testAll(Groestl384())
    }

    @TestCase
    func test_crypto_sha3_groestl512(): Unit {
        testAll(Groestl512())
    }

    @TestCase
    func test_crypto_sha3_JH224(): Unit {
        testAll(JH224())
    }

    @TestCase
    func test_crypto_sha3_JH256(): Unit {
        testAll(JH256())
    }

    @TestCase
    func test_crypto_sha3_JH384(): Unit {
        testAll(JH384())
    }

    @TestCase
    func test_crypto_sha3_JH512(): Unit {
        testAll(JH512())
    }

    @TestCase
    func test_crypto_sha3_shabal224(): Unit {
        testAll(Shabal224())
    }
    @TestCase
    func test_crypto_sha3_shabal256(): Unit {
        testAll(Shabal256())
    }

    @TestCase
    func test_crypto_sha3_shabal384(): Unit {
        testAll(Shabal384())
    }

    @TestCase
    func test_crypto_sha3_shabal512(): Unit {
        testAll(Shabal512())
    }

    @TestCase
    func test_crypto_sha3_hamsi224(): Unit {
        testAll(Hamsi224())
    }

    @TestCase
    func test_crypto_sha3_hamsi256(): Unit {
        testAll(Hamsi256())
    }

    @TestCase
    func test_crypto_sha3_hamsi384(): Unit {
        testAll(Hamsi384())
    }
    @TestCase
    func test_crypto_sha3_hamsi512(): Unit {
        testAll(Hamsi512())
    }

    @TestCase
    func test_crypto_sha3_simd224(): Unit {
        testAll(SIMD224())
    }

    @TestCase
    func test_crypto_sha3_simd256(): Unit {
        testAll(SIMD256())
    }

    @TestCase
    func test_crypto_sha3_simd384(): Unit {
        testAll(SIMD384())
    }

    @TestCase
    func test_crypto_sha3_simd512(): Unit {
        testAll(SIMD512())
    }

    @TestCase
    func test_crypto_sha3_echo256_(): Unit {
        testAll(Echo256())
    }

    @TestCase
    func test_crypto_sha3_echo512(): Unit {
        testAll(Echo512())
    }
    @TestCase
    func test_crypto_gost(): Unit {
        testAll(Gost())
    }

    @TestCase
    func test_crypto_has160(): Unit {
        testAll(HAS160())
    }

    @TestCase
    func test_crypto_sha3_keccak224(): Unit {
        testAll(Keccak224())
    }

    @TestCase
    func test_crypto_sha3_keccak256(): Unit {
        testAll(Keccak256())
    }

    @TestCase
    func test_crypto_sha3_keccak384(): Unit {
        testAll(Keccak384())
    }

    @TestCase
    func test_crypto_sha3_keccak512(): Unit {
        testAll(Keccak512())
    }

    @TestCase
    func test_crypto_sha3_luffa256(): Unit {
        testAll(Luffa256())
    }
    @TestCase
    func test_crypto_sha3_luffa224(): Unit {
        testAll(Luffa224())
    }
    @TestCase
    func test_crypto_sha3_luffa384(): Unit {
        testAll(Luffa384())
    }
    @TestCase
    func test_crypto_sha3_luffa512(): Unit {
        testAll(Luffa512())
    }
    @TestCase
    func test_crypto_snefruRounds4Size128(): Unit {
        testAll(SnefruRounds4Size128())
    }

    @TestCase
    func test_crypto_snefruRounds4Size256(): Unit {
        testAll(SnefruRounds4Size256())
    }

    @TestCase
    func test_crypto_snefruRounds8Size128(): Unit {
        testAll(SnefruRounds8Size128())
    }

    @TestCase
    func test_crypto_snefruRound84Size256(): Unit {
        testAll(SnefruRounds8Size256())
    }

    @TestCase
    func test_crypto_tiger3Rounds(): Unit {
        testAll(Tiger3Rounds())
    }
    @TestCase
    func test_crypto_tiger4Rounds(): Unit {
        testAll(TigerRounds4())
    }

    @TestCase
    func test_crypto_tiger2(): Unit {
        testAll(Tiger2())
    }

    @TestCase
    func test_crypto_panama(): Unit {
        testAll(Panama())
    }

    @TestCase
    func test_crypto_radioGatun32(): Unit {
        testAll(RadioGatun32())
    }

    @TestCase
    func test_crypto_radioGatun64(): Unit {
        testAll(RadioGatun64())
    }

    @TestCase
    func test_crypto_whirlpool(): Unit {
        testAll(Whirlpool())
    }

    @TestCase
    func test_crypto_ripemd(): Unit {
        testAll(RIPEMD())
    }

    @TestCase
    func test_crypto_ripemd128(): Unit {
        testAll(RIPEMD128())
    }

    @TestCase
    func test_crypto_ripemd160(): Unit {
        testAll(RIPEMD160())
    }
    
    @TestCase
    func test_crypto_ripemd256(): Unit {
        testAll(RIPEMD256())
    }

    @TestCase
    func test_crypto_ripemd320(): Unit {
        testAll(RIPEMD320())
    }

    // @TestCase
    // func test_crypto_skein_256(): Unit {
    //     testMultipleTransformsWithRandomData(Skein256())
    // }
}
