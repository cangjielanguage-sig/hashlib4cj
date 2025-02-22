package hashlib4cj.test_helper

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.Bernstein

@Test
class BernsteinTest <: HashesBaseTest {
    @TestCase
    func bernstein_test(): Unit {
        // TODO 可能是访问性问题导致的
        testAll(Bernstein())
    }
}
