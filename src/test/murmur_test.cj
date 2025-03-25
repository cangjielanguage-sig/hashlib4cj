package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.Murmur2
import hashlib4cj.hash64.Murmur2_64
import hashlib4cj.*

@Test
class Murmur2Test <: HashesBaseTest {
    @TestCase
    func murmur2_test(): Unit {
        testAll(Murmur2())
    }

    @TestCase
    func murmur2_64_test(): Unit {
        testAll(Murmur2_64())
    }
}
