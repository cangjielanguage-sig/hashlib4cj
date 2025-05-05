package hashlib4cj.test.HLT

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
// class CryptoTest <: HashesHLTBaseTest {
//     @TestCase
//     func test_crypto_sha3_blake224(): Unit {
//         testHLT(Blake224())
//     }

//     @TestCase
//     func test_crypto_sha3_blake256(): Unit {
//         testHLT(Blake256())
//     }

//     @TestCase
//     func test_crypto_sha3_blake384(): Unit {
//         testHLT(Blake384())
//     }

//     @TestCase
//     func test_crypto_sha3_blake512(): Unit {
//         testHLT(Blake512())
//     }

//     @TestCase
//     func test_crypto_sha3_blueMidnightWish224(): Unit {
//         testHLT(BlueMidnightWish224())
//     }

//     @TestCase
//     func test_crypto_sha3_blueMidnightWish256(): Unit {
//         testHLT(BlueMidnightWish256())
//     }

//     @TestCase
//     func test_crypto_sha3_blueMidnightWish384(): Unit {
//         testHLT(BlueMidnightWish384())
//     }

//     @TestCase
//     func test_crypto_sha3_blueMidnightWish512(): Unit {
//         testHLT(BlueMidnightWish512())
//     }

//     @TestCase
//     func test_crypto_sha3_cubeHash224(): Unit {
//         testHLT(CubeHash224())
//     }

//     @TestCase
//     func test_crypto_sha3_cubeHash256(): Unit {
//         testHLT(CubeHash256())
//     }

//     @TestCase
//     func test_crypto_sha3_cubeHash384(): Unit {
//         testHLT(CubeHash384())
//     }

//     @TestCase
//     func test_crypto_sha3_cubeHash512(): Unit {
//         testHLT(CubeHash512())
//     }

//     @TestCase
//     func test_crypto_sha3_groestl224(): Unit {
//         testHLT(Groestl224())
//     }

//     @TestCase
//     func test_crypto_sha3_groestl256(): Unit {
//         testHLT(Groestl256())
//     }

//     @TestCase
//     func test_crypto_sha3_groestl384(): Unit {
//         testHLT(Groestl384())
//     }

//     @TestCase
//     func test_crypto_sha3_groestl512(): Unit {
//         testHLT(Groestl512())
//     }

//     @TestCase
//     func test_crypto_sha3_JH224(): Unit {
//         testHLT(JH224())
//     }

//     @TestCase
//     func test_crypto_sha3_JH256(): Unit {
//         testHLT(JH256())
//     }

//     @TestCase
//     func test_crypto_sha3_JH384(): Unit {
//         testHLT(JH384())
//     }

//     @TestCase
//     func test_crypto_sha3_JH512(): Unit {
//         testHLT(JH512())
//     }

//     @TestCase
//     func test_crypto_sha3_shabal224(): Unit {
//         testHLT(Shabal224())
//     }
//     @TestCase
//     func test_crypto_sha3_shabal256(): Unit {
//         testHLT(Shabal256())
//     }

//     @TestCase
//     func test_crypto_sha3_shabal384(): Unit {
//         testHLT(Shabal384())
//     }

//     @TestCase
//     func test_crypto_sha3_shabal512(): Unit {
//         testHLT(Shabal512())
//     }

//     @TestCase
//     func test_crypto_sha3_hamsi224(): Unit {
//         testHLT(Hamsi224())
//     }

//     @TestCase
//     func test_crypto_sha3_hamsi256(): Unit {
//         testHLT(Hamsi256())
//     }

//     @TestCase
//     func test_crypto_sha3_hamsi384(): Unit {
//         testHLT(Hamsi384())
//     }
//     @TestCase
//     func test_crypto_sha3_hamsi512(): Unit {
//         testHLT(Hamsi512())
//     }

//     @TestCase
//     func test_crypto_sha3_simd224(): Unit {
//         testHLT(SIMD224())
//     }

//     @TestCase
//     func test_crypto_sha3_simd256(): Unit {
//         testHLT(SIMD256())
//     }

//     @TestCase
//     func test_crypto_sha3_simd384(): Unit {
//         testHLT(SIMD384())
//     }

//     @TestCase
//     func test_crypto_sha3_simd512(): Unit {
//         testHLT(SIMD512())
//     }

