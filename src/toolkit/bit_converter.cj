package hashlib4cj.toolkit

import std.binary.*
import std.io.*
import std.reflect.TypeInfo

// TODO 暂不启用
// @When[debug]
func check<T>(inputData: Array<T>, inputSize: Int64, outputSize: Int64) {
    if (inputData.size * inputSize % outputSize != 0) {
        throw Exception("The input data cannot be sliced into the specified number of bytes.")
    }
}
//TODO 1.BlockCopy改造原有函数尚未全部完成 2.调整管理策略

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

public func getBytes(value: Bool): Array<Byte> {
    return match (value) {
        case true => [1]
        case false => [0]
    }
}

// Rune占用的字节数和UInt32一致，4字节
public func getBytes(value: Rune): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<UInt32>()), repeat: 0)
    UInt32(value).writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: String): Array<Byte> {
    return value.toArray()
}

public func getBytes(value: Int8): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<Int8>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: Int16): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<Int16>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: Int32): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<Int32>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: Int64): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<Int64>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: UInt8): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<UInt8>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: UInt16): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<UInt16>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: UInt32): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<UInt32>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: UInt64): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<UInt64>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

// HACK Float16暂不支持
// public func getBytes(value: Float16): Array<Byte> {
//     let buffer = Array<Byte>(2, repeat: 0)
//     value.writeLittleEndian(buffer)
//     return buffer
// }

