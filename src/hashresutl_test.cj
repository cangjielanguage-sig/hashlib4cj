package hashlib4cj

import std.unittest.*
import std.unittest.testmacro.*

@Test
public class HashResultTest {
    @TestCase
    public func testGetUInt32(): Unit {
        let testData: UInt32 = 32
        @Expect(HashResult(testData).getUInt32(), testData)
    }

    @TestCase
    public func testGetInt32(): Unit {
        let testData: Int32 = -32
        @Expect(HashResult(testData).getInt32(), testData)
    }

    @TestCase
    public func testGetUInt64(): Unit {
        let testData: UInt64 = 64
        @Expect(HashResult(testData).getUInt64(), testData)
    }

    // @TestCase
    // public func testGetInt64(): Unit {
    //     let testData: Int64 = -64
    //     @Expect(HashResult(testData).getInt64(), testData)
    // }
}
