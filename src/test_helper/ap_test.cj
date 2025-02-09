package hashlib4cj.test_helper

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.*
import hashlib4cj.*

@Test
class APTest <: HashesBaseTest {
    @TestCase
    func test_AP(): Unit {
        testAll(AP())
        // let hash = AP()
        // hash.transformBytes([1,1])
        // hash.transformBytes([])
        // @Expect(hash.transformFinal().toString(),"")
    }
}
