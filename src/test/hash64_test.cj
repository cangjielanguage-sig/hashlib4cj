package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash64.*

@Test
class Hash64Test <: HashesBaseTest {
    @TestCase
    func test_hash64_fnv1a64(): Unit {
        testAll(FNV1a64())
    }
    @TestCase
    func test_hash64_fnv64(): Unit {
        testAll(FNV64())
    }

    @TestCase
    func test_hash64_murmur2_64(): Unit {
        testAll(Murmur2_64())
    }

    @TestCase
    func test_hash64_siphash(): Unit {
        testAll(SipHash())
    }
}