//     @TestCase
//     func test_crypto_sha3_echo224(): Unit {
//         testHLT(Echo224())
//     }
//     @TestCase
//     func test_crypto_sha3_echo256(): Unit {
//         testHLT(Echo256())
//     }

//     @TestCase
//     func test_crypto_sha3_echo384(): Unit {
//         testHLT(Echo384())
//     }

//     @TestCase
//     func test_crypto_sha3_echo512(): Unit {
//         testHLT(Echo512())
//     }
//     @TestCase
//     func test_crypto_gost(): Unit {
//         testHLT(Gost())
//     }

//     @TestCase
//     func test_crypto_has160(): Unit {
//         testHLT(HAS160())
//     }

//     @TestCase
//     func test_crypto_sha3_keccak224(): Unit {
//         testHLT(Keccak224())
//     }

//     @TestCase
//     func test_crypto_sha3_keccak256(): Unit {
//         testHLT(Keccak256())
//     }

//     @TestCase
//     func test_crypto_sha3_keccak384(): Unit {
//         testHLT(Keccak384())
//     }

//     @TestCase
//     func test_crypto_sha3_keccak512(): Unit {
//         testHLT(Keccak512())
//     }

//     @TestCase
//     func test_crypto_sha3_luffa256(): Unit {
//         testHLT(Luffa256())
//     }
//     @TestCase
//     func test_crypto_sha3_luffa224(): Unit {
//         testHLT(Luffa224())
//     }
//     @TestCase
//     func test_crypto_sha3_luffa384(): Unit {
//         testHLT(Luffa384())
//     }
//     @TestCase
//     func test_crypto_sha3_luffa512(): Unit {
//         testHLT(Luffa512())
//     }
//     @TestCase
//     func test_crypto_snefruRounds4Size128(): Unit {
//         testHLT(SnefruRounds4Size128())
//     }

//     @TestCase
//     func test_crypto_snefruRounds4Size256(): Unit {
//         testHLT(SnefruRounds4Size256())
//     }

//     @TestCase
//     func test_crypto_snefruRounds8Size128(): Unit {
//         testHLT(SnefruRounds8Size128())
//     }

//     @TestCase
//     func test_crypto_snefruRound84Size256(): Unit {
//         testHLT(SnefruRounds8Size256())
//     }

//     @TestCase
//     func test_crypto_tiger3Rounds(): Unit {
//         testHLT(TigerRounds3())
//     }
//     @TestCase
//     func test_crypto_tiger4Rounds(): Unit {
//         testHLT(TigerRounds4())
//     }

//     @TestCase
//     func test_crypto_tiger2(): Unit {
//         testHLT(Tiger2())
//     }

//     @TestCase
//     func test_crypto_panama(): Unit {
//         testHLT(Panama())
//     }

//     @TestCase
//     func test_crypto_radioGatun32(): Unit {
//         testHLT(RadioGatun32())
//     }

//     @TestCase
//     func test_crypto_radioGatun64(): Unit {
//         testHLT(RadioGatun64())
//     }

//     @TestCase
//     func test_crypto_whirlpool(): Unit {
//         testHLT(Whirlpool())
//     }

//     @TestCase
//     func test_crypto_ripemd(): Unit {
//         testHLT(RIPEMD())
//     }

//     @TestCase
//     func test_crypto_ripemd128(): Unit {
//         testHLT(RIPEMD128())
//     }

//     @TestCase
//     func test_crypto_ripemd160(): Unit {
//         testHLT(RIPEMD160())
//     }
    
//     @TestCase
//     func test_crypto_ripemd256(): Unit {
//         testHLT(RIPEMD256())
//     }

//     @TestCase
//     func test_crypto_ripemd320(): Unit {
//         testHLT(RIPEMD320())
//     }
// }
class CryptoTest <: HashesHLTBaseTest {
    @TestCase
    func test_crypto_sha3_blake384(): Unit {
        // testHLT(Blake384())
        // testHLT(Blake512())
        // testHLT(BlueMidnightWish224())
        // testHLT(BlueMidnightWish256())
        testHLT(Groestl224())
        testHLT(Groestl256())
        testHLT(Groestl384())
        testHLT(Groestl512())
    }
}