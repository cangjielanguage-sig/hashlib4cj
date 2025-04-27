package hashlib4cj.hash32

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Murmur2 <: MultipleTransformNonBlock & IHash32 & IFastHash32 & IHashWithKey {
    private let KEY: UInt32 = 0xC58F1A7B
    private let M: UInt32 = 0x5BD1E995
    private let R: Int32 = 24

    private var _key: UInt32 = KEY
    private var workingKey: UInt32 = KEY
    private var h: UInt32 = 0

    public init() {
        super(4, 4)
    }

    public override func initialize(): Unit {
        workingKey = _key
        super.initialize()
    }

    @OverflowWrapping
    private func internalComputeBytes(data: Array<UInt8>): Int32 {
        let length = data.size
        if (length == 0) {
            return 0
        }

        h = workingKey ^ UInt32(length)
        var currentIndex = 0
        var remaining = length

        while (remaining >= 4) {
            let k = UInt32(data[currentIndex]) | (UInt32(data[currentIndex + 1]) << 8) | (UInt32(data[currentIndex + 2]) <<
                16) | (UInt32(data[currentIndex + 3]) << 24)
            transformUInt32Fast(k)
            currentIndex += 4
            remaining -= 4
        }

        match (remaining) {
            case 3 =>
                h ^= UInt32(data[currentIndex]) | (UInt32(data[currentIndex + 1]) << 8)
                h ^= UInt32(data[currentIndex + 2]) << 16
                h *= M

            case 2 =>
                h ^= UInt32(data[currentIndex]) | (UInt32(data[currentIndex + 1]) << 8)
                h *= M

            case 1 =>
                h ^= UInt32(data[currentIndex])
                h *= M
            case _ => ()
        }

        h ^= h >> 13
        h *= M
        h ^= h >> 15

        return Int32(h)
    }

    public override func computeAggregatedBytes(data: Array<UInt8>): HashResult {
        return HashResult(internalComputeBytes(data))
    }

    @OverflowWrapping
    public func computeBytesFast(data: Array<UInt8>): Int32 {
        initialize()
        return internalComputeBytes(data)
    }

    @OverflowWrapping
    public func computeByteFast(data: UInt8): Int32 {
        initialize()
        h = workingKey ^ 1
        h ^= UInt32(data)
        h *= M
        h ^= h >> 13
        h *= M
        h ^= h >> 15
        return Int32(h)
    }

    @OverflowWrapping
    public func computeRuneFast(data: Rune): Int32 {
        return computeUInt32Fast(UInt32(data))
    }

    @OverflowWrapping
    public func computeInt16Fast(data: Int16): Int32 {
        return computeUInt16Fast(UInt16(data))
    }

    @OverflowWrapping
    public func computeUInt16Fast(data: UInt16): Int32 {
        initialize()
        h = workingKey ^ 2
        h ^= UInt32(data)
        h *= M
        h ^= h >> 13
        h *= M
        h ^= h >> 15
        return Int32(h)
    }

    @OverflowWrapping
    public func computeInt32Fast(data: Int32): Int32 {
        return computeUInt32Fast(UInt32(data))
    }

    @OverflowWrapping
    public func computeUInt32Fast(data: UInt32): Int32 {
        initialize()
        h = workingKey ^ 4

        var k = data * M
        k ^= k >> R
        k *= M

        h = (h * M) ^ k

        h ^= h >> 13
        h *= M
        h ^= h >> 15

        return Int32(h)
    }

    @OverflowWrapping
    public func computeInt64Fast(data: Int64): Int32 {
        return computeUInt64Fast(UInt64(data))
    }

    @OverflowWrapping
    public func computeUInt64Fast(data: UInt64): Int32 {
        initialize()
        h = workingKey ^ 8
        var k = UInt32(data & 0xFFFFFFFF) * M
        k ^= k >> R
        k *= M
        h = (h * M) ^ k

        k = UInt32(data >> 32) * M
        k ^= k >> R
        k *= M
        h = (h * M) ^ k

        h ^= h >> 13
        h *= M
        h ^= h >> 15

        return Int32(h)
    }

    @OverflowWrapping
    public func computeFloat32Fast(data: Float32): Int32 {
        return computeUInt32Fast(convertBytesToUInt32(getBytes(data), index: 0))
    }

    @OverflowWrapping
    public func computeFloat64Fast(data: Float64): Int32 {
        return computeInt64Fast(convertBytesToInt64(getBytes(data), 0))
    }
\
    @OverflowWrapping
    public func computeStringFast(data: String): Int32 {
        initialize()

        let bytes = data.toArray()
        let length = bytes.size

        if (length == 0) {
            return 0
        }

        h = workingKey ^ UInt32(length)
        var currentIndex = 0

        while (currentIndex + 3 < length) {
            let k = UInt32(bytes[currentIndex]) | (UInt32(bytes[currentIndex + 1]) << 8) | (UInt32(bytes[currentIndex + 2]) <<
                16) | (UInt32(bytes[currentIndex + 3]) << 24)

            transformUInt32Fast(k)
            currentIndex += 4
        }

        let remaining = length - currentIndex
        match (remaining) {
            case 3 =>
                h ^= UInt32(bytes[currentIndex]) | (UInt32(bytes[currentIndex + 1]) << 8) | (UInt32(bytes[currentIndex +
                        2]) << 16)
                h *= M

            case 2 =>
                h ^= UInt32(bytes[currentIndex]) | (UInt32(bytes[currentIndex + 1]) << 8)
                h *= M

            case 1 =>
                h ^= UInt32(bytes[currentIndex])
                h *= M

            case _ => ()
        }

        h ^= h >> 13
        h *= M
        h ^= h >> 15
        return Int32(h)
    }

    @OverflowWrapping
    public func computeRunesFast(data: Array<Rune>): Int32 {
        initialize()
        let byteLength = data.size * 4
        if (byteLength == 0) {
            return 0
        }
        h = workingKey ^ UInt32(byteLength)

        for (item in data) {
            transformUInt32Fast(UInt32(item))
        }

        h ^= h >> 13
        h *= M
        h ^= h >> 15

        return Int32(h)
    }

    @OverflowWrapping
    public func computeInt16sFast(data: Array<Int16>): Int32 {
        initialize()
        let byteLength = data.size * 2

        if (byteLength == 0) {
            return 0
        }

        h = workingKey ^ UInt32(byteLength)
        var currentIndex = 0

        while (currentIndex + 1 < data.size) {
            let k = UInt32(data[currentIndex]) | (UInt32(data[currentIndex + 1]) << 16)
            transformUInt32Fast(k)
            currentIndex += 2
        }

        if (currentIndex < data.size) {
            h ^= UInt32(data[currentIndex])
            h *= M
        }

        h ^= h >> 13
        h *= M
        h ^= h >> 15

        return Int32(h)
    }

    @OverflowWrapping
    public func computeUInt16sFast(data: Array<UInt16>): Int32 {
        initialize()
        let byteLength = data.size * 2

        if (byteLength == 0) {
            return 0
        }

        h = workingKey ^ UInt32(byteLength)
        var currentIndex = 0

        while (currentIndex + 1 < data.size) {
            let k = UInt32(data[currentIndex]) | (UInt32(data[currentIndex + 1]) << 16)

            transformUInt32Fast(k)
            currentIndex += 2
        }

        if (currentIndex < data.size) {
            h ^= UInt32(data[currentIndex])
            h *= M
        }

        h ^= h >> 13
        h *= M
        h ^= h >> 15

        return Int32(h)
    }

    @OverflowWrapping
    public func computeInt32sFast(data: Array<Int32>): Int32 {
        initialize()
        let byteLength = data.size * 4

        h = workingKey ^ UInt32(byteLength)

        for (item in data) {
            transformUInt32Fast(UInt32(item))
        }

        h ^= h >> 13
        h *= M
        h ^= h >> 15

        return Int32(h)
    }

    @OverflowWrapping
    public func computeUInt32sFast(data: Array<UInt32>): Int32 {
        initialize()
        let byteLength = data.size * 4
        if (byteLength == 0) {
            return 0
        }
        h = workingKey ^ UInt32(byteLength)

        for (item in data) {
            transformUInt32Fast(item)
        }

        h ^= h >> 13
        h *= M
        h ^= h >> 15

        return Int32(h)
    }

    @OverflowWrapping
    public func computeInt64sFast(data: Array<Int64>): Int32 {
        initialize()
        let byteLength = data.size * 8

        h = workingKey ^ UInt32(byteLength)

        for (item in data) {
            transformUInt64Fast(UInt64(item))
        }

        h ^= h >> 13
        h *= M
        h ^= h >> 15

        return Int32(h)
    }

    @OverflowWrapping
    public func computeUInt64sFast(data: Array<UInt64>): Int32 {
        initialize()
        let byteLength = data.size * 8

        h = workingKey ^ UInt32(byteLength)

        for (item in data) {
            transformUInt64Fast(item)
        }

        h ^= h >> 13
        h *= M
        h ^= h >> 15

        return Int32(h)
    }

    @OverflowWrapping
    public func computeFloat32sFast(data: Array<Float32>): Int32 {
        initialize()
        let byteLength = data.size * 4

        if (byteLength == 0) {
            return 0
        }

        h = workingKey ^ UInt32(byteLength)

        for (item in data) {
            let bytes = getBytes(item)
            let k = convertBytesToUInt32(bytes)
            transformUInt32Fast(k)
        }

        h ^= h >> 13
        h *= M
        h ^= h >> 15

        return Int32(h)
    }

    @OverflowWrapping
    public func computeFloat64sFast(data: Array<Float64>): Int32 {
        initialize()
        let byteLength = data.size * 8

        if (byteLength == 0) {
            return 0
        }

        h = workingKey ^ UInt32(byteLength)

        for (item in data) {
            let bytes = getBytes(item)
            let k = convertBytesToUInt64(bytes, 0)
            transformUInt64Fast(k)
        }

        h ^= h >> 13
        h *= M
        h ^= h >> 15

        return Int32(h)
    }

    public mut prop key: Array<Byte> {
        get() {
            getBytes(_key)
        }
        set(value) {
            _key = convertBytesToUInt32(value)
        }
    }

    public prop keyLength: ?Int {
        get() {
            4
        }
    }

    @OverflowWrapping
    private func transformUInt32Fast(k: UInt32): Unit {
        var kVar = k * M
        kVar ^= kVar >> R
        kVar *= M
        h = (h * M) ^ kVar
    }

    @OverflowWrapping
    private func transformUInt64Fast(data: UInt64): Unit {
        var k1 = UInt32(data & 0xFFFFFFFF) * M
        k1 ^= k1 >> R
        k1 *= M
        h = (h * M) ^ k1

        var k2 = UInt32(data >> 32) * M
        k2 ^= k2 >> R
        k2 *= M
        h = (h * M) ^ k2
    }
}
