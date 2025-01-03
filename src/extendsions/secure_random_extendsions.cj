package hashlib4cj.extendsions

import crypto.crypto.SecureRandom

public interface SecureRandomExtensions {
    func nextString(length: Int32): String
    func nextRunes(length: Int32): Array<Rune>

    // UInt8为Byte别名，有原生支持nextBytes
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

extend SecureRandom <: SecureRandomExtensions {
    public func nextString(length: Int32): String {
        return String(Array<Rune>(Int64(length), {i => Rune(nextUInt32(0xD7FF))}))
    }

    public func nextRunes(length: Int32): Array<Rune> {
        return Array<Rune>(Int64(length), {i => Rune(nextUInt32(0xD7FF))})
    }

    public func nextUInt16s(length: Int32): Array<UInt16> {
        return Array<UInt16>(Int64(length), {i => nextUInt16()})
    }

    public func nextUInt32s(length: Int32): Array<UInt32> {
        return Array<UInt32>(Int64(length), {i => nextUInt32()})
    }

    public func nextUInt64s(length: Int32): Array<UInt64> {
        return Array<UInt64>(Int64(length), {i => nextUInt64()})
    }

    public func nextInt8s(length: Int32): Array<Int8> {
        return Array<Int8>(Int64(length), {i => nextInt8()})
    }

    public func nextInt16s(length: Int32): Array<Int16> {
        return Array<Int16>(Int64(length), {i => nextInt16()})
    }

    public func nextInt32s(length: Int32): Array<Int32> {
        return Array<Int32>(Int64(length), {i => nextInt32()})
    }

    public func nextInt64s(length: Int32): Array<Int64> {
        return Array<Int64>(Int64(length), {i => nextInt64()})
    }

    public func nextFloat32s(length: Int32): Array<Float32> {
        return Array<Float32>(Int64(length), {i => nextFloat32()})
    }

    public func nextFloat64s(length: Int32): Array<Float64> {
        return Array<Float64>(Int64(length), {i => nextFloat64()})
    }
}
