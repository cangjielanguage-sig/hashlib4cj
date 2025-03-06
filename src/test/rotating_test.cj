package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.Rotating
@Test
class RotatingTest <: HashesBaseTest {
    @TestCase
    func rotating_test(): Unit {
        testAll(Rotating())
    }
}