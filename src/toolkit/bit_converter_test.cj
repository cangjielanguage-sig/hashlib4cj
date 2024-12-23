package hashlib4cj.toolkit

import std.unittest.*
import std.unittest.testmacro.*
import std.binary.*

@Test
public class BitConverterTest {
    // Boolean tests
    @TestCase
    public func testBoolBitConverter_True(): Unit {
        let input: Array<Byte> = [1]
        @Expect(getBytes(true), input)
    }

    @TestCase
    public func testBoolBitConverter_False(): Unit {
        let input: Array<Byte> = [0]
        @Expect(getBytes(false), input)
    }

    // Rune tests
    @TestCase
    public func testRuneBitConverter(): Unit {
        let testData: Rune = '\u{0041}' // Unicode for 'A'
        let input: Array<Byte> = [65, 0, 0, 0]
        @Expect(getBytes(testData), input)
    }

    // String tests
    @TestCase
    public func testStringBitConverter(): Unit {
        let testData: String = "Hello"
        let input: Array<Byte> = [72, 101, 108, 108, 111]
        @Expect(getBytes(testData), input)
    }

    // Int8 tests
    @TestCase
    public func testInt8BitConverter(): Unit {
        let testData: Int8 = -64
        let input: Array<Byte> = [192]
        @Expect(getBytes(testData), input)
    }

    // Int16 tests
    @TestCase
    public func testInt16BitConverter(): Unit {
        let testData: Int16 = -64
        let input: Array<Byte> = [192, 255]
        @Expect(getBytes(testData), input)
    }

    // Int32 tests
    @TestCase
    public func testInt32BitConverter(): Unit {
        let testData: Int32 = -64
        let input: Array<Byte> = [192, 255, 255, 255]
        @Expect(getBytes(testData), input)
    }

    // Int64 tests
    @TestCase
    public func testInt64BitConverter(): Unit {
        let testData: Int64 = -64
        let input: Array<Byte> = [192, 255, 255, 255, 255, 255, 255, 255]
        @Expect(getBytes(testData), input)
    }

    // UInt8 tests
    @TestCase
    public func testUInt8BitConverter(): Unit {
        let testData: UInt8 = 64
        let input: Array<Byte> = [64]
        @Expect(getBytes(testData), input)
    }

    // UInt16 tests
    @TestCase
    public func testUInt16BitConverter(): Unit {
        let testData: UInt16 = 64
        let input: Array<Byte> = [64, 0]
        @Expect(getBytes(testData), input)
    }

    // UInt32 tests
    @TestCase
    public func testUInt32BitConverter(): Unit {
        let testData: UInt32 = 64
        let input: Array<Byte> = [64, 0, 0, 0]
        @Expect(getBytes(testData), input)
    }

    // UInt64 tests
    @TestCase
    public func testUInt64BitConverter(): Unit {
        let testData: UInt64 = 64
        let input: Array<Byte> = [64, 0, 0, 0, 0, 0, 0, 0]
        @Expect(getBytes(testData), input)
    }


    // Float32 tests
    @TestCase
    public func testFloat32BitConverter(): Unit {
        let testData: Float32 = 1.23
        let input: Array<Byte> = [154, 153, 157, 63] // Little Endian representation of 1.23
        @Expect(getBytes(testData), input)
    }

    // Float64 tests
    @TestCase
    public func testFloat64BitConverter(): Unit {
        let testData: Float64 = 1.23
        let input: Array<Byte> = [174, 71, 225, 122, 20, 174, 243, 63] // Little Endian representation of 1.23
        @Expect(getBytes(testData), input)
    }

    // Array<Rune> tests
    @TestCase
    public func testRunesArrayBitConverter(): Unit {
        let testData: Array<Rune> = [r'A', r'B', r'C']
        let input: Array<Byte> = [65, 0, 0, 0, 66, 0, 0, 0, 67, 0, 0, 0]
        @Expect(convertRunesToBytes(testData), input)
    }

    // Array<Int8> tests
    @TestCase
    public func testInt8ArrayBitConverter(): Unit {
        let testData: Array<Int8> = [-1, -2, -3]
        let input: Array<Byte> = [255, 254, 253]
        @Expect(convertInt8sToBytes(testData), input)
    }

    // Array<Int16> tests
    @TestCase
    public func testInt16ArrayBitConverter(): Unit {
        let testData: Array<Int16> = [-1, -2, -3]
        let input: Array<Byte> = [255, 255, 254, 255, 253, 255]
        @Expect(convertInt16sToBytes(testData), input)
    }

    // Array<Int32> tests
    @TestCase
    public func testInt32ArrayBitConverter(): Unit {
        let testData: Array<Int32> = [-1, -2, -3]
        let input: Array<Byte> = [255, 255, 255, 255, 254, 255, 255, 255, 253, 255, 255, 255]
        @Expect(convertInt32sToBytes(testData), input)
    }

    // Array<Int64> tests
    @TestCase
    public func testInt64ArrayBitConverter(): Unit {
        let testData: Array<Int64> = [-1, -2, -3]
        let input: Array<Byte> = [255, 255, 255, 255, 255, 255, 255, 255, 254, 255, 255, 255, 255, 255, 255, 255, 253, 255, 255, 255, 255, 255, 255, 255]
        @Expect(convertInt64sToBytes(testData), input)
    }

    // Array<UInt8> tests
    @TestCase
    public func testUInt8ArrayBitConverter(): Unit {
        let testData: Array<UInt8> = [1, 2, 3]
        let input: Array<Byte> = [1, 2, 3]
        @Expect(convertUInt8sToBytes(testData), input)
    }

    // Array<UInt16> tests
    @TestCase
    public func testUInt16ArrayBitConverter(): Unit {
        let testData: Array<UInt16> = [1, 2, 3]
        let input: Array<Byte> = [1, 0, 2, 0, 3, 0]
        @Expect(convertUInt16sToBytes(testData), input)
    }

    // Array<UInt32> tests
    @TestCase
    public func testUInt32ArrayBitConverter(): Unit {
        let testData: Array<UInt32> = [1, 2, 3]
        let input: Array<Byte> = [1, 0, 0, 0, 2, 0, 0, 0, 3, 0, 0, 0]
        @Expect(convertUInt32sToBytes(testData), input)
    }

    // Array<UInt64> tests
    @TestCase
    public func testUInt64ArrayBitConverter(): Unit {
        let testData: Array<UInt64> = [1, 2, 3]
        let input: Array<Byte> = [1, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0]
        @Expect(convertUInt64sToBytes(testData), input)
    }
}
