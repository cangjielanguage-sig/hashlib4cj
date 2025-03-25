package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash64.*

@Test
class Hash64Test <: HashesBaseTest {
    @TestCase
    func fnv1a64_test(): Unit {
        testAll(FNV1a64())
    }
    @TestCase
    func fnv64_test(): Unit {
        testAll(FNV64())
    }
    @TestCase
    func murmur2_64_test(): Unit {
        testAll(Murmur2_64())
    }

    @TestCase
    func siphash_test(): Unit {
        testAll(SipHash())
    }
}
