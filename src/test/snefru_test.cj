package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.crypto.snefru.*
import hashlib4cj.*

@Test
class SnefruTest <: HashesBaseTest {
    @TestCase
    func snefruRounds4Size128_test(): Unit {
        testAll(SnefruRounds4Size128())
    }
    
    @TestCase
    func snefruRounds4Size256_test(): Unit {
        testAll(SnefruRounds4Size256())
    }

    @TestCase
    func snefruRounds8Size128_test(): Unit {
        testAll(SnefruRounds8Size128())
    }

    @TestCase
    func snefruRound84Size256_test(): Unit {
        testAll(SnefruRounds8Size256())
    }
}