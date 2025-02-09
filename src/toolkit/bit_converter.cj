package hashlib4cj.toolkit

import std.binary.*
import std.io.*
import std.reflect.TypeInfo
// TODO 暂不启用，编辑器红线非常不便
// @When[debug]
func check<T>(inputData: Array<T>, inputSize: Int64, outputSize: Int64) {
    if (inputData.size * inputSize % outputSize != 0) {
        throw Exception("The input data cannot be sliced into the specified number of bytes.")
    }
}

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

// TODO Lambda
public func getBytes(value: Bool): Array<Byte> {
    var data: Array<Byte> = [0]
    if (value) {
        data = [1]
    }
    return data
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

// HACK Float16的支持需求不明确，暂不支持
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

public func convertRunesToBytes(inputArray: Array<Rune>): Array<Byte> {
    let ByteBuffer = ByteBuffer((Int64(sizeOf<UInt32>()) * inputArray.size))
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

public func convertInt8sToBytes(inputArray: Array<Int8>): Array<Byte> {
    let ByteBuffer = ByteBuffer((Int64(sizeOf<Int8>()) * inputArray.size))
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

public func convertInt16sToBytes(inputArray: Array<Int16>): Array<Byte> {
    let ByteBuffer = ByteBuffer((Int64(sizeOf<Int16>()) * inputArray.size))
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

public func convertInt32sToBytes(inputArray: Array<Int32>): Array<Byte> {
    let ByteBuffer = ByteBuffer((Int64(sizeOf<Int32>()) * inputArray.size))
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

public func convertInt64sToBytes(inputArray: Array<Int64>): Array<Byte> {
    let ByteBuffer = ByteBuffer((Int64(sizeOf<Int64>()) * inputArray.size))
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

// TODO 做法有待确认，使用流性能并非最佳
public func convertUInt8sToBytes(inputArray: Array<UInt8>): Array<Byte> {
    let ByteBuffer = ByteBuffer((Int64(sizeOf<UInt8>()) * inputArray.size))
    ByteBuffer.write(inputArray)
    return ByteBuffer.bytes()
}

// TODO 使用for循环和getBytes的构建方式存在空间浪费，待考察
public func convertUInt16sToBytes(inputArray: Array<UInt16>): Array<Byte> {
    let ByteBuffer = ByteBuffer((Int64(sizeOf<UInt16>()) * inputArray.size))
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

public func convertUInt32sToBytes(inputArray: Array<UInt32>): Array<Byte> {
    let ByteBuffer = ByteBuffer((Int64(sizeOf<UInt32>()) * inputArray.size))
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

public func convertUInt64sToBytes(inputArray: Array<UInt64>): Array<Byte> {
    let ByteBuffer = ByteBuffer((Int64(sizeOf<UInt64>()) * inputArray.size))
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

// public func convertFloat16sToBytes(inputArray: Array<Float16>): Array<Byte> {
//     let ByteBuffer = ByteBuffer((2 * inputArray.size) * inputArray.size)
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
