package hashlib4cj.crypto.sha3.luffa

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Luffa256 <: Luffa256Base {
    public init() {
        super(HashSize256)
        initialize()
    }
}

public abstract class Luffa256Base <: LuffaBase {
    public init(hashSize: HashSize) {
        super(hashSize)
        resultBlocks = 3
        ivLength = 24
    }

    public override func transformBlock(inputData: Array<UInt8>, index: Int): Unit {
        var chainv0 = 0u32
        var chainv1 = 0u32
        var chainv2 = 0u32
        var chainv3 = 0u32
        var chainv4 = 0u32
        var chainv5 = 0u32
        var chainv6 = 0u32
        var chainv7 = 0u32

        var tmp = 0u32

        let data = convertBytesToUInt32sSwapOrder(inputData, index, blockSize)
        var t0 = state[0] ^ state[0 + 8] ^ state[0 + 16];
        var t1 = state[1] ^ state[1 + 8] ^ state[1 + 16];
        var t2 = state[2] ^ state[2 + 8] ^ state[2 + 16];
        var t3 = state[3] ^ state[3 + 8] ^ state[3 + 16];
        var t4 = state[4] ^ state[4 + 8] ^ state[4 + 16];
        var t5 = state[5] ^ state[5 + 8] ^ state[5 + 16];
        var t6 = state[6] ^ state[6 + 8] ^ state[6 + 16];
        var t7 = state[7] ^ state[7 + 8] ^ state[7 + 16];

        tmp = t7
        t7 = t6
        t6 = t5
        t5 = t4
        t4 = t3 ^ tmp
        t3 = t2 ^ tmp
        t2 = t1
        t1 = t0 ^ tmp
        t0 = tmp

        for (j in 0..3) {
            state[0 + 8 * j] ^= t0 ^ data[0]
            state[1 + 8 * j] ^= t1 ^ data[1]
            state[2 + 8 * j] ^= t2 ^ data[2]
            state[3 + 8 * j] ^= t3 ^ data[3]
            state[4 + 8 * j] ^= t4 ^ data[4]
            state[5 + 8 * j] ^= t5 ^ data[5]
            state[6 + 8 * j] ^= t6 ^ data[6]
            state[7 + 8 * j] ^= t7 ^ data[7]

            tmp = data[7]
            data[7] = data[6]
            data[6] = data[5]
            data[5] = data[4]
            data[4] = data[3] ^ tmp
            data[3] = data[2] ^ tmp
            data[2] = data[1]
            data[1] = data[0] ^ tmp
            data[0] = tmp
        }

        chainv0 = state[0]
        chainv1 = state[1]
        chainv2 = state[2]
        chainv3 = state[3]
        chainv4 = state[4]
        chainv5 = state[5]
        chainv6 = state[6]
        chainv7 = state[7]

        for (i in 0..8) {
            tmp = chainv0
            chainv0 |= chainv1
            chainv2 ^= chainv3
            chainv1 = !chainv1
            chainv0 ^= chainv3
            chainv3 &= tmp
            chainv1 ^= chainv3
            chainv3 ^= chainv2
            chainv2 &= chainv0
            chainv0 = !chainv0
            chainv2 ^= chainv1
            chainv1 |= chainv3
            tmp ^= chainv1
            chainv3 ^= chainv2
            chainv2 &= chainv1
            chainv1 ^= chainv0
            chainv0 = tmp
            tmp = chainv5
            chainv5 |= chainv6
            chainv7 ^= chainv4
            chainv6 = !chainv6
            chainv5 ^= chainv4
            chainv4 &= tmp
            chainv6 ^= chainv4
            chainv4 ^= chainv7
            chainv7 &= chainv5
            chainv5 = !chainv5
            chainv7 ^= chainv6
            chainv6 |= chainv4
            tmp ^= chainv6
            chainv4 ^= chainv7
            chainv7 &= chainv6
            chainv6 ^= chainv5
            chainv5 = tmp
            chainv4 ^= chainv0
            chainv0 = (chainv0 << 2) | (chainv0 >> 30)
            chainv0 ^= chainv4
            chainv4 = (chainv4 << 14) | (chainv4 >> 18)
            chainv4 ^= chainv0
            chainv0 = (chainv0 << 10) | (chainv0 >> 22)
            chainv0 ^= chainv4
            chainv4 = (chainv4 << 1) | (chainv4 >> 31)
            chainv5 ^= chainv1
            chainv1 = (chainv1 << 2) | (chainv1 >> 30)
            chainv1 ^= chainv5
            chainv5 = (chainv5 << 14) | (chainv5 >> 18)
            chainv5 ^= chainv1
            chainv1 = (chainv1 << 10) | (chainv1 >> 22)
            chainv1 ^= chainv5
            chainv5 = (chainv5 << 1) | (chainv5 >> 31)
            chainv6 ^= chainv2
            chainv2 = (chainv2 << 2) | (chainv2 >> 30)
            chainv2 ^= chainv6
            chainv6 = (chainv6 << 14) | (chainv6 >> 18)
            chainv6 ^= chainv2
            chainv2 = (chainv2 << 10) | (chainv2 >> 22)
            chainv2 ^= chainv6
            chainv6 = (chainv6 << 1) | (chainv6 >> 31)
            chainv7 ^= chainv3
            chainv3 = (chainv3 << 2) | (chainv3 >> 30)
            chainv3 ^= chainv7
            chainv7 = (chainv7 << 14) | (chainv7 >> 18)
            chainv7 ^= chainv3
            chainv3 = (chainv3 << 10) | (chainv3 >> 22)
            chainv3 ^= chainv7
            chainv7 = (chainv7 << 1) | (chainv7 >> 31)
            chainv0 ^= CNS[(2 * i)]
            chainv4 ^= CNS[(2 * i) + 1]
        }

        state[0] = chainv0
        chainv0 = state[0 + 8]
        state[1] = chainv1
        chainv1 = state[1 + 8]
        state[2] = chainv2
        chainv2 = state[2 + 8]
        state[3] = chainv3
        chainv3 = state[3 + 8]
        state[4] = chainv4
        chainv4 = state[4 + 8]
        state[5] = chainv5
        chainv5 = state[5 + 8]
        state[6] = chainv6
        chainv6 = state[6 + 8]
        state[7] = chainv7
        chainv7 = state[7 + 8]

        chainv4 = (chainv4 << 1) | (chainv4 >> 31)
        chainv5 = (chainv5 << 1) | (chainv5 >> 31)
        chainv6 = (chainv6 << 1) | (chainv6 >> 31)
        chainv7 = (chainv7 << 1) | (chainv7 >> 31)

        for (i in 0..8) {
            tmp = chainv0
            chainv0 |= chainv1
            chainv2 ^= chainv3
            chainv1 = !chainv1
            chainv0 ^= chainv3
            chainv3 &= tmp
            chainv1 ^= chainv3
            chainv3 ^= chainv2
            chainv2 &= chainv0
            chainv0 = !chainv0
            chainv2 ^= chainv1
            chainv1 |= chainv3
            tmp ^= chainv1
            chainv3 ^= chainv2
            chainv2 &= chainv1
            chainv1 ^= chainv0
            chainv0 = tmp
            tmp = chainv5
            chainv5 |= chainv6
            chainv7 ^= chainv4
            chainv6 = !chainv6
            chainv5 ^= chainv4
            chainv4 &= tmp
            chainv6 ^= chainv4
            chainv4 ^= chainv7
            chainv7 &= chainv5
            chainv5 = !chainv5
            chainv7 ^= chainv6
            chainv6 |= chainv4
            tmp ^= chainv6
            chainv4 ^= chainv7
            chainv7 &= chainv6
            chainv6 ^= chainv5
            chainv5 = tmp
            chainv4 ^= chainv0
            chainv0 = (chainv0 << 2) | (chainv0 >> 30)
            chainv0 ^= chainv4
            chainv4 = (chainv4 << 14) | (chainv4 >> 18)
            chainv4 ^= chainv0
            chainv0 = (chainv0 << 10) | (chainv0 >> 22)
            chainv0 ^= chainv4
            chainv4 = (chainv4 << 1) | (chainv4 >> 31)
            chainv5 ^= chainv1
            chainv1 = (chainv1 << 2) | (chainv1 >> 30)
            chainv1 ^= chainv5
            chainv5 = (chainv5 << 14) | (chainv5 >> 18)
            chainv5 ^= chainv1
            chainv1 = (chainv1 << 10) | (chainv1 >> 22)
            chainv1 ^= chainv5
            chainv5 = (chainv5 << 1) | (chainv5 >> 31)
            chainv6 ^= chainv2
            chainv2 = (chainv2 << 2) | (chainv2 >> 30)
            chainv2 ^= chainv6
            chainv6 = (chainv6 << 14) | (chainv6 >> 18)
            chainv6 ^= chainv2
            chainv2 = (chainv2 << 10) | (chainv2 >> 22)
            chainv2 ^= chainv6
            chainv6 = (chainv6 << 1) | (chainv6 >> 31)
            chainv7 ^= chainv3
            chainv3 = (chainv3 << 2) | (chainv3 >> 30)
            chainv3 ^= chainv7
            chainv7 = (chainv7 << 14) | (chainv7 >> 18)
            chainv7 ^= chainv3
            chainv3 = (chainv3 << 10) | (chainv3 >> 22)
            chainv3 ^= chainv7
            chainv7 = (chainv7 << 1) | (chainv7 >> 31)
            chainv0 ^= CNS[(2 * i) + 16]
            chainv4 ^= CNS[(2 * i) + 16 + 1]
        }

        state[8 + 0] = chainv0
        chainv0 = state[0 + 16]
        state[8 + 1] = chainv1
        chainv1 = state[1 + 16]
        state[8 + 2] = chainv2
        chainv2 = state[2 + 16]
        state[8 + 3] = chainv3
        chainv3 = state[3 + 16]
        state[8 + 4] = chainv4
        chainv4 = state[4 + 16]
        state[8 + 5] = chainv5
        chainv5 = state[5 + 16]
        state[8 + 6] = chainv6
        chainv6 = state[6 + 16]
        state[8 + 7] = chainv7
        chainv7 = state[7 + 16]

        chainv4 = (chainv4 << 2) | (chainv4 >> 30)
        chainv5 = (chainv5 << 2) | (chainv5 >> 30)
        chainv6 = (chainv6 << 2) | (chainv6 >> 30)
        chainv7 = (chainv7 << 2) | (chainv7 >> 30)

        for (i in 0..8) {
            tmp = chainv0
            chainv0 |= chainv1
            chainv2 ^= chainv3
            chainv1 = !chainv1
            chainv0 ^= chainv3
            chainv3 &= tmp
            chainv1 ^= chainv3
            chainv3 ^= chainv2
            chainv2 &= chainv0
            chainv0 = !chainv0
            chainv2 ^= chainv1
            chainv1 |= chainv3
            tmp ^= chainv1
            chainv3 ^= chainv2
            chainv2 &= chainv1
            chainv1 ^= chainv0
            chainv0 = tmp
            tmp = chainv5
            chainv5 |= chainv6
            chainv7 ^= chainv4
            chainv6 = !chainv6
            chainv5 ^= chainv4
            chainv4 &= tmp
            chainv6 ^= chainv4
            chainv4 ^= chainv7
            chainv7 &= chainv5
            chainv5 = !chainv5
            chainv7 ^= chainv6
            chainv6 |= chainv4
            tmp ^= chainv6
            chainv4 ^= chainv7
            chainv7 &= chainv6
            chainv6 ^= chainv5
            chainv5 = tmp
            chainv4 ^= chainv0
            chainv0 = (chainv0 << 2) | (chainv0 >> 30)
            chainv0 ^= chainv4
            chainv4 = (chainv4 << 14) | (chainv4 >> 18)
            chainv4 ^= chainv0
            chainv0 = (chainv0 << 10) | (chainv0 >> 22)
            chainv0 ^= chainv4
            chainv4 = (chainv4 << 1) | (chainv4 >> 31)
            chainv5 ^= chainv1
            chainv1 = (chainv1 << 2) | (chainv1 >> 30)
            chainv1 ^= chainv5
            chainv5 = (chainv5 << 14) | (chainv5 >> 18)
            chainv5 ^= chainv1
            chainv1 = (chainv1 << 10) | (chainv1 >> 22)
            chainv1 ^= chainv5
            chainv5 = (chainv5 << 1) | (chainv5 >> 31)
            chainv6 ^= chainv2
            chainv2 = (chainv2 << 2) | (chainv2 >> 30)
            chainv2 ^= chainv6
            chainv6 = (chainv6 << 14) | (chainv6 >> 18)
            chainv6 ^= chainv2
            chainv2 = (chainv2 << 10) | (chainv2 >> 22)
            chainv2 ^= chainv6
            chainv6 = (chainv6 << 1) | (chainv6 >> 31)
            chainv7 ^= chainv3
            chainv3 = (chainv3 << 2) | (chainv3 >> 30)
            chainv3 ^= chainv7
            chainv7 = (chainv7 << 14) | (chainv7 >> 18)
            chainv7 ^= chainv3
            chainv3 = (chainv3 << 10) | (chainv3 >> 22)
            chainv3 ^= chainv7
            chainv7 = (chainv7 << 1) | (chainv7 >> 31)
            chainv0 ^= CNS[(2 * i) + 32]
            chainv4 ^= CNS[(2 * i) + 32 + 1]
        }

        state[0 + 16] = chainv0
        state[1 + 16] = chainv1
        state[2 + 16] = chainv2
        state[3 + 16] = chainv3
        state[4 + 16] = chainv4
        state[5 + 16] = chainv5
        state[6 + 16] = chainv6
        state[7 + 16] = chainv7
    }
}
