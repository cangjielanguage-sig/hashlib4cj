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

    private var v0: UInt64 = 0
    private var v1: UInt64 = 0
    private var v2: UInt64 = 0
    private var v3: UInt64 = 0
    private var key0: UInt64
    private var key1: UInt64

    public init() {
        super(8, 8)
        key0 = KEY0
        key1 = KEY1
        initialize()
    }

    public prop keyLength: ?Int {
        get() {
            return 16
        }
    }

    public mut prop key: Array<Byte> {
        get() {
            let key = Array<Byte>(keyLength.getOrThrow(), repeat: 0)

            convertUInt64ToBytes(key0, key, 0)
            convertUInt64ToBytes(key1, key, 8)

            return key
        }
        set(value) {
            key0 = convertBytesToUInt64(value, 0)
            key1 = convertBytesToUInt64(value, 8)
        }
    }

    public override func initialize() {
        super.initialize()

        v0 = V0
        v1 = V1
        v2 = V2
        v3 = V3

        v3 ^= key1
        v2 ^= key0
        v1 ^= key1
        v0 ^= key0
    }

    @OverflowWrapping
    protected override func transformBlock(data: Array<Byte>, index: Int) {
        let m = convertBytesToUInt64(data, index)

        v3 ^= m

        v0 += v1
        v1 = (v1 << 13) | (v1 >> (64 - 13))
        v1 ^= v0
        v0 = (v0 << 32) | (v0 >> (64 - 32))
        v2 += v3
        v3 = (v3 << 16) | (v3 >> (64 - 16))
        v3 ^= v2
        v0 += v3
        v3 = (v3 << 21) | (v3 >> (64 - 21))
        v3 ^= v0
        v2 += v1
        v1 = (v1 << 17) | (v1 >> (64 - 17))
        v1 ^= v2
        v2 = (v2 << 32) | (v2 >> (64 - 32))

        v0 += v1
        v1 = (v1 << 13) | (v1 >> (64 - 13))
        v1 ^= v0
        v0 = (v0 << 32) | (v0 >> (64 - 32))
        v2 += v3
        v3 = (v3 << 16) | (v3 >> (64 - 16))
        v3 ^= v2
        v0 += v3
        v3 = (v3 << 21) | (v3 >> (64 - 21))
        v3 ^= v0
        v2 += v1
        v1 = (v1 << 17) | (v1 >> (64 - 17))
        v1 ^= v2
        v2 = (v2 << 32) | (v2 >> (64 - 32))

        v0 ^= m
    }

    protected override func getResult(): Array<Byte> {
        let b = v0 ^ v1 ^ v2 ^ v3
        return convertUInt64ToBytes(b)
    }

    @OverflowWrapping
    protected override func finish() {
        //let left = processedBytes % UInt64(blockSize)
        var b = processedBytes << 56

        let buffer = super.buffer.getBytesZeroPadded()
        b |= convertBytesToUInt64(buffer, 0)

        v3 ^= b

        v0 += v1
        v1 = (v1 << 13) | (v1 >> (64 - 13))
        v1 ^= v0
        v0 = (v0 << 32) | (v0 >> (64 - 32))
        v2 += v3
        v3 = (v3 << 16) | (v3 >> (64 - 16))
        v3 ^= v2
        v0 += v3
        v3 = (v3 << 21) | (v3 >> (64 - 21))
        v3 ^= v0
        v2 += v1
        v1 = (v1 << 17) | (v1 >> (64 - 17))
        v1 ^= v2
        v2 = (v2 << 32) | (v2 >> (64 - 32))

        v0 += v1
        v1 = (v1 << 13) | (v1 >> (64 - 13))
        v1 ^= v0
        v0 = (v0 << 32) | (v0 >> (64 - 32))
        v2 += v3
        v3 = (v3 << 16) | (v3 >> (64 - 16))
        v3 ^= v2
        v0 += v3
        v3 = (v3 << 21) | (v3 >> (64 - 21))
        v3 ^= v0
        v2 += v1
        v1 = (v1 << 17) | (v1 >> (64 - 17))
        v1 ^= v2
        v2 = (v2 << 32) | (v2 >> (64 - 32))

        v0 ^= b
        v2 ^= 0xff

        v0 += v1
        v1 = (v1 << 13) | (v1 >> (64 - 13))
        v1 ^= v0
        v0 = (v0 << 32) | (v0 >> (64 - 32))
        v2 += v3
        v3 = (v3 << 16) | (v3 >> (64 - 16))
        v3 ^= v2
        v0 += v3
        v3 = (v3 << 21) | (v3 >> (64 - 21))
        v3 ^= v0
        v2 += v1
        v1 = (v1 << 17) | (v1 >> (64 - 17))
        v1 ^= v2
        v2 = (v2 << 32) | (v2 >> (64 - 32))

        v0 += v1
        v1 = (v1 << 13) | (v1 >> (64 - 13))
        v1 ^= v0
        v0 = (v0 << 32) | (v0 >> (64 - 32))
        v2 += v3
        v3 = (v3 << 16) | (v3 >> (64 - 16))
        v3 ^= v2
        v0 += v3
        v3 = (v3 << 21) | (v3 >> (64 - 21))
        v3 ^= v0
        v2 += v1
        v1 = (v1 << 17) | (v1 >> (64 - 17))
        v1 ^= v2
        v2 = (v2 << 32) | (v2 >> (64 - 32))

        v0 += v1
        v1 = (v1 << 13) | (v1 >> (64 - 13))
        v1 ^= v0
        v0 = (v0 << 32) | (v0 >> (64 - 32))
        v2 += v3
        v3 = (v3 << 16) | (v3 >> (64 - 16))
        v3 ^= v2
        v0 += v3
        v3 = (v3 << 21) | (v3 >> (64 - 21))
        v3 ^= v0
        v2 += v1
        v1 = (v1 << 17) | (v1 >> (64 - 17))
        v1 ^= v2
        v2 = (v2 << 32) | (v2 >> (64 - 32))

        v0 += v1
        v1 = (v1 << 13) | (v1 >> (64 - 13))
        v1 ^= v0
        v0 = (v0 << 32) | (v0 >> (64 - 32))
        v2 += v3
        v3 = (v3 << 16) | (v3 >> (64 - 16))
        v3 ^= v2
        v0 += v3
        v3 = (v3 << 21) | (v3 >> (64 - 21))
        v3 ^= v0
        v2 += v1
        v1 = (v1 << 17) | (v1 >> (64 - 17))
        v1 ^= v2
        v2 = (v2 << 32) | (v2 >> (64 - 32))
    }
}
