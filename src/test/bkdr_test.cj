package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.BKDR

@Test
class BKDRTest <: HashesBaseTest {
    @TestCase
    func bkdr_test(): Unit {
        testAll(BKDR())
        // @Expect(ELF().computeAny(73913791).toString(),"")
        // let kk= AP().computeAny(21214321321).getBytes()
        // @Expect(kk.toString(),"")
    }
}