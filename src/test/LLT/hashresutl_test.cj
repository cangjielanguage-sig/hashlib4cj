package hashlib4cj.test.LLT

import hashlib4cj.HashResult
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

    @TestCase
    public func testGetInt64(): Unit {
        let testData: Int64 = -64
        @Expect(HashResult(testData).getInt64(), testData)
    }
    @TestCase
    public func testToString() {
        let input: Array<Byte> = [0x12, 0x34, 0x56, 0x78, 0x9A, 0xBC, 0xDE, 0xF0]
        var expectedOutput = "123456789ABCDEF0"
        let retult = HashResult(input).toString()
        @Expect(retult,expectedOutput)
    }

    @TestCase
    public func testEquals(){
        let input1: Array<Byte> = [0x12, 0x34, 0x56, 0x78, 0x9A, 0xDE, 0xF0]
        let input2: Array<Byte> = [0x12, 0x34, 0x56, 0x78, 0x9A, 0xDE, 0xF0]
        @Expect(HashResult(input1).equals(HashResult(input2)),true)
    }

    @TestCase
    public func testGetHashCode(){
        let input1: Array<Byte> = [0x12, 0x34, 0x56, 0x78, 0x9A, 0xDE, 0xF0]
        let input2: Array<Byte> = [0x12, 0x34, 0x56, 0x78, 0x9A, 0xDE, 0xF0]
        @Expect(HashResult(input1).getHashCode(),HashResult(input2).getHashCode())
    }
}
