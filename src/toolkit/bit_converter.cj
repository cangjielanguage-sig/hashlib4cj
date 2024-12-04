package hashlib4cj.toolkit

import std.binary.*
import std.io.*
import std.reflect.TypeInfo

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

        case value: Array<UInt16> => ConvertUInt16sToBytes(value)

        case _ => throw Exception("Unsupported type")
    }
}

public func getBytes(value: Bool): Array<Byte> {
    return Array<Byte>([if (value) {
        1
    } else {
        0
    }])
}

public func getBytes(value: Rune): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<UInt32>()), item: 0)
    UInt32(value).writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: String): Array<Byte> {
    return value.toArray()
}

public func getBytes(value: Int8): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<Int8>()), item: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: Int16): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<Int16>()), item: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: Int32): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<Int32>()), item: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: Int64): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<Int64>()), item: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: UInt8): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<UInt8>()), item: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: UInt16): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<UInt16>()), item: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: UInt32): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<UInt32>()), item: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: UInt64): Array<Byte> {
    let buffer = Array<Byte>(Int64(sizeOf<UInt64>()), item: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

//HACK Float类型不支持sizeOf , 考虑其他方法
public func getBytes(value: Float16): Array<Byte> {
    let buffer = Array<Byte>(2, item: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: Float32): Array<Byte> {
    let buffer = Array<Byte>(4, item: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

public func getBytes(value: Float64): Array<Byte> {
    let buffer = Array<Byte>(8, item: 0)
    value.writeLittleEndian(buffer)
    return buffer
}

//TODO 做法有待确认，使用流性能并非最佳
public func ConvertUInt8sToBytes(inputArray: Array<UInt8>): Array<Byte> {
    let byteArrayStream = ByteArrayStream((Int64(sizeOf<UInt8>()) * inputArray.size))
    byteArrayStream.write(inputArray)
    return byteArrayStream.bytes()
}

//TODO 使用for循环和getBytes的构建方式存在空间浪费，待考察
public func ConvertUInt16sToBytes(inputArray: Array<UInt16>): Array<Byte> {
    let byteArrayStream = ByteArrayStream((Int64(sizeOf<UInt16>()) * inputArray.size))
    for (part in inputArray) {
        byteArrayStream.write(getBytes(part))
    }
    return byteArrayStream.bytes()
}

public func ConvertInt8sToBytes(inputArray: Array<Int8>): Array<Byte> {
    let byteArrayStream = ByteArrayStream((Int64(sizeOf<Int8>()) * inputArray.size))
    for (part in inputArray) {
        byteArrayStream.write(getBytes(part))
    }
    return byteArrayStream.bytes()
}
