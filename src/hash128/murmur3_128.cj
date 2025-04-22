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

        // 处理尾部数据块 (8-15字节)
        if (length > 8) {
            var k2: UInt64 = 0u64
            let startIndex = 8
            
            match (length) {
                case 15 => k2 ^= UInt64(data[startIndex + 6]) << 48
                case 14 => k2 ^= UInt64(data[startIndex + 5]) << 40
                case 13 => k2 ^= UInt64(data[startIndex + 4]) << 32
                case 12 => k2 ^= UInt64(data[startIndex + 3]) << 24
                case 11 => k2 ^= UInt64(data[startIndex + 2]) << 16
                case 10 => k2 ^= UInt64(data[startIndex + 1]) << 8
                case 9  => k2 ^= UInt64(data[startIndex])
                case _ => ()
            }
            
            if (length >= 9) { k2 ^= UInt64(data[startIndex]) }
            if (length >= 10) { k2 ^= UInt64(data[startIndex + 1]) << 8 }
            if (length >= 11) { k2 ^= UInt64(data[startIndex + 2]) << 16 }
            if (length >= 12) { k2 ^= UInt64(data[startIndex + 3]) << 24 }
            if (length >= 13) { k2 ^= UInt64(data[startIndex + 4]) << 32 }
            if (length >= 14) { k2 ^= UInt64(data[startIndex + 5]) << 40 }
            if (length >= 15) { k2 ^= UInt64(data[startIndex + 6]) << 48 }

            k2 *= C2
            k2 = (k2 << 33) | (k2 >> 31)
            k2 *= C1
            h2 ^= k2
        }

        // 处理前8字节
        if (length > 0) {
            var k1: UInt64 = 0u64
            for (i in 0..min(8, length)) {
                k1 ^= UInt64(data[i]) << (i * 8)
            }
            k1 *= C1
            k1 = (k1 << 31) | (k1 >> 33)
            k1 *= C2
            h1 ^= k1
        }

        // 最终混合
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
        // 处理64位块
        let k1 = convertBytesToUInt64(data, index)
        let k2 = convertBytesToUInt64(data, index + 8)

        // 处理k1
        var temp = k1 * C1
        temp = (temp << 31) | (temp >> 33)
        temp *= C2
        h1 ^= temp

        h1 = (h1 << 27) | (h1 >> 37)
        h1 += h2
        h1 = h1 * 5 + UInt64(C3)

        // 处理k2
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