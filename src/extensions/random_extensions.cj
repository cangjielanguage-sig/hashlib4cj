package hashlib4cj.extensions

import std.random.Random

public interface RandomExtensions {
    func nextRune(): Rune
    func nextString(length: Int64): String

    func nextRunes(length: Int64): Array<Rune>
    func nextBytes(length: Int64): Array<UInt8>
    func nextUInt16s(length: Int64): Array<UInt16>
    func nextUInt32s(length: Int64): Array<UInt32>
    func nextUInt64s(length: Int64): Array<UInt64>

    func nextInt8s(length: Int64): Array<Int8>
    func nextInt16s(length: Int64): Array<Int16>
    func nextInt32s(length: Int64): Array<Int32>
    func nextInt64s(length: Int64): Array<Int64>

    func nextFloat32s(length: Int64): Array<Float32>
    func nextFloat64s(length: Int64): Array<Float64>
}

extend Random <: RandomExtensions {
    public func nextRune(): Rune {
        return Rune(nextUInt32(0xD7FF))
    }

    public func nextString(length: Int64): String {
        return String(nextRunes(length))
    }

    public func nextRunes(length: Int64): Array<Rune> {
        return Array<Rune>(length, {_ => Rune(nextUInt32(0xD7FF))})
    }

    public func nextBytes(length: Int64): Array<Byte> {
        return Array<Byte>(length, {_ => nextUInt8()})
    }

    public func nextUInt16s(length: Int64): Array<UInt16> {
        return Array<UInt16>(length, {_ => nextUInt16()})
    }

    public func nextUInt32s(length: Int64): Array<UInt32> {
        return Array<UInt32>(length, {_ => nextUInt32()})
    }

    public func nextUInt64s(length: Int64): Array<UInt64> {
        return Array<UInt64>(length, {_ => nextUInt64()})
    }

    public func nextInt8s(length: Int64): Array<Int8> {
        return Array<Int8>(length, {_ => nextInt8()})
    }

    public func nextInt16s(length: Int64): Array<Int16> {
        return Array<Int16>(length, {_ => nextInt16()})
    }

    public func nextInt32s(length: Int64): Array<Int32> {
        return Array<Int32>(length, {_ => nextInt32()})
    }

    public func nextInt64s(length: Int64): Array<Int64> {
        return Array<Int64>(length, {_ => nextInt64()})
    }

    public func nextFloat32s(length: Int64): Array<Float32> {
        return Array<Float32>(length, {_ => nextFloat32()})
    }

    public func nextFloat64s(length: Int64): Array<Float64> {
        return Array<Float64>(length, {_ => nextFloat64()})
    }
}
