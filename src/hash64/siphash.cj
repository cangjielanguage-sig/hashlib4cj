package hashlib4cj.hash64

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class SipHash <: BlockHash & IHash64 & IHashWithKey {
    private let V0: UInt64 = 0x736f6d6570736575
    private let V1: UInt64 = 0x646f72616e646f6d
    private let V2: UInt64 = 0x6c7967656e657261
    private let V3: UInt64 = 0x7465646279746573

    private let KEY0: UInt64 = 0x0706050403020100
    private let KEY1: UInt64 = 0x0F0E0D0C0B0A0908

    private var _v0: UInt64 = 0
    private var _v1: UInt64 = 0
    private var _v2: UInt64 = 0
    private var _v3: UInt64 = 0
    private var _key0: UInt64
    private var _key1: UInt64

    public init() {
        super(8, 8)
        _key0 = KEY0
        _key1 = KEY1
        initialize()
    }

    public prop keyLength: ?Int {
        get() {
            return 16
        }
    }

    public mut prop Key: Array<Byte> {
        get() {
            let key = Array<Byte>(keyLength.getOrThrow(), repeat: 0)

            convertUInt64ToBytes(_key0, key, 0)
            convertUInt64ToBytes(_key1, key, 8)

            return key
        }
        set(value) {
            _key0 = convertBytesToUInt64(value, 0)
            _key1 = convertBytesToUInt64(value, 8)
        }
    }

    public override func initialize() {
        super.initialize()

        _v0 = V0
        _v1 = V1
        _v2 = V2
        _v3 = V3

        _v3 ^= _key1
        _v2 ^= _key0
        _v1 ^= _key1
        _v0 ^= _key0
    }

    @OverflowWrapping
    protected override func transformBlock(a_data: Array<Byte>, a_index: Int) {
        let m = convertBytesToUInt64(a_data, a_index)

        _v3 ^= m

        _v0 += _v1
        _v1 = (_v1 << 13) | (_v1 >> (64 - 13))
        _v1 ^= _v0
        _v0 = (_v0 << 32) | (_v0 >> (64 - 32))
        _v2 += _v3
        _v3 = (_v3 << 16) | (_v3 >> (64 - 16))
        _v3 ^= _v2
        _v0 += _v3
        _v3 = (_v3 << 21) | (_v3 >> (64 - 21))
        _v3 ^= _v0
        _v2 += _v1
        _v1 = (_v1 << 17) | (_v1 >> (64 - 17))
        _v1 ^= _v2
        _v2 = (_v2 << 32) | (_v2 >> (64 - 32))

        _v0 += _v1
        _v1 = (_v1 << 13) | (_v1 >> (64 - 13))
        _v1 ^= _v0
        _v0 = (_v0 << 32) | (_v0 >> (64 - 32))
        _v2 += _v3
        _v3 = (_v3 << 16) | (_v3 >> (64 - 16))
        _v3 ^= _v2
        _v0 += _v3
        _v3 = (_v3 << 21) | (_v3 >> (64 - 21))
        _v3 ^= _v0
        _v2 += _v1
        _v1 = (_v1 << 17) | (_v1 >> (64 - 17))
        _v1 ^= _v2
        _v2 = (_v2 << 32) | (_v2 >> (64 - 32))

        _v0 ^= m
    }

    protected override func getResult(): Array<Byte> {
        let b = _v0 ^ _v1 ^ _v2 ^ _v3
        return convertUInt64ToBytes(b)
    }

    @OverflowWrapping
    protected override func finish() {
        let left = processedBytes % UInt64(blockSize)
        var b = processedBytes << 56

        let buffer = super.buffer.getBytesZeroPadded()
        b |= convertBytesToUInt64(buffer, 0)

        _v3 ^= b

        _v0 += _v1
        _v1 = (_v1 << 13) | (_v1 >> (64 - 13))
        _v1 ^= _v0
        _v0 = (_v0 << 32) | (_v0 >> (64 - 32))
        _v2 += _v3
        _v3 = (_v3 << 16) | (_v3 >> (64 - 16))
        _v3 ^= _v2
        _v0 += _v3
        _v3 = (_v3 << 21) | (_v3 >> (64 - 21))
        _v3 ^= _v0
        _v2 += _v1
        _v1 = (_v1 << 17) | (_v1 >> (64 - 17))
        _v1 ^= _v2
        _v2 = (_v2 << 32) | (_v2 >> (64 - 32))

        _v0 += _v1
        _v1 = (_v1 << 13) | (_v1 >> (64 - 13))
        _v1 ^= _v0
        _v0 = (_v0 << 32) | (_v0 >> (64 - 32))
        _v2 += _v3
        _v3 = (_v3 << 16) | (_v3 >> (64 - 16))
        _v3 ^= _v2
        _v0 += _v3
        _v3 = (_v3 << 21) | (_v3 >> (64 - 21))
        _v3 ^= _v0
        _v2 += _v1
        _v1 = (_v1 << 17) | (_v1 >> (64 - 17))
        _v1 ^= _v2
        _v2 = (_v2 << 32) | (_v2 >> (64 - 32))

        _v0 ^= b
        _v2 ^= 0xff

        _v0 += _v1
        _v1 = (_v1 << 13) | (_v1 >> (64 - 13))
        _v1 ^= _v0
        _v0 = (_v0 << 32) | (_v0 >> (64 - 32))
        _v2 += _v3
        _v3 = (_v3 << 16) | (_v3 >> (64 - 16))
        _v3 ^= _v2
        _v0 += _v3
        _v3 = (_v3 << 21) | (_v3 >> (64 - 21))
        _v3 ^= _v0
        _v2 += _v1
        _v1 = (_v1 << 17) | (_v1 >> (64 - 17))
        _v1 ^= _v2
        _v2 = (_v2 << 32) | (_v2 >> (64 - 32))

        _v0 += _v1
        _v1 = (_v1 << 13) | (_v1 >> (64 - 13))
        _v1 ^= _v0
        _v0 = (_v0 << 32) | (_v0 >> (64 - 32))
        _v2 += _v3
        _v3 = (_v3 << 16) | (_v3 >> (64 - 16))
        _v3 ^= _v2
        _v0 += _v3
        _v3 = (_v3 << 21) | (_v3 >> (64 - 21))
        _v3 ^= _v0
        _v2 += _v1
        _v1 = (_v1 << 17) | (_v1 >> (64 - 17))
        _v1 ^= _v2
        _v2 = (_v2 << 32) | (_v2 >> (64 - 32))

        _v0 += _v1
        _v1 = (_v1 << 13) | (_v1 >> (64 - 13))
        _v1 ^= _v0
        _v0 = (_v0 << 32) | (_v0 >> (64 - 32))
        _v2 += _v3
        _v3 = (_v3 << 16) | (_v3 >> (64 - 16))
        _v3 ^= _v2
        _v0 += _v3
        _v3 = (_v3 << 21) | (_v3 >> (64 - 21))
        _v3 ^= _v0
        _v2 += _v1
        _v1 = (_v1 << 17) | (_v1 >> (64 - 17))
        _v1 ^= _v2
        _v2 = (_v2 << 32) | (_v2 >> (64 - 32))

        _v0 += _v1
        _v1 = (_v1 << 13) | (_v1 >> (64 - 13))
        _v1 ^= _v0
        _v0 = (_v0 << 32) | (_v0 >> (64 - 32))
        _v2 += _v3
        _v3 = (_v3 << 16) | (_v3 >> (64 - 16))
        _v3 ^= _v2
        _v0 += _v3
        _v3 = (_v3 << 21) | (_v3 >> (64 - 21))
        _v3 ^= _v0
        _v2 += _v1
        _v1 = (_v1 << 17) | (_v1 >> (64 - 17))
        _v1 ^= _v2
        _v2 = (_v2 << 32) | (_v2 >> (64 - 32))
    }
}
