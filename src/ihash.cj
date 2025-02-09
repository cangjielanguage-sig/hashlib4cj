package hashlib4cj

import std.io.*
import std.fs.Path

public interface IHash {
    prop name: String
    prop blockSize: Int64
    prop hashSize: Int64

    func computeAny(data: Any): HashResult
    func computeByte(data: Byte): HashResult
    func computeBool(data: Bool): HashResult
    func computeRune(data: Rune): HashResult
    func computeStringUTF8(data: String): HashResult

    func computeInt16(data: Int16): HashResult
    func computeInt32(data: Int32): HashResult
    func computeInt64(data: Int64): HashResult
    func computeUInt16(data: UInt16): HashResult
    func computeUInt32(data: UInt32): HashResult
    func computeUInt64(data: UInt64): HashResult

    func computeFloat32(data: Float32): HashResult
    func computeFloat64(data: Float64): HashResult

    func computeRunes(data: Array<Rune>): HashResult
    func computeBytes(data: Array<Byte>): HashResult
    func computeInt16s(data: Array<Int16>): HashResult
    func computeInt32s(data: Array<Int32>): HashResult
    func computeInt64s(data: Array<Int64>): HashResult
    func computeUInt16s(data: Array<UInt16>): HashResult
    func computeUInt32s(data: Array<UInt32>): HashResult
    func computeUInt64s(data: Array<UInt64>): HashResult

    func computeFloat32s(data: Array<Float32>): HashResult
    func computeFloat64s(data: Array<Float64>): HashResult

    func computeStream(data: IOStream, length!: Int64): HashResult

    func computeFile(fileName: String, from: Int64, length: Int64): HashResult

    func computeFileFromPath(fileName: Path, from: Int64, length: Int64): HashResult

    func initialize(): Unit

    func transformBytes(data: Array<Byte>): Unit
    func transformBytes(data: Array<Byte>, index: Int64): Unit
    func transformBytes(data: Array<Byte>, index: Int64, length: Int64): Unit

    func transformFinal(): HashResult

    func transformAny(data: Any): Unit
    func transformByte(data: Byte): Unit
    func transformBool(data: Bool): Unit
    func transformRune(data: Rune): Unit
    func transformStringUTF8(data: String): Unit

    func transformInt16(data: Int16): Unit
    func transformInt32(data: Int32): Unit
    func transformInt64(data: Int64): Unit
    func transformUInt16(data: UInt16): Unit
    func transformUInt32(data: UInt32): Unit
    func transformUInt64(data: UInt64): Unit

    func transformFloat32(data: Float32): Unit
    func transformFloat64(data: Float64): Unit

    func transformRunes(data: Array<Rune>): Unit
    // HACK 等待bug修复后更名
    func transformInt16Array(data: Array<Int16>): Unit
    func transformInt32s(data: Array<Int32>): Unit
    func transformInt64s(data: Array<Int64>): Unit
    func transformUInt16s(data: Array<UInt16>): Unit
    func transformUInt32s(data: Array<UInt32>): Unit
    func transformUInt64s(data: Array<UInt64>): Unit
    func transformFloat32s(data: Array<Float32>): Unit
    func transformFloat64s(data: Array<Float64>): Unit

    func transformStream(data: IOStream, length!: Int64): Unit
    func transformFile(fileName: String, from: Int64, length: Int64): Unit
    func transformFile(fileName: Path, from: Int64, length: Int64): Unit
}
