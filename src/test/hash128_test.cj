package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash128.*

@Test
class Hash128Test <: HashesBaseTest {
    @TestCase
    func test_hash128_murmur3_128(): Unit {
        testAll(Murmur3_128())
    }
}