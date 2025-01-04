package hashlib4cj.extendsions

import std.random.Random

public interface RandomExtensions {
    func nextString(length: Int32): String
    func nextRunes(length: Int32): Array<Rune>

    func nextBytes(length: Int32): Array<UInt8>
    func nextUInt16s(length: Int32): Array<UInt16>
    func nextUInt32s(length: Int32): Array<UInt32>
    func nextUInt64s(length: Int32): Array<UInt64>

    func nextInt8s(length: Int32): Array<Int8>
    func nextInt16s(length: Int32): Array<Int16>
    func nextInt32s(length: Int32): Array<Int32>
    func nextInt64s(length: Int32): Array<Int64>

    func nextFloat32s(length: Int32): Array<Float32>
    func nextFloat64s(length: Int32): Array<Float64>
}

extend Random <: RandomExtensions {
    public func nextString(length: Int32): String {
        return String(Array<Rune>(Int64(length), {_ => Rune(nextUInt32(0xD7FF))}))
    }

    public func nextRunes(length: Int32): Array<Rune> {
        return Array<Rune>(Int64(length), {_ => Rune(nextUInt32(0xD7FF))})
    }

    public func nextBytes(length: Int32): Array<Byte> {
        return Array<Byte>(Int64(length), {_ => nextUInt8()})
    }

    public func nextUInt16s(length: Int32): Array<UInt16> {
        return Array<UInt16>(Int64(length), {_ => nextUInt16()})
    }

    public func nextUInt32s(length: Int32): Array<UInt32> {
        return Array<UInt32>(Int64(length), {_ => nextUInt32()})
    }

    public func nextUInt64s(length: Int32): Array<UInt64> {
        return Array<UInt64>(Int64(length), {_ => nextUInt64()})
    }

    public func nextInt8s(length: Int32): Array<Int8> {
        return Array<Int8>(Int64(length), {_ => nextInt8()})
    }

    public func nextInt16s(length: Int32): Array<Int16> {
        return Array<Int16>(Int64(length), {_ => nextInt16()})
    }

    public func nextInt32s(length: Int32): Array<Int32> {
        return Array<Int32>(Int64(length), {_ => nextInt32()})
    }

    public func nextInt64s(length: Int32): Array<Int64> {
        return Array<Int64>(Int64(length), {_ => nextInt64()})
    }

    public func nextFloat32s(length: Int32): Array<Float32> {
        return Array<Float32>(Int64(length), {_ => nextFloat32()})
    }

    public func nextFloat64s(length: Int32): Array<Float64> {
        return Array<Float64>(Int64(length), {_ => nextFloat64()})
    }
}
