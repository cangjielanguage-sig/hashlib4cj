package hashlib4cj.toolkit

import std.binary.*
import std.io.*
import std.reflect.TypeInfo
import std.ast.cangjieLex
//Converts base data types to an array of bytes.
public class BitConverter {
    public static func ConvertToBytes(inputData: Any): Array<Byte> {
        //TODO 补充更多类型
        let value = match {
            case inputData is Int16 =>
                let changedData = (inputData as Int16).getOrThrow()
                return GetBytes(changedData)
            case inputData is Array<UInt16> =>
                let changedData = (inputData as Array<UInt16>).getOrThrow()
                return ConvertUInt16sToBytes(changedData)
            case _ => throw Exception("not support ${TypeInfo.of(inputData)}")
        }
        return value
    }

    public static func GetBytes(value: Bool): Array<Byte> {
        if (value) {
            return Array<Byte>([1])
        } else {
            return Array<Byte>([0])
        }
    }

    public static func GetBytes(value: Int8): Array<Byte> {
        let buffer = Array<Byte>(Int64(sizeOf<Int8>()), item: 0)
        value.writeLittleEndian(buffer)
        return buffer
    }

    public static func GetBytes(value: Int16): Array<Byte> {
        let buffer = Array<Byte>(Int64(sizeOf<Int16>()), item: 0)
        value.writeLittleEndian(buffer)
        return buffer
    }

    public static func GetBytes(value: UInt16): Array<Byte> {
        let buffer = Array<Byte>(Int64(sizeOf<UInt16>()), item: 0)
        value.writeLittleEndian(buffer)
        return buffer
    }

    public static func GetBytes(value: Int32): Array<Byte> {
        let buffer = Array<Byte>(Int64(sizeOf<Int32>()), item: 0)
        value.writeLittleEndian(buffer)
        return buffer
    }

    public static func GetBytes(value: Int64): Array<Byte> {
        let buffer = Array<Byte>(Int64(sizeOf<Int64>()), item: 0)
        value.writeLittleEndian(buffer)
        return buffer
    }

    //HACK Float类型不支持sizeOf , 考虑其他方法
    public static func GetBytes(value: Float16): Array<Byte> {
        let buffer = Array<Byte>(2, item: 0)
        value.writeLittleEndian(buffer)
        return buffer
    }

    public static func GetBytes(value: Float32): Array<Byte> {
        let buffer = Array<Byte>(4, item: 0)
        value.writeLittleEndian(buffer)
        return buffer
    }

    public static func GetBytes(value: Float64): Array<Byte> {
        let buffer = Array<Byte>(8, item: 0)
        value.writeLittleEndian(buffer)
        return buffer
    }

    public static func GetBytes(value: Rune): Array<Byte> {
        let buffer = Array<Byte>(Int64(sizeOf<UInt32>()), item: 0)
        UInt32(value).writeLittleEndian(buffer)
        return buffer
    }

    //TODO 做法有待确认，使用流性性能并非最佳
    public static func ConvertUInt8sToBytes(inputArray: Array<UInt8>): Array<Byte> {
        let byteArrayStream = ByteArrayStream((Int64(sizeOf<UInt8>()) * inputArray.size))
        byteArrayStream.write(inputArray)
        return byteArrayStream.bytes()
    }

    //TODO 使用for循环和GetBytes的构建方式存在空间浪费，待考察
    public static func ConvertUInt16sToBytes(inputArray: Array<UInt16>): Array<Byte> {
        let byteArrayStream = ByteArrayStream((Int64(sizeOf<UInt16>()) * inputArray.size))
        for (part in inputArray) {
            byteArrayStream.write(BitConverter.GetBytes(part))
        }
        return byteArrayStream.bytes()
    }

    public static func ConvertInt8sToBytes(inputArray: Array<Int8>): Array<Byte> {
        let byteArrayStream = ByteArrayStream((Int64(sizeOf<Int8>()) * inputArray.size))
        for (part in inputArray) {
            byteArrayStream.write(BitConverter.GetBytes(part))
        }
        return byteArrayStream.bytes()
    }
}
