package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.crypto.HAS160

@Test
class HAS160Test <: HashesBaseTest {
    @TestCase
    func gost_test(): Unit {
        testAll(HAS160())
        // let hash = Gost()
        // testMultipleTransformsWithList2(hash, hash, [1, 0])
    }
}