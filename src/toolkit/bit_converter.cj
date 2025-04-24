package hashlib4cj.toolkit

import std.binary.*
import std.io.*
import std.reflect.TypeInfo

// TODO 暂不启用
// @When[debug]
// func check<T>(inputData: Array<T>, inputSize: Int64, outputSize: Int64) {
//     if (inputData.size * inputSize % outputSize != 0) {
//         throw Exception("The input data cannot be sliced into the specified number of bytes.")
//     }
// }

public func convertToBytes(inputData: Any): Array<Byte> {
    return match (inputData) {
        case value: Bool => getBytes(value)
        case value: Rune => getBytes(value)
        case value: String => getBytes(value)

        case value: Int8 => getBytes(value)
        case value: Int16 => getBytes(value)
        case value: Int32 => getBytes(value)
        case value: Int64 => getBytes(value)

        case value: UInt8 => getBytes(value)
        case value: UInt16 => getBytes(value)
        case value: UInt32 => getBytes(value)
        case value: UInt64 => getBytes(value)

        // case value: Float16 => getBytes(value)
        case value: Float32 => getBytes(value)
        case value: Float64 => getBytes(value)

        case value: Array<Rune> => convertRunesToBytes(value)

        case value: Array<Int8> => convertInt8sToBytes(value)
        case value: Array<Int16> => convertInt16sToBytes(value)
        case value: Array<Int32> => convertInt32sToBytes(value)
        case value: Array<Int64> => convertInt64sToBytes(value)
        case value: Array<UInt8> => convertUInt8sToBytes(value)
        case value: Array<UInt16> => convertUInt16sToBytes(value)
        case value: Array<UInt32> => convertUInt32sToBytes(value)
        case value: Array<UInt64> => convertUInt64sToBytes(value)

        // case value: Array<Float16> => convertFloat16sToBytes(value)
        case value: Array<Float32> => convertFloat32sToBytes(value)
        case value: Array<Float64> => convertFloat64sToBytes(value)

        case _ => throw Exception("Unsupported type ${TypeInfo.of(inputData)}")
    }
}

// Bool
public func getBytes(value: Bool): Array<Byte> {
    return match (value) {
        case true => [1]
        case false => [0]
    }
}

// Rune
public func getBytes(value: Rune): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<UInt32>()), repeat: 0)
    UInt32(value).writeLittleEndian(buffer)
    return buffer
}

// String
public func getBytes(value: String): Array<Byte> {
    return value.toArray()
}

// Int8
public func getBytes(value: Int8): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<Int8>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

// Int16
public func getBytes(value: Int16): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<Int16>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

// Int32
public func getBytes(value: Int32): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<Int32>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

// Int64
public func getBytes(value: Int64): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<Int64>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

// UInt8
public func getBytes(value: UInt8): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<UInt8>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

// UInt16
public func getBytes(value: UInt16): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<UInt16>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

// UInt32
public func getBytes(value: UInt32): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<UInt32>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

// UInt64
public func getBytes(value: UInt64): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<UInt64>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

