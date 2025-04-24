package hashlib4cj.test.HLT

import hashlib4cj.HashResult
import std.unittest.*
import std.unittest.testmacro.*
import std.random.Random
import hashlib4cj.extensions.*
import hashlib4cj.toolkit.*

@Test
public class HashResultTest {
    @TestCase
    public func testHashResult_Int32(): Unit {
        let random = Random()
        for (_ in 0..100) {
            let hashResult = HashResult(random.nextBytes(4))
            let res1 = convertBytesToUInt32s(hashResult.getBytes())[0]
            let res2 = hashResult.getUInt32()
            @Expect(res1, res2)
        }
    }

    @TestCase
    public func testHashResult_Int64(): Unit {
        let random = Random()
        for (_ in 0..100) {
            let hashResult = HashResult(random.nextBytes(8))
            let res1 = convertBytesToUInt64s(hashResult.getBytes())[0]
            let res2 = hashResult.getUInt64()
            @Expect(res1, res2)
        }
    }
}
