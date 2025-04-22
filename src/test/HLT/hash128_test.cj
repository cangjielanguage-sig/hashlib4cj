package hashlib4cj.test.HLT

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash128.*

@Test
class Hash128Test <: HashesHLTBaseTest {
    @TestCase
    func test_hash128_murmur3_128(): Unit {
        testHLT(Murmur3_128())
    }
}