// Float32
public func getBytes(value: Float32): Array<Byte> {
    let buffer = Array<Byte>(4, repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

// Float64
public func getBytes(value: Float64): Array<Byte> {
    let buffer = Array<Byte>(8, repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

// Rune Array
public func convertRunesToBytes(inputArray: Array<Rune>): Array<Byte> {
    let ByteBuffer = ByteBuffer(Int64(sizeOf<UInt32>()) * inputArray.size)
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

// Int8 Array
public func convertInt8sToBytes(inputArray: Array<Int8>): Array<Byte> {
    var bytes = Array<Byte>(Int64(sizeOf<Int8>()) * inputArray.size, repeat: 0)
    blockCopy(inputArray, 0, bytes, 0, bytes.size)
    return bytes
}

// Int16 Array
public func convertInt16sToBytes(inputArray: Array<Int16>): Array<Byte> {
    var bytes = Array<Byte>(Int64(sizeOf<Int16>()) * inputArray.size, repeat: 0)
    blockCopy(inputArray, 0, bytes, 0, bytes.size)
    return bytes
}

// Int32 Array
public func convertInt32sToBytes(inputArray: Array<Int32>): Array<Byte> {
    var bytes = Array<Byte>(Int64(sizeOf<Int32>()) * inputArray.size, repeat: 0)
    blockCopy(inputArray, 0, bytes, 0, bytes.size)
    return bytes
}

// Int64 Array
public func convertInt64sToBytes(inputArray: Array<Int64>): Array<Byte> {
    var bytes = Array<Byte>(Int64(sizeOf<Int64>()) * inputArray.size, repeat: 0)
    blockCopy(inputArray, 0, bytes, 0, bytes.size)
    return bytes
}

public func convertUInt64sToBytes(inputArray: Array<UInt64>, index: Int64, length: Int64): Array<Byte> {
    var result = Array<Byte>(inputArray.size * 8, repeat: 0)
    blockCopy(inputArray, index * 8, result, 0, length * 8)
    return result
}

// UInt8 Array
public func convertUInt8sToBytes(inputArray: Array<UInt8>): Array<Byte> {
    return inputArray
}

// UInt16 Array
public func convertUInt16sToBytes(inputArray: Array<UInt16>): Array<Byte> {
    var bytes = Array<Byte>(Int64(sizeOf<Int16>()) * inputArray.size, repeat: 0)
    blockCopy(inputArray, 0, bytes, 0, bytes.size)
    return bytes
}

// UInt32 Array
public func convertUInt32sToBytes(
    inputArray: Array<UInt32>,
    index!: Int64 = 0,
    length!: Int64 = inputArray.size
): Array<Byte> {
    var result = Array<Byte>(length * Int64(sizeOf<UInt32>()), repeat: 0)
    blockCopy(inputArray, index * Int64(sizeOf<UInt32>()), result, 0, length * 4)
    return result
}

// UInt64 Array
public func convertUInt64sToBytes(inputArray: Array<UInt64>): Array<Byte> {
    var bytes = Array<Byte>(Int64(sizeOf<UInt64>()) * inputArray.size, repeat: 0)
    blockCopy(inputArray, 0, bytes, 0, bytes.size)
    return bytes
}

// Float32 Array
public func convertFloat32sToBytes(inputArray: Array<Float32>): Array<Byte> {
    var bytes = Array<Byte>(4 * inputArray.size, repeat: 0)
    blockCopy(inputArray, 0, bytes, 0, bytes.size)
    return bytes
}

// Float64 Array
public func convertFloat64sToBytes(inputArray: Array<Float64>): Array<Byte> {
    var bytes = Array<Byte>(8 * inputArray.size, repeat: 0)
    blockCopy(inputArray, 0, bytes, 0, bytes.size)
    return bytes
}

// UInt64 to Bytes
public func convertUInt64ToBytes(
    src: UInt64,
    dst: Array<UInt8>,
    index: Int64
): Array<Byte> {
    getBytes(src).copyTo(dst, 0, index, 8)
    return dst
}

public func convertUInt64ToBytes(src: UInt64): Array<Byte> {
    convertUInt64ToBytes(src, Array<UInt8>(8, repeat: 0), 0)
}

// Bytes to UInt32
public func convertBytesToUInt32s(
    bytes: Array<UInt8>,
    index!: Int = 0,
    length!: Int = bytes.size
): Array<UInt32> {
    if (index < 0 || index >= bytes.size || length < 0 || index + length > bytes.size) {
        throw IllegalArgumentException(
            "Invalid parameters,index: ${index}, length: ${length}, inputArray.size: ${bytes.size}.")
    }

    let resultLength = length / 4
    if (resultLength * 4 != length) {
        throw IllegalArgumentException("length must be a multiple of 4")
    }

    let result: Array<UInt32> = Array<UInt32>(resultLength, repeat: 0)
    // let size = length / 8
    convertBytesToUInt32s(bytes, index, length, result)
    return result
    // for (i in 0..resultLength) {
    //     let byte_index = index + i * 4
    //     result[i] = UInt32(inputArray[byte_index]) | (UInt32(inputArray[byte_index + 1]) << 8) | (UInt32(inputArray[byte_index +
    //             2]) << 16) | (UInt32(inputArray[byte_index + 3]) << 24)
    // }
    // return result
}

public func convertBytesToUInt32s(
    inputArray: Array<UInt8>,
    index: Int,
    length: Int,
    outputArray: Array<UInt32>
): Unit {
    blockCopy(inputArray, index, outputArray, 0, length)
}

public func convertBytesToUInt32(bytes: Array<UInt8>, index!: Int = 0): UInt32 {
    return (UInt32(bytes[index + 3]) << 24) | (UInt32(bytes[index + 2]) << 16) | (UInt32(bytes[index + 1]) << 8) |
        UInt32(bytes[index])
}

// Bytes to UInt64
public func convertBytesToUInt64(bytes: Array<UInt8>, index: Int): UInt64 {
    return (UInt64(bytes[index + 7]) << 56) | (UInt64(bytes[index + 6]) << 48) | (UInt64(bytes[index + 5]) << 40) | (UInt64(bytes[index +
            4]) << 32) | (UInt64(bytes[index + 3]) << 24) | (UInt64(bytes[index + 2]) << 16) | (UInt64(bytes[index + 1]) << 8) |
        UInt64(bytes[index])
}

// Bytes to Int64
public func convertBytesToInt64(bytes: Array<UInt8>, index: Int): Int64 {
    // Debug.Assert(index >= 0)
    // Debug.Assert(index + 8 <= bytes.Length)
    return (Int64(bytes[index + 7]) << 56) | (Int64(bytes[index + 6]) << 48) | (Int64(bytes[index + 5]) << 40) | (Int64(bytes[index +
            4]) << 32) | (Int64(bytes[index + 3]) << 24) | (Int64(bytes[index + 2]) << 16) | (Int64(bytes[index + 1]) <<
        8) | Int64(bytes[index])
}

public func convertBytesToUInt64SwapOrder(bytes: Array<UInt8>, index: Int): UInt64 {
    return (UInt64(bytes[index]) << 56) | (UInt64(bytes[index + 1]) << 48) | (UInt64(bytes[index + 2]) << 40) | (UInt64(bytes[index +
            3]) << 32) | (UInt64(bytes[index + 4]) << 24) | (UInt64(bytes[index + 5]) << 16) | (UInt64(bytes[index + 6]) << 8) |
        UInt64(bytes[index + 7])
}

public func convertBytesToUInt64s(bytes: Array<UInt8>, inIndex: Int, length: Int, output: Array<UInt64>, outIndex: Int): Unit {
    blockCopy(bytes, inIndex, output, outIndex * 8, length)
}

public func convertBytesToUInt64s(bytes: Array<UInt8>, index!: Int = 0, length!: Int = bytes.size): Array<UInt64> {
    let size = length / 8
    let result: Array<UInt64> = Array<UInt64>(size, repeat: 0)
    convertBytesToUInt64s(bytes, index, length, result, 0)
    return result
}

// Swap Order
@OverflowWrapping
public func convertUInt32sToBytesSwapOrder(
    inputArray: Array<UInt32>,
    index!: Int = 0,
    length!: Int = inputArray.size
): Array<UInt8> {
    var index_ = index
    var result: Array<UInt8> = Array<UInt8>(length * 4, repeat: 0)
    var j: Int = 0
    for (_ in 0..length) {
        let value: UInt32 = inputArray[index_]
        result[j] = UInt8(value >> 24)
        j += 1
        result[j] = UInt8(value >> 16)
        j += 1
        result[j] = UInt8(value >> 8)
        j += 1
        result[j] = UInt8(value)
        j += 1
        index_ += 1
    }
    return result
}

public func convertBytesToUInt32sSwapOrder(
    inputArray: Array<UInt8>,
    index: Int,
    length: Int
): Array<UInt32> {
    if (inputArray.size == 0) {
        return Array<UInt32>()
    }
    var result: Array<UInt32> = Array<UInt32>(length / 4, repeat: 0)
    convertBytesToUInt32sSwapOrder(inputArray, index, length, result, 0)
    return result
}

public func convertBytesToUInt32sSwapOrder(inputArray: Array<UInt8>, indexIn: Int, length: Int, result: Array<UInt32>,
    indexOut: Int) {
    var indexOut_ = indexOut
    var length_ = length
    var indexIn_ = indexIn

    if (indexIn_ < 0 || indexIn_ >= inputArray.size) {
        throw Exception("Invalid index: index is out of range.")
    }
    if (length_ < 0 || indexIn_ + length_ > inputArray.size) {
        throw Exception("Invalid length: length is out of range.")
    }
    if (indexOut_ < 0 || indexOut_ + (length_ / 4) > result.size) {
        throw Exception("Invalid indexOut: indexOut is out of range.")
    }

    while (length_ > 0) {
        if (length_ < 4) {
            throw Exception("Invalid length: not enough bytes to form a UInt32.")
        }
        result[indexOut_] = ((UInt32(inputArray[indexIn_]) << 24) | (UInt32(inputArray[indexIn_ + 1]) << 16) | (UInt32(inputArray[indexIn_ +
                2]) << 8) | UInt32(inputArray[indexIn_ + 3]))
        indexOut_ += 1
        indexIn_ += 4
        length_ -= 4
    }
}

@OverflowWrapping
public func convertBytesToUInt32SwapOrder(inputArray: Array<Byte>, index: Int): UInt32 {
    return ((UInt32(inputArray[index]) << 24) | (UInt32(inputArray[index + 1]) << 16) | (UInt32(inputArray[index + 2]) << 8) |
        UInt32(inputArray[index + 3]))
}

@OverflowWrapping
public func convertUInt64ToBytesSwapOrder(
    input: UInt64,
    output: Array<UInt8>,
    index: Int
): Unit {
    output[index] = UInt8(input >> 56)
    output[index + 1] = UInt8(input >> 48)
    output[index + 2] = UInt8(input >> 40)
    output[index + 3] = UInt8(input >> 32)
    output[index + 4] = UInt8(input >> 24)
    output[index + 5] = UInt8(input >> 16)
    output[index + 6] = UInt8(input >> 8)
    output[index + 7] = UInt8(input)
}

@OverflowWrapping
public func convertUInt64sToBytesSwapOrder(
    inputArray: Array<UInt64>,
    index!: Int = 0,
    length!: Int = inputArray.size
): Array<UInt8> {
    var index_ = index
    var result: Array<UInt8> = Array<UInt8>(length * 8, repeat: 0)

    var j: Int = 0
    for (_ in 0..length) {
        let value: UInt64 = inputArray[index_]
        result[j] = UInt8(value >> 56)
        j += 1
        result[j] = UInt8(value >> 48)
        j += 1
        result[j] = UInt8(value >> 40)
        j += 1
        result[j] = UInt8(value >> 32)
        j += 1
        result[j] = UInt8(value >> 24)
        j += 1
        result[j] = UInt8(value >> 16)
        j += 1
        result[j] = UInt8(value >> 8)
        j += 1
        result[j] = UInt8(value)
        j += 1
        index_ += 1
    }
    return result
}

@OverflowWrapping
public func convertBytesToUInt64sSwapOrder(
    inputArray: Array<UInt8>,
    index: Int,
    length: Int
): Array<UInt64> {
    if (inputArray.size == 0) {
        return Array<UInt64>()
    }
    if (length % 8 != 0) {
        throw Exception("Invalid length: must be multiple of 8")
    }
    
    let size = length / 8
    var result = Array<UInt64>(size, repeat: 0)
    convertBytesToUInt64sSwapOrder(inputArray, index, length, result, 0)
    return result
}

@OverflowWrapping
public func convertBytesToUInt64sSwapOrder(
    inputArray: Array<UInt8>,
    indexIn: Int,
    length: Int,
    output: Array<UInt64>,
    indexOut: Int
): Unit {
    if (indexIn < 0 || indexIn + length > inputArray.size) {
        throw Exception("Input index out of range")
    }
    if (indexOut < 0 || indexOut + (length / 8) > output.size) {
        throw Exception("Output index out of range")
    }
    if (length % 8 != 0) {
        throw Exception("Length must be multiple of 8")
    }

    var i = indexIn
    var j = indexOut
    let end = indexIn + length
    while (i < end) {
        output[j] = convertBytesToUInt64SwapOrder(inputArray, i)
        i += 8
        j += 1
    }
}