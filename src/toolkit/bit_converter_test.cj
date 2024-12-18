package hashlib4cj.toolkit

import std.unittest.*
import std.unittest.testmacro.*
import std.binary.*

@Test
public class BitConverterTest {
    @TestCase
    public func testBoolBitConverter(): Unit {
        @Expect(getBytes(true),Array<Byte>([1]))
    }

    @TestCase
    public func testUInt64BitConverter(): Unit {
        let testData: UInt64 = 64
        @Expect(getBytes(testData),Array<Byte>([64,0,0,0,0,0,0,0]))
    }
    // @TestCase
    // public func testInt64BitConverter(): Unit {
    //     //TODO: 待新版本
    //     let testData:Int64 = -64
    //     @Expect(getBytes(testData),Array<Byte>([192,255,255,255,255,255,255,255]))
    // }

    // @TestCase
    // public func convertBytesToHexString_WithGrouping(): Unit {
        
    // }
}
