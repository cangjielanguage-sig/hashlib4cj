package hashlib4cj.test.LLT.toolkit_test

import std.unittest.*
import std.unittest.testmacro.*
import std.binary.*
import hashlib4cj.toolkit.*

@Test
public class BitConverterTest {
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

    @TestCase
    public func testRuneBitConverter(): Unit {
        let testData: Rune = '\u{0041}' // Unicode for 'A'
        let input: Array<Byte> = [65, 0, 0, 0]
        @Expect(getBytes(testData), input)
    }

    @TestCase
    public func testStringBitConverter(): Unit {
        let testData: String = "Hello"
        let input: Array<Byte> = [72, 101, 108, 108, 111]
        @Expect(getBytes(testData), input)
    }

    @TestCase
    public func testInt8BitConverter(): Unit {
        let testData: Int8 = -64
        let input: Array<Byte> = [192]
        @Expect(getBytes(testData), input)
    }

    @TestCase
    public func testInt16BitConverter(): Unit {
        let testData: Int16 = -64
        let input: Array<Byte> = [192, 255]
        @Expect(getBytes(testData), input)
    }

    @TestCase
    public func testInt32BitConverter(): Unit {
        let testData: Int32 = -64
        let input: Array<Byte> = [192, 255, 255, 255]
        @Expect(getBytes(testData), input)
    }

    @TestCase
    public func testInt64BitConverter(): Unit {
        let testData: Int64 = -64
        let input: Array<Byte> = [192, 255, 255, 255, 255, 255, 255, 255]
        @Expect(getBytes(testData), input)
    }

    @TestCase
    public func testUInt8BitConverter(): Unit {
        let testData: UInt8 = 64
        let input: Array<Byte> = [64]
        @Expect(getBytes(testData), input)
    }

    @TestCase
    public func testUInt16BitConverter(): Unit {
        let testData: UInt16 = 64
        let input: Array<Byte> = [64, 0]
        @Expect(getBytes(testData), input)
    }

    @TestCase
    public func testUInt32BitConverter(): Unit {
        let testData: UInt32 = 64
        let input: Array<Byte> = [64, 0, 0, 0]
        @Expect(getBytes(testData), input)
    }

    @TestCase
    public func testUInt64BitConverter(): Unit {
        let testData: UInt64 = 64
        let input: Array<Byte> = [64, 0, 0, 0, 0, 0, 0, 0]
        @Expect(getBytes(testData), input)
    }

    @TestCase
    public func testFloat32BitConverter(): Unit {
        let testData: Float32 = 1.23
        let input: Array<Byte> = [164, 112, 157, 63] // Little Endian representation of 1.23
        @Expect(getBytes(testData), input)
    }

    @TestCase
    public func testFloat64BitConverter(): Unit {
        let testData: Float64 = 1.23
        let input: Array<Byte> = [174, 71, 225, 122, 20, 174, 243, 63] // Little Endian representation of 1.23
        @Expect(getBytes(testData), input)
    }

    @TestCase
    public func testRunesArrayBitConverter(): Unit {
        let testData: Array<Rune> = [r'A', r'B', r'C']
        let input: Array<Byte> = [65, 0, 0, 0, 66, 0, 0, 0, 67, 0, 0, 0]
        @Expect(convertRunesToBytes(testData), input)
    }

    @TestCase
    public func testInt8ArrayBitConverter(): Unit {
        let testData: Array<Int8> = [-1, -2, -3]
        let input: Array<Byte> = [255, 254, 253]
        @Expect(convertInt8sToBytes(testData), input)
    }

    @TestCase
    public func testInt16ArrayBitConverter(): Unit {
        let testData: Array<Int16> = [-1, -2, -3]
        let input: Array<Byte> = [255, 255, 254, 255, 253, 255]
        @Expect(convertInt16sToBytes(testData), input)
    }

    @TestCase
    public func testInt32ArrayBitConverter(): Unit {
        let testData: Array<Int32> = [-1, -2, -3]
        let input: Array<Byte> = [255, 255, 255, 255, 254, 255, 255, 255, 253, 255, 255, 255]
        @Expect(convertInt32sToBytes(testData), input)
    }

    @TestCase
    public func testInt64ArrayBitConverter(): Unit {
        let testData: Array<Int64> = [-1, -2, -3]
        let input: Array<Byte> = [255, 255, 255, 255, 255, 255, 255, 255, 254, 255, 255, 255, 255, 255, 255, 255, 253,
            255, 255, 255, 255, 255, 255, 255]
        @Expect(convertInt64sToBytes(testData), input)
    }

    @TestCase
    public func testUInt8ArrayBitConverter(): Unit {
        let testData: Array<UInt8> = [1, 2, 3]
        let input: Array<Byte> = [1, 2, 3]
        @Expect(convertUInt8sToBytes(testData), input)
    }

