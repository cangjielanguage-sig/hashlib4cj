package hashlib4cj.toolkit

import std.binary.*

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

    public static func GetBytes(value:Rune): Array<Byte> {
        //TODO 需要寻找Rune to Array<byte>的方法
        let test = value.toAsciiLowerCase()
        let buffer = Array<Byte>(Int64(sizeOf<Int32>()), item: 0)
        return buffer
    }
}
