package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.SDBM
import hashlib4cj.*

@Test
class SDBMTest <: HashesBaseTest {
    @TestCase
    func sdbm_test(): Unit {
        testAll(SDBM())
    }
}