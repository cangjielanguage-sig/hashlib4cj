package hashlib4cj.toolkit

import std.binary.*
import std.io.*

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

        case value: Float16 => getBytes(value)
        case value: Float32 => getBytes(value)
        case value: Float64 => getBytes(value)

        case value: Array<Rune> => converterRunesToBytes(value)

        case value: Array<Int8> => convertInt8sToBytes(value)
        case value: Array<Int16> => convertInt16sToBytes(value)
        case value: Array<Int32> => convertInt32sToBytes(value)
        case value: Array<Int64> => convertInt64sToBytes(value)
        case value: Array<UInt8> => convertUInt8sToBytes(value)
        case value: Array<UInt16> => convertUInt16sToBytes(value)
        case value: Array<UInt32> => convertUInt32sToBytes(value)
        case value: Array<UInt64> => convertUInt64sToBytes(value)

        case value: Array<Float16> => convertFloat16sToBytes(value)
        case value: Array<Float32> => convertFloat32sToBytes(value)
        case value: Array<Float64> => convertFloat64sToBytes(value)

        case _ => throw Exception("Unsupported type")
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

// Rune占用的字节数和UInt32一致，及4字节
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

// HACK Float16不支持sizeOf , 考虑其他方法
public func getBytes(value: Float16): Array<Byte> {
    let buffer = Array<Byte>(2, repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: Float32): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<Float32>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: Float64): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<Float64>()), repeat: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func converterRunesToBytes(inputArray: Array<Rune>): Array<Byte> {
    let ByteBuffer = ByteBuffer((Int64(sizeOf<UInt32>()) * inputArray.size))
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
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

public func convertFloat16sToBytes(inputArray: Array<Float16>): Array<Byte> {
    let ByteBuffer = ByteBuffer((2 * inputArray.size) * inputArray.size)
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

public func convertFloat32sToBytes(inputArray: Array<Float32>): Array<Byte> {
    let ByteBuffer = ByteBuffer((Int64(sizeOf<Float32>()) * inputArray.size) * 4)
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

public func convertFloat64sToBytes(inputArray: Array<Float64>): Array<Byte> {
    let ByteBuffer = ByteBuffer((Int64(sizeOf<Float64>()) * inputArray.size) * 8)
    for (part in inputArray) {
        ByteBuffer.write(getBytes(part))
    }
    return ByteBuffer.bytes()
}

// public func convertBytesToHexString(inputArray: Array<Byte>, isGroup: Bool): String {
//     for (i in 0..inputArray.size) {

//     }
//     var hex = inputArray.toString().toAsciiUpper()
//     if (isGroup) {
//         check(inputArray, 1, 4)
//         let stringArray = inputArray.toString().toAsciiUpper().split("-")
//         hex = ""
//         for (i in 0..inputArray.size / 4) {
//             if (i != 0) {
//                 hex += "-"
//             }
//             hex += stringArray[i * 4] + stringArray[i * 4 + 1] + stringArray[i * 4 + 2] + stringArray[i * 4 + 3]
//         }
//     } else {
//         hex = hex.replace("-", "")
//     }
//     return hex
// }
