package hashlib4cj.test.HLT

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash64.*

@Test
class Hash64Test <: HashesHLTBaseTest {
    @TestCase
    func test_hash64_fnv1a64(): Unit {
        testHLT(FNV1a64())
    }
    @TestCase
    func test_hash64_fnv64(): Unit {
        testHLT(FNV64())
    }

    @TestCase
    func test_hash64_murmur2_64(): Unit {
        testHLT(Murmur2_64())
    }

    @TestCase
    func test_hash64_siphash(): Unit {
        testHLT(SipHash())
    }
}
