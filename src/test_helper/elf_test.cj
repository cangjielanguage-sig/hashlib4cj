package hashlib4cj.test_helper

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.*

@Test
class ELFTest <: HashesBaseTest {
    @TestCase
    func test_ELF(): Unit {
        testAll(ELF())
        // @Expect(ELF().computeAny(73913791).toString(),"")
        // let kk= AP().computeAny(21214321321).getBytes()
        // @Expect(kk.toString(),"")
    }
}
