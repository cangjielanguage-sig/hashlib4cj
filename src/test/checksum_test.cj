package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.checksum.Adler32

@Test
class CheckSumTest <: HashesBaseTest {
    @TestCase
    func test_checksum_alder_32(): Unit {
        testAll(Adler32())
    }
}