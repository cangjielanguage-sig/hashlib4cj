package hashlib4cj.toolkit

import std.binary.*

//Converts base data types to an array of bytes.
public class BitConverter {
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

    //HACK Float类型不支持sizeOf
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
}
