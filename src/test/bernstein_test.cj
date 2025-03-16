package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.Bernstein

// TODO 模板单元测试和单元测试似乎只能处于同一包中，否则无法通过编译
@Test
class BernsteinTest <: HashesBaseTest {
    @TestCase
    func bernstein_test(): Unit {
        testAll(Bernstein())
    }
}
