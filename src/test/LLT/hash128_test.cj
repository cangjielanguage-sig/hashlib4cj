package hashlib4cj.test.LLT

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash128.*

@Test
class Hash128Test <: HashesLLTBaseTest {
    @TestCase
    func test_hash128_murmur3_128(): Unit {
        testLLT(Murmur3_128())
    }
}