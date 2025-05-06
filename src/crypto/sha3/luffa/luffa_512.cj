package hashlib4cj.crypto.sha3.luffa

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Luffa512 <: LuffaBase {
    public init() {
        super(HashSize512)
        resultBlocks = 5
        ivLength = 40

        initialize();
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
        println("data: ${data}")
        var t = Array<UInt32>(40, repeat: 0)

        for (i in 0..8) {
            for (j in 0..5) {
                t[i] ^= state[i + 8 * j]
            }
        }


        tmp = t[7]
        t[7] = t[6]
        t[6] = t[5]
        t[5] = t[4]
        t[4] = t[3] ^ tmp
        t[3] = t[2] ^ tmp
        t[2] = t[1]
        t[1] = t[0] ^ tmp
        t[0] = tmp

        for (j in 0..5) {
            for (i in 0..8) {
                state[i + 8 * j] ^= t[i]
            }
        }

        for (j in 0..5) {
            for (i in 0..8) {
                t[i + 8 * j] = state[i + 8 * j]
            }
        }

        for (j in 0..5) {
            tmp = state[7 + (8 * j)]
            state[7 + (8 * j)] = state[6 + (8 * j)]
            state[6 + (8 * j)] = state[5 + (8 * j)]
            state[5 + (8 * j)] = state[4 + (8 * j)]
            state[4 + (8 * j)] = state[3 + (8 * j)] ^ tmp
            state[3 + (8 * j)] = state[2 + (8 * j)] ^ tmp
            state[2 + (8 * j)] = state[1 + (8 * j)]
            state[1 + (8 * j)] = state[0 + (8 * j)] ^ tmp
            state[8 * j] = tmp
        }

        for (j in 0..5) {
            for (i in 0..8) {
                state[8 * j + i] ^= t[8 * ((j + 1) % 5) + i]
            }
        }

        for (j in 0..5) {
            for (i in 0..8) {
                t[i + 8 * j] = state[i + 8 * j]
            }
        }

        for (j in 0..5) {
            tmp = state[7 + (8 * j)]
            state[7 + (8 * j)] = state[6 + (8 * j)]
            state[6 + (8 * j)] = state[5 + (8 * j)]
            state[5 + (8 * j)] = state[4 + (8 * j)]
            state[4 + (8 * j)] = state[3 + (8 * j)] ^ tmp
            state[3 + (8 * j)] = state[2 + (8 * j)] ^ tmp
            state[2 + (8 * j)] = state[1 + (8 * j)]
            state[1 + (8 * j)] = state[0 + (8 * j)] ^ tmp
            state[8 * j] = tmp
        }

        for (j in 0..5) {
            for (i in 0..8) {
                state[8 * j + i] ^= t[8 * ((j + 4) % 5) + i]
            }
        }

        for (j in 0..5) {
            for (i in 0..8) {
                state[i + 8 * j] ^= data[i]
            }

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

        state[16 + 0] = chainv0
        chainv0 = state[0 + 24]
        state[16 + 1] = chainv1
        chainv1 = state[1 + 24]
        state[16 + 2] = chainv2
        chainv2 = state[2 + 24]
        state[16 + 3] = chainv3
        chainv3 = state[3 + 24]
        state[16 + 4] = chainv4
        chainv4 = state[4 + 24]
        state[16 + 5] = chainv5
        chainv5 = state[5 + 24]
        state[16 + 6] = chainv6
        chainv6 = state[6 + 24]
        state[16 + 7] = chainv7
        chainv7 = state[7 + 24]

        chainv4 = (chainv4 << 3) | (chainv4 >> 29)
        chainv5 = (chainv5 << 3) | (chainv5 >> 29)
        chainv6 = (chainv6 << 3) | (chainv6 >> 29)
        chainv7 = (chainv7 << 3) | (chainv7 >> 29)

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
            chainv0 ^= CNS[(2 * i) + 48]
            chainv4 ^= CNS[(2 * i) + 48 + 1]
        }

        state[24 + 0] = chainv0
        chainv0 = state[0 + 32]
        state[24 + 1] = chainv1
        chainv1 = state[1 + 32]
        state[24 + 2] = chainv2
        chainv2 = state[2 + 32]
        state[24 + 3] = chainv3
        chainv3 = state[3 + 32]
        state[24 + 4] = chainv4
        chainv4 = state[4 + 32]
        state[24 + 5] = chainv5
        chainv5 = state[5 + 32]
        state[24 + 6] = chainv6
        chainv6 = state[6 + 32]
        state[24 + 7] = chainv7
        chainv7 = state[7 + 32]

        chainv4 = (chainv4 << 4) | (chainv4 >> 28)
        chainv5 = (chainv5 << 4) | (chainv5 >> 28)
        chainv6 = (chainv6 << 4) | (chainv6 >> 28)
        chainv7 = (chainv7 << 4) | (chainv7 >> 28)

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
            chainv0 ^= CNS[(2 * i) + 64]
            chainv4 ^= CNS[(2 * i) + 64 + 1]
        }

        state[0 + 32] = chainv0
        state[1 + 32] = chainv1
        state[2 + 32] = chainv2
        state[3 + 32] = chainv3
        state[4 + 32] = chainv4
        state[5 + 32] = chainv5
        state[6 + 32] = chainv6
        state[7 + 32] = chainv7
    }
}
