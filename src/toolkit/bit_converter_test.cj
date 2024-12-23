package hashlib4cj.toolkit

import std.unittest.*
import std.unittest.testmacro.*
import std.binary.*

@Test
public class BitConverterTest {
    //TODO 新的方式构建数组
    @TestCase
    public func testBoolBitConverter_True(): Unit {
        let input: Array<Byte> = [1]
        @Expect(getBytes(true),input)
    }

    @TestCase
    public func testBoolBitConverter_False(): Unit {
        let input: Array<Byte> = [0]
        @Expect(getBytes(true),input)
    }
    

    @TestCase
    public func testUInt64BitConverter(): Unit {
        let testData: UInt64 = 64
        let input: Array<Byte> = [64, 0, 0, 0, 0, 0, 0, 0]
        @Expect(getBytes(testData),input)
    }
    @TestCase
    public func testInt64BitConverter(): Unit {
        //TODO: 待新版本
        let testData: Int64 = -64
        let input: Array<Byte> = [192, 255, 255, 255, 255, 255, 255, 255]
        @Expect(getBytes(testData),input)
    }
}
