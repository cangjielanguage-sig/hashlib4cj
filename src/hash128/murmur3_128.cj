package hashlib4cj.hash128

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Murmur3_128 <: BlockHash & IHashWithKey {
    private let KEY = 0xC58F1A7Bu32
    private let C1 = 0x87C37B91114253D5u64
    private let C2 = 0x4CF5AD432745937Fu64
    private let C3 = 0x52DCE729u32
    private let C4 = 0x38495AB5u32
    private let C5 = 0xFF51AFD7ED558CCDu64
    private let C6 = 0xC4CEB9FE1A85EC53u64

    private var h1: UInt64 = 0u64
    private var h2: UInt64 = 0u64
    private var _key: UInt32 = KEY

    public init() {
        super(16, 16)
        initialize()
    }

    public override func initialize() {
        h1 = UInt64(_key)
        h2 = UInt64(_key)
        super.initialize()
    }

    @OverflowWrapping
    protected override func finish() {
        let length = buffer.position
        let data = buffer.getBytesZeroPadded()

        match (length) {
            case 15 =>
                var k2 = UInt64(data[14]) << 48
                k2 ^= UInt64(data[13]) << 40
                k2 ^= UInt64(data[12]) << 32
                k2 ^= UInt64(data[11]) << 24
                k2 ^= UInt64(data[10]) << 16
                k2 ^= UInt64(data[9]) << 8
                k2 ^= UInt64(data[8])
                k2 *= C2
                k2 = (k2 << 33) | (k2 >> 31)
                k2 *= C1
                h2 ^= k2

            case 14 =>
                var k2 = UInt64(data[13]) << 40
                k2 ^= UInt64(data[12]) << 32
                k2 ^= UInt64(data[11]) << 24
                k2 ^= UInt64(data[10]) << 16
                k2 ^= UInt64(data[9]) << 8
                k2 ^= UInt64(data[8])
                k2 *= C2
                k2 = (k2 << 33) | (k2 >> 31)
                k2 *= C1
                h2 ^= k2

            case 13 =>
                var k2 = UInt64(data[12]) << 32
                k2 ^= UInt64(data[11]) << 24
                k2 ^= UInt64(data[10]) << 16
                k2 ^= UInt64(data[9]) << 8
                k2 ^= UInt64(data[8])
                k2 *= C2
                k2 = (k2 << 33) | (k2 >> 31)
                k2 *= C1
                h2 ^= k2

            case 12 =>
                var k2 = UInt64(data[11]) << 24
                k2 ^= UInt64(data[10]) << 16
                k2 ^= UInt64(data[9]) << 8
                k2 ^= UInt64(data[8])
                k2 *= C2
                k2 = (k2 << 33) | (k2 >> 31)
                k2 *= C1
                h2 ^= k2

            case 11 =>
                var k2 = UInt64(data[10]) << 16
                k2 ^= UInt64(data[9]) << 8
                k2 ^= UInt64(data[8])
                k2 *= C2
                k2 = (k2 << 33) | (k2 >> 31)
                k2 *= C1
                h2 ^= k2

            case 10 =>
                var k2 = UInt64(data[9]) << 8
                k2 ^= UInt64(data[8])
                k2 *= C2
                k2 = (k2 << 33) | (k2 >> 31)
                k2 *= C1
                h2 ^= k2

            case 9 =>
                var k2 = UInt64(data[8])
                k2 *= C2
                k2 = (k2 << 33) | (k2 >> 31)
                k2 *= C1
                h2 ^= k2

            case _ => () // 其他情况无需处理
        }

        var newLength = length
        if (newLength > 8) {
            newLength = 8
        }

        match (newLength) {
            case 8 =>
                var k1 = UInt64(data[7]) << 56
                k1 ^= UInt64(data[6]) << 48
                k1 ^= UInt64(data[5]) << 40
                k1 ^= UInt64(data[4]) << 32
                k1 ^= UInt64(data[3]) << 24
                k1 ^= UInt64(data[2]) << 16
                k1 ^= UInt64(data[1]) << 8
                k1 ^= UInt64(data[0])
                k1 *= C1
                k1 = (k1 << 31) | (k1 >> 33)
                k1 *= C2
                h1 ^= k1

            case 7 =>
                var k1 = UInt64(data[6]) << 48
                k1 ^= UInt64(data[5]) << 40
                k1 ^= UInt64(data[4]) << 32
                k1 ^= UInt64(data[3]) << 24
                k1 ^= UInt64(data[2]) << 16
                k1 ^= UInt64(data[1]) << 8
                k1 ^= UInt64(data[0])
                k1 *= C1
                k1 = (k1 << 31) | (k1 >> 33)
                k1 *= C2
                h1 ^= k1

            case 6 =>
                var k1 = UInt64(data[5]) << 40
                k1 ^= UInt64(data[4]) << 32
                k1 ^= UInt64(data[3]) << 24
                k1 ^= UInt64(data[2]) << 16
                k1 ^= UInt64(data[1]) << 8
                k1 ^= UInt64(data[0])
                k1 *= C1
                k1 = (k1 << 31) | (k1 >> 33)
                k1 *= C2
                h1 ^= k1

            case 5 =>
                var k1 = UInt64(data[4]) << 32
                k1 ^= UInt64(data[3]) << 24
                k1 ^= UInt64(data[2]) << 16
                k1 ^= UInt64(data[1]) << 8
                k1 ^= UInt64(data[0])
                k1 *= C1
                k1 = (k1 << 31) | (k1 >> 33)
                k1 *= C2
                h1 ^= k1

            case 4 =>
                var k1 = UInt64(data[3]) << 24
                k1 ^= UInt64(data[2]) << 16
                k1 ^= UInt64(data[1]) << 8
                k1 ^= UInt64(data[0])
                k1 *= C1
                k1 = (k1 << 31) | (k1 >> 33)
                k1 *= C2
                h1 ^= k1

            case 3 =>
                var k1 = UInt64(data[2]) << 16
                k1 ^= UInt64(data[1]) << 8
                k1 ^= UInt64(data[0])
                k1 *= C1
                k1 = (k1 << 31) | (k1 >> 33)
                k1 *= C2
                h1 ^= k1

            case 2 =>
                var k1 = UInt64(data[1]) << 8
                k1 ^= UInt64(data[0])
                k1 *= C1
                k1 = (k1 << 31) | (k1 >> 33)
                k1 *= C2
                h1 ^= k1

            case 1 =>
                var k1 = UInt64(data[0])
                k1 *= C1
                k1 = (k1 << 31) | (k1 >> 33)
                k1 *= C2
                h1 ^= k1

            case _ => ()
        }

        h1 ^= UInt64(processedBytes)
        h2 ^= UInt64(processedBytes)

        h1 += h2
        h2 += h1

        h1 ^= h1 >> 33
        h1 *= C5
        h1 ^= h1 >> 33
        h1 *= C6
        h1 ^= h1 >> 33

        h2 ^= h2 >> 33
        h2 *= C5
        h2 ^= h2 >> 33
        h2 *= C6
        h2 ^= h2 >> 33

        h1 += h2
        h2 += h1
    }

    @OverflowWrapping
    protected override func transformBlock(data: Array<Byte>, index: Int) {
        let k1 = convertBytesToUInt64(data, index)
        let k2 = convertBytesToUInt64(data, index + 8)
        var temp = k1 * C1
        temp = (temp << 31) | (temp >> 33)
        temp *= C2
        h1 ^= temp

        h1 = (h1 << 27) | (h1 >> 37)
        h1 += h2
        h1 = h1 * 5 + UInt64(C3)
        temp = k2 * C2
        temp = (temp << 33) | (temp >> 31)
        temp *= C1
        h2 ^= temp

        h2 = (h2 << 31) | (h2 >> 33)
        h2 += h1
        h2 = h2 * 5 + UInt64(C4)
    }

    protected override func getResult(): Array<Byte> {
        var result = Array<Byte>(16, repeat: 0)
        convertUInt64ToBytes(h1, result, 0)
        convertUInt64ToBytes(h2, result, 8)
        return result
    }

    public mut prop key: Array<Byte> {
        get() {
            return getBytes(_key)
        }
        set(value) {
            _key = convertBytesToUInt32(value)
        }
    }

    public prop keyLength: ?Int {
        get() {
            return 4
        }
    }
}