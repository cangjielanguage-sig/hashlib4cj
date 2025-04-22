package hashlib4cj.test.LLT

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash64.*

@Test
class Hash64Test <: HashesLLTBaseTest {
    @TestCase
    func test_hash64_fnv1a64(): Unit {
        testLLT(FNV1a64())
    }
    @TestCase
    func test_hash64_fnv64(): Unit {
        testLLT(FNV64())
    }

    @TestCase
    func test_hash64_murmur2_64(): Unit {
        testLLT(Murmur2_64())
    }

    @TestCase
    func test_hash64_siphash(): Unit {
        testLLT(SipHash())
    }
}