public func getBytes(value: Float32): Array<Byte> {
    let buffer = Array<Byte>(4, repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: Float64): Array<Byte> {
    let buffer = Array<Byte>(8, repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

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

public func convertRunesToBytes(inputArray: Array<Rune>): Array<Byte> {
    let ByteBuffer = ByteBuffer(Int64(sizeOf<UInt32>()) * inputArray.size)
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

public func convertInt8sToBytes(inputArray: Array<Int8>): Array<Byte> {
    let ByteBuffer = ByteBuffer(Int64(sizeOf<Int8>()) * inputArray.size)
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

public func convertInt16sToBytes(inputArray: Array<Int16>): Array<Byte> {
    let ByteBuffer = ByteBuffer(Int64(sizeOf<Int16>()) * inputArray.size)
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

public func convertInt32sToBytes(inputArray: Array<Int32>): Array<Byte> {
    let ByteBuffer = ByteBuffer(Int64(sizeOf<Int32>()) * inputArray.size)
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

public func convertInt64sToBytes(inputArray: Array<Int64>): Array<Byte> {
    let ByteBuffer = ByteBuffer(Int64(sizeOf<Int64>()) * inputArray.size)
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

public func convertUInt64sToBytes(inputArray: Array<UInt64>, index: Int64, length: Int64): Array<Byte> {
    var result = Array<Byte>(inputArray.size * 8, repeat: 0)
    blockCopy(inputArray, index * 8, result, 0, length * 8)
    return result
}

public func convertUInt32sToBytes(
    inputArray: Array<UInt32>,
    index!: Int64 = 0,
    length!: Int64 = inputArray.size
): Array<Byte> {
    var result = Array<Byte>(length * 4, repeat: 0)
    blockCopy(inputArray, index * 4, result, 0, length * 4)
    return result
}

public func convertUInt8sToBytes(inputArray: Array<UInt8>): Array<Byte> {
    let ByteBuffer = ByteBuffer(Int64(sizeOf<UInt8>()) * inputArray.size)
    ByteBuffer.write(inputArray)
    return ByteBuffer.bytes()
}

// HACK 用于性能对比
public func convertUInt16sToBytes(inputArray: Array<UInt16>): Array<Byte> {
    let ByteBuffer = ByteBuffer(Int64(sizeOf<UInt16>()) * inputArray.size)
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

// public func convertUInt32sToBytes(inputArray: Array<UInt32>): Array<Byte> {
//     let ByteBuffer = ByteBuffer(Int64(sizeOf<UInt32>()) * inputArray.size)
//     for (part in inputArray) {
//         ByteBuffer.write(getBytes(part))
//     }
//     return ByteBuffer.bytes()
// }

public func convertUInt64sToBytes(inputArray: Array<UInt64>): Array<Byte> {
    let ByteBuffer = ByteBuffer(Int64(sizeOf<UInt64>()) * inputArray.size)
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

// public func convertFloat16sToBytes(inputArray: Array<Float16>): Array<Byte> {
//     let ByteBuffer = ByteBuffer(2 * inputArray.size)
//     for (part in inputArray) {
//         ByteBuffer.write(getBytes(part))
//     }
//     return ByteBuffer.bytes()
// }

public func convertFloat32sToBytes(inputArray: Array<Float32>): Array<Byte> {
    let ByteBuffer = ByteBuffer(4 * inputArray.size)
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

public func convertFloat64sToBytes(inputArray: Array<Float64>): Array<Byte> {
    let ByteBuffer = ByteBuffer(8 * inputArray.size)
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

// public func convertBytesToUInt32s(inputArray: Array<Byte>, index: Int64, length: Int64): Array<UInt32> {
//     var size = -1
//     if (length == -1) {
//         size = inputArray.size
//     }
//     var arr = Array<UInt32>(size / 4, repeat: 0)
//     for (i in 0..size) {
//     }
//     return arr
// }

public func convertBytesToUInt32s(
    inputArray: Array<UInt8>,
    index: Int,
    length!: Int = inputArray.size
): Array<UInt32> {
    // var length = length
    // if (length == -1) {
    //     length = inputArray.size
    // }

    // 检查参数有效性
    if (index < 0 || index >= inputArray.size || length < 0 || index + length > inputArray.size) {
        throw IllegalArgumentException(
            "Invalid parameters,index: ${index}, length: ${length}, inputArray.size: ${inputArray.size}.")
    }

    let resultLength = length / 4
    if (resultLength * 4 != length) {
        throw IllegalArgumentException("length must be a multiple of 4")
    }

    let result: Array<UInt32> = Array<UInt32>(resultLength, repeat: 0)
    for (i in 0..resultLength) {
        let byte_index = index + i * 4
        result[i] = UInt32(inputArray[byte_index]) | (UInt32(inputArray[byte_index + 1]) << 8) | (UInt32(inputArray[byte_index +
                2]) << 16) | (UInt32(inputArray[byte_index + 3]) << 24)
    }
    return result
}

public func convertBytesToUInt32s(
    inputArray: Array<UInt8>,
    index: Int,
    length: Int,
    outputArray: Array<UInt32>
): Unit {
    //TODO Check
    blockCopy(inputArray, index, outputArray, 0, length)
}

public func convertBytesToUInt32(bytes: Array<UInt8>, index!: Int = 0): UInt32 {
    // Debug.Assert(index >= 0)
    // Debug.Assert(index + 4 <= bytes.Length)
    return (UInt32(bytes[index + 3]) << 24) | (UInt32(bytes[index + 2]) << 16) | (UInt32(bytes[index + 1]) << 8) |
        UInt32(bytes[index])
}

public func convertBytesToInt64(bytes: Array<UInt8>, index: Int): Int64 {
    // Debug.Assert(index >= 0)
    // Debug.Assert(index + 8 <= bytes.Length)
    return (Int64(bytes[index + 7]) << 56) | (Int64(bytes[index + 6]) << 48) | (Int64(bytes[index + 5]) << 40) | (Int64(bytes[index +
            4]) << 32) | (Int64(bytes[index + 3]) << 24) | (Int64(bytes[index + 2]) << 16) | (Int64(bytes[index + 1]) <<
        8) | Int64(bytes[index])
}

public func convertBytesToUInt64(bytes: Array<UInt8>, index: Int): UInt64 {
    return (UInt64(bytes[index + 7]) << 56) | (UInt64(bytes[index + 6]) << 48) | (UInt64(bytes[index + 5]) << 40) | (UInt64(bytes[index +
            4]) << 32) | (UInt64(bytes[index + 3]) << 24) | (UInt64(bytes[index + 2]) << 16) | (UInt64(bytes[index + 1]) <<
        8) | UInt64(bytes[index])
}

public func convertBytesToUInt64SwapOrder(bytes: Array<UInt8>, index: Int): UInt64 {
    return (UInt64(bytes[index]) << 56) | (UInt64(bytes[index + 1]) << 48) | (UInt64(bytes[index + 2]) << 40) | (UInt64(bytes[index +
            3]) << 32) | (UInt64(bytes[index + 4]) << 24) | (UInt64(bytes[index + 5]) << 16) | (UInt64(bytes[index + 6]) <<
        8) | UInt64(bytes[index + 7])
}

public func convertBytesToUInt64s(bytes: Array<UInt8>, inIndex: Int, length: Int, output: Array<UInt64>, outIndex: Int): Unit {
    //TODO debug check
    blockCopy(bytes, inIndex, output, outIndex * 8, length)
}
//HACK -1尚未确定解决方案
public func convertBytesToUInt64s(bytes: Array<UInt8>, inIndex: Int, length: Int): Array<UInt64> {
    let size = length / 8
    let result: Array<UInt64> = Array<UInt64>(size, repeat: 0)
    convertBytesToUInt64s(bytes, inIndex, length, result, 0)
    return result
}

@OverflowWrapping
public func convertUInt32sToBytesSwapOrder(
    inputArray: Array<UInt32>,
    index!: Int = 0,
    length!: Int = inputArray.size
): Array<UInt8> {
    // var length = length
    // if (length == -1) {
    //     length = inputArray.size
    // }
    var _index = index
    var result: Array<UInt8> = Array<UInt8>(length * 4, repeat: 0)

    var j: Int = 0
    for (_ in 0..length) {
        let value: UInt32 = inputArray[_index]
        result[j] = UInt8(value >> 24)
        j += 1
        result[j] = UInt8(value >> 16)
        j += 1
        result[j] = UInt8(value >> 8)
        j += 1
        result[j] = UInt8(value)
        j += 1
        _index += 1
    }
    return result
}

public func convertBytesToUInt32sSwapOrder(
    inputArray: Array<UInt8>,
    index: Int,
    length: Int
): Array<UInt32> {
    // Check(inputArray, 1, 4, index, length)
    if (inputArray.size == 0) {
        return Array<UInt32>()
    }
    var result: Array<UInt32> = Array<UInt32>(length / 4, repeat: 0)
    convertBytesToUInt32sSwapOrder(inputArray, index, length, result, 0)
    return result
}

public func convertBytesToUInt32sSwapOrder(inputArray: Array<UInt8>, index: Int, length: Int, result: Array<UInt32>,
    indexOut: Int) {
    var i = indexOut
    var _length = length
    var _index = index

    // 检查输入参数的有效性
    if (_index < 0 || _index >= inputArray.size) {
        throw Exception("Invalid index: index is out of range.")
    }
    if (_length < 0 || _index + _length > inputArray.size) {
        throw Exception("Invalid length: length is out of range.")
    }
    if (i < 0 || i + (_length / 4) > result.size) {
        throw Exception("Invalid indexOut: indexOut is out of range.")
    }

    while (_length > 0) {
        // 检查剩余长度是否足够组成一个 UInt32
        if (_length < 4) {
            throw Exception("Invalid length: not enough bytes to form a UInt32.")
        }

        // 组合 4 个字节为一个 UInt32
        result[i] = ((UInt32(inputArray[_index]) << 24) | (UInt32(inputArray[_index + 1]) << 16) | (UInt32(inputArray[_index +
                2]) << 8) | UInt32(inputArray[_index + 3]))

        i += 1
        _index += 4
        _length -= 4
    }
}

@OverflowWrapping
public func convertBytesToUInt32SwapOrder(a_in: Array<Byte>, a_index: Int): UInt32 {
    // Debug.assert(a_index >= 0)
    // Debug.assert(a_index + 4 <= a_in.size)
    return ((UInt32(a_in[a_index]) << 24) | (UInt32(a_in[a_index + 1]) << 16) | (UInt32(a_in[a_index + 2]) << 8) |
        UInt32(a_in[a_index + 3]))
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
    // var length = length
    // if (length == -1) {
    //     length = inputArray.size
    // }
    var _index = index
    var result: Array<UInt8> = Array<UInt8>(length * 8, repeat: 0)

    var j: Int = 0
    for (_ in 0..length) {
        let value: UInt64 = inputArray[_index]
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
        _index += 1
    }
    return result
}

@OverflowWrapping
public func convertBytesToUInt64sSwapOrder(
    inputArray: Array<UInt8>,
    index: Int,
    length: Int
): Array<UInt64> {
    // 参数检查
    if (inputArray.size == 0) {
        return Array<UInt64>()
    }
    if (length % 8 != 0) {
        throw Exception("Invalid length: must be multiple of 8")
    }
    
    let size = length / 8
    var result = Array<UInt64>(size, repeat: 0u64)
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
    // 参数校验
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
    
    // 手动处理字节序
    while (i < end) {
        output[j] = convertBytesToUInt64SwapOrder(inputArray, i)
        i += 8
        j += 1
    }
}

// @OverflowWrapping
// public func convertBytesToUInt64SwapOrder(bytes: Array<UInt8>, index: Int): UInt64 {
//     // 边界检查
//     if (index < 0 || index + 8 > bytes.size) {
//         throw Exception("Index out of range")
//     }
    
//     return (UInt64(bytes[index]) << 56) |
//            (UInt64(bytes[index + 1]) << 48) |
//            (UInt64(bytes[index + 2]) << 40) |
//            (UInt64(bytes[index + 3]) << 32) |
//            (UInt64(bytes[index + 4]) << 24) |
//            (UInt64(bytes[index + 5]) << 16) |
//            (UInt64(bytes[index + 6]) << 8) |
//            UInt64(bytes[index + 7])
// }