    @TestCase
    public func testUInt16ArrayBitConverter(): Unit {
        let testData: Array<UInt16> = [1, 2, 3]
        let input: Array<Byte> = [1, 0, 2, 0, 3, 0]
        @Expect(convertUInt16sToBytes(testData), input)
    }

    @TestCase
    public func testUInt32ArrayBitConverter(): Unit {
        let testData: Array<UInt32> = [1, 2, 3]
        let input: Array<Byte> = [1, 0, 0, 0, 2, 0, 0, 0, 3, 0, 0, 0]
        @Expect(convertUInt32sToBytes(testData), input)
    }

    @TestCase
    public func testConvertBytesToUInt32_LittleEndian(): Unit {
        let testData: UInt32 = 0x12345678
        let bytes: Array<UInt8> = [0x78, 0x56, 0x34, 0x12]
        let result: UInt32 = convertBytesToUInt32(bytes)
        @Expect(result, testData)
    }

    @TestCase
    public func testConvertBytesToUInt32_LittleEndian_Boundary(): Unit {
        let testData: UInt32 = 0xFFFFFFFF
        let bytes: Array<UInt8> = [0xFF, 0xFF, 0xFF, 0xFF]
        let result: UInt32 = convertBytesToUInt32(bytes, index:0)
        @Expect(result, testData)
    }

    @TestCase
    public func testConvertBytesToUInt32_LittleEndian_Zero(): Unit {
        let testData: UInt32 = 0
        let bytes: Array<UInt8> = [0x00, 0x00, 0x00, 0x00]
        let result: UInt32 = convertBytesToUInt32(bytes)
        @Expect(result, testData)
    }

    @TestCase
    public func testConvertBytesToInt64_LittleEndian(): Unit {
        let testData: Int64 = -1
        let bytes: Array<UInt8> = [0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF]
        let result: Int64 = convertBytesToInt64(bytes, 0)
        @Expect(result, testData)
    }

    @TestCase
    public func testConvertBytesToInt64_LittleEndian_Positive(): Unit {
        let testData: Int64 = 0x123456789ABCDEF0
        let bytes: Array<UInt8> = getBytes(testData)
        let result: Int64 = convertBytesToInt64(bytes, 0)
        @Expect(result, testData)
    }

    @TestCase
    public func testConvertBytesToInt64_LittleEndian_Negative(): Unit {
        let testData: Int64 = -0x123456789ABCDEF0
        let bytes: Array<UInt8> = getBytes(testData)
        let result: Int64 = convertBytesToInt64(bytes, 0)
        @Expect(result, testData)
    }

    @TestCase
    public func testConvertBytesToUInt64_LittleEndian(): Unit {
        let testData: UInt64 = 0x123456789ABCDEF0
        let bytes: Array<UInt8> = [0xF0, 0xDE, 0xBC, 0x9A, 0x78, 0x56, 0x34, 0x12]
        let result: UInt64 = convertBytesToUInt64(bytes, 0)
        @Expect(result, testData)
    }

    @TestCase
    public func testConvertBytesToUInt64_LittleEndian_MaxValue(): Unit {
        let testData: UInt64 = 0xFFFFFFFFFFFFFFFF
        let bytes: Array<UInt8> = [0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF]
        let result: UInt64 = convertBytesToUInt64(bytes, 0)
        @Expect(result, testData)
    }

    @TestCase
    public func testConvertBytesToUInt64_LittleEndian_Zero(): Unit {
        let testData: UInt64 = 0
        let bytes: Array<UInt8> = [0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00]
        let result: UInt64 = convertBytesToUInt64(bytes, 0)
        @Expect(result, testData)
    }

    @TestCase
    public func testConvertUInt64sToBytes_MultipleElements(): Unit {
        // let length = 1000000 // 1百万个元素
        // let inputArray: Array<UInt64> = Array<UInt64>(length, repeat: 0)
        // for (i in 0..length) {
        //     inputArray[i] = UInt64(i)
        // }
        let inputArray: Array<UInt64> = [1, 2, 3]
        let result = convertUInt64sToBytes(inputArray, 0, 3)
        let expected: Array<Byte> = [1, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0]
        //@Expect(result, result)
        @Expect(result, expected)
    }
    @TestCase
    public func testUInt64ArrayBitConverter(): Unit {
        // let length = 1000000 // 1百万个元素
        // let inputArray: Array<UInt64> = Array<UInt64>(length, repeat: 0)
        // for (i in 0..length) {
        //     inputArray[i] = UInt64(i)
        // }
        let inputArray: Array<UInt64> = [1, 2, 3]
        let result = convertUInt64sToBytes(inputArray)
        let expected: Array<Byte> = [1, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0]
        //@Expect(result, result)
        @Expect(result, expected)
    }

