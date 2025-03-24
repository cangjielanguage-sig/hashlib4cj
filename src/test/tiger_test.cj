package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.crypto.tiger.*
import hashlib4cj.*

@Test
class TigerTest <: HashesBaseTest {
    @TestCase
    func tiger3Rounds_test(): Unit {
        testAll(Tiger3Rounds())
    }
    @TestCase
    func tiger4Rounds_test(): Unit {
        testAll(TigerRounds4())
    }

        @TestCase
    func tiger2_test(): Unit {
        testAll(Tiger2())
    }
}