    @TestCase
    public func testConvertUInt32sToBytesSwapOrder_SingleElement(): Unit {
        let inputArray: Array<UInt32> = [0x12345678]
        let result = convertUInt32sToBytesSwapOrder(inputArray)
        let expected: Array<UInt8> = [0x12, 0x34, 0x56, 0x78]
        @Expect(result, expected)
    }

    @TestCase
    public func testConvertUInt32sToBytesSwapOrder_MultipleElements(): Unit {
        let inputArray: Array<UInt32> = [0x12345678, 0x9ABCDEF0]
        let result = convertUInt32sToBytesSwapOrder(inputArray)
        let expected: Array<UInt8> = [0x12, 0x34, 0x56, 0x78, 0x9A, 0xBC, 0xDE, 0xF0]
        @Expect(result, expected)
    }

    @TestCase
    public func testConvertUInt32sToBytesSwapOrder_EmptyArray(): Unit {
        let inputArray: Array<UInt32> = []
        let result = convertUInt32sToBytesSwapOrder(inputArray)
        let expected: Array<UInt8> = []
        @Expect(result, expected)
    }

    @TestCase
    public func testConvertUInt32sToBytesSwapOrder_IndexOutOfBounds(): Unit {
        let inputArray: Array<UInt32> = [1, 2, 3]
        @ExpectThrows({
            convertUInt32sToBytesSwapOrder(inputArray, index: 3, length: 1)
        })
    }

    @TestCase
    public func testConvertUInt32sToBytesSwapOrder_LengthOutOfBounds(): Unit {
        let inputArray: Array<UInt32> = [1, 2, 3]
        @ExpectThrows({
            convertUInt32sToBytesSwapOrder(inputArray, index: 0, length: 4)
        })
    }
    @TestCase
    public func testConvertBytesToUInt32sSwapOrder_SingleElement(): Unit {
        let inputArray: Array<UInt8> = [0x78, 0x56, 0x34, 0x12]
        let result = convertBytesToUInt32sSwapOrder(inputArray, 0, 4)
        let expected: Array<UInt32> = [2018915346]
        @Expect(result, expected)
    }

    @TestCase
    public func testConvertBytesToUInt32sSwapOrder_MultipleElements(): Unit {
        let inputArray: Array<UInt8> = [0x78, 0x56, 0x34, 0x12, 0xF0, 0xDE, 0xBC, 0x9A]
        let result = convertBytesToUInt32sSwapOrder(inputArray, 0, 8)
        let expected: Array<UInt32> = [2018915346,4041129114]
        @Expect(result, expected)
    }

    @TestCase
    public func testConvertBytesToUInt32sSwapOrder_EmptyArray(): Unit {
        let inputArray: Array<UInt8> = []
        let result = convertBytesToUInt32sSwapOrder(inputArray, 0, 0)
        let expected: Array<UInt32> = []
        @Expect(result, expected)
    }

    @TestCase
    public func testConvertBytesToUInt32sSwapOrder_IndexOutOfBounds(): Unit {
        let inputArray: Array<UInt8> = [1, 2, 3, 4, 5, 6, 7, 8]
        @ExpectThrows({
            convertBytesToUInt32sSwapOrder(inputArray,  8, 4)
        })
    }

    @TestCase
    public func testConvertBytesToUInt32sSwapOrder_LengthNotMultipleOf4(): Unit {
        let inputArray: Array<UInt8> = [1, 2, 3, 4, 5, 6, 7]
        @ExpectThrows({
            convertBytesToUInt32sSwapOrder(inputArray,  0,  7)
        })
    }

    @TestCase
    public func testConvertUInt64ToBytesSwapOrder_SingleElement(): Unit {
        let input: UInt64 = 0x123456789ABCDEF0
        let result = Array<Byte>(8, repeat: 0)
        convertUInt64ToBytesSwapOrder(input,result, 0)
        let expected: Array<UInt8> = [0x12, 0x34, 0x56, 0x78, 0x9A, 0xBC, 0xDE, 0xF0]
        @Expect(result, expected)
    }

    @TestCase
    public func testConvertUInt64sToBytesSwapOrder_MultipleElements(): Unit {
        let inputArray: Array<UInt64> = [0x123456789ABCDEF0, 0x0FEDCBA987654321]
        let result = convertUInt64sToBytesSwapOrder(inputArray)
        let expected: Array<UInt8> = [
            0x12, 0x34, 0x56, 0x78, 0x9A, 0xBC, 0xDE, 0xF0,
            0x0F, 0xED, 0xCB, 0xA9, 0x87, 0x65, 0x43, 0x21
        ]
        @Expect(result, expected)
    }
}
