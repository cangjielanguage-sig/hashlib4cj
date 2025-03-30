package hashlib4cj.crypto.sha3.hamsi

import hashlib4cj.*
import hashlib4cj.toolkit.*

internal abstract class Hamsi256Base <: HamsiBase {
    protected init(size: HashSize) {
        super(size, 4)
    }

    protected override func transformBlock(data: Array<UInt8>, index: Int) {
        var block0: UInt32
        var block1: UInt32
        var block2: UInt32
        var block3: UInt32
        var block4: UInt32
        var block5: UInt32
        var block6: UInt32
        var block7: UInt32
        var block8: UInt32
        var block9: UInt32
        var block10: UInt32
        var block11: UInt32
        var block12: UInt32
        var block13: UInt32
        var block14: UInt32
        var block15: UInt32
        var block16: UInt32
        var block17: UInt32
        var block18: UInt32
        var block19: UInt32

        block0 = T256[0][Int64(data[index]) * 8] ^ T256[1][Int64(data[index + 1]) * 8] ^ T256[2][Int64(data[index + 2]) *
                8] ^ T256[3][Int64(data[index + 3]) * 8]
        block1 = T256[0][Int64(data[index]) * 8 + 1] ^ T256[1][Int64(data[index + 1]) * 8 + 1] ^ T256[2][Int64(data[index +
                    2]) * 8 + 1] ^ T256[3][Int64(data[index + 3]) * 8 + 1]
        block2 = state[0]
        block3 = state[1]
        block4 = state[2]
        block5 = state[3]
        block6 = T256[0][Int64(data[index]) * 8 + 2] ^ T256[1][Int64(data[index + 1]) * 8 + 2] ^ T256[2][Int64(data[index +
                    2]) * 8 + 2] ^ T256[3][Int64(data[index + 3]) * 8 + 2]
        block7 = T256[0][Int64(data[index]) * 8 + 3] ^ T256[1][Int64(data[index + 1]) * 8 + 3] ^ T256[2][Int64(data[index +
                    2]) * 8 + 3] ^ T256[3][Int64(data[index + 3]) * 8 + 3]
        block8 = T256[0][Int64(data[index]) * 8 + 4] ^ T256[1][Int64(data[index + 1]) * 8 + 4] ^ T256[2][Int64(data[index +
                    2]) * 8 + 4] ^ T256[3][Int64(data[index + 3]) * 8 + 4]
        block9 = T256[0][Int64(data[index]) * 8 + 5] ^ T256[1][Int64(data[index + 1]) * 8 + 5] ^ T256[2][Int64(data[index +
                    2]) * 8 + 5] ^ T256[3][Int64(data[index + 3]) * 8 + 5]
        block10 = state[4]
        block11 = state[5]
        block12 = state[6]
        block13 = state[7]
        block14 = T256[0][Int64(data[index]) * 8 + 6] ^ T256[1][Int64(data[index + 1]) * 8 + 6] ^ T256[2][Int64(data[index +
                    2]) * 8 + 6] ^ T256[3][Int64(data[index + 3]) * 8 + 6]
        block15 = T256[0][Int64(data[index]) * 8 + 7] ^ T256[1][Int64(data[index + 1]) * 8 + 7] ^ T256[2][Int64(data[index +
                    2]) * 8 + 7] ^ T256[3][Int64(data[index + 3]) * 8 + 7]

        for (i in 0..rounds) {
            block0 ^= alpha[0]
            block1 ^= alpha[1] ^ UInt32(i)
            block2 ^= alpha[2]
            block3 ^= alpha[3]
            block4 ^= alpha[8]
            block5 ^= alpha[9]
            block6 ^= alpha[10]
            block7 ^= alpha[11]
            block8 ^= alpha[16]
            block9 ^= alpha[17]
            block10 ^= alpha[18]
            block11 ^= alpha[19]
            block12 ^= alpha[24]
            block13 ^= alpha[25]
            block14 ^= alpha[26]
            block15 ^= alpha[27]

            block16 = block0
            block17 = block1
            block18 = block2
            block19 = block3
            block0 &= block8
            block1 &= block9
            block2 &= block10
            block3 &= block11
            block0 ^= block12
            block1 ^= block13
            block2 ^= block14
            block3 ^= block15
            block8 ^= block4
            block9 ^= block5
            block10 ^= block6
            block11 ^= block7
            block8 ^= block0
            block9 ^= block1
            block10 ^= block2
            block11 ^= block3
            block12 |= block16
            block13 |= block17
            block14 |= block18
            block15 |= block19
            block12 ^= block4
            block13 ^= block5
            block14 ^= block6
            block15 ^= block7
            block16 ^= block8
            block17 ^= block9
            block18 ^= block10
            block19 ^= block11
            block4 = block12
            block5 = block13
            block6 = block14
            block7 = block15
            block12 |= block16
            block13 |= block17
            block14 |= block18
            block15 |= block19
            block12 ^= block0
            block13 ^= block1
            block14 ^= block2
            block15 ^= block3
            block0 &= block4
            block1 &= block5
            block2 &= block6
            block3 &= block7
            block16 ^= block0
            block17 ^= block1
            block18 ^= block2
            block19 ^= block3
            block4 ^= block12
            block5 ^= block13
            block6 ^= block14
            block7 ^= block15
            block4 ^= block16
            block5 ^= block17
            block6 ^= block18
            block7 ^= block19
            block16 = !block16
            block17 = !block17
            block18 = !block18
            block19 = !block19
            block0 = block8
            block1 = block9
            block2 = block10
            block3 = block11
            block8 = block4
            block9 = block5
            block10 = block6
            block11 = block7
            block4 = block12
            block5 = block13
            block6 = block14
            block7 = block15
            block12 = block16
            block13 = block17
            block14 = block18
            block15 = block19

            block0 = (block0 << 13) | (block0 >> 19)
            block10 = (block10 << 3) | (block10 >> 29)
            block5 ^= block0 ^ block10
            block15 ^= block10 ^ (block0 << 3)
            block5 = (block5 << 1) | (block5 >> 31)
            block15 = (block15 << 7) | (block15 >> 25)
            block0 ^= block5 ^ block15
            block10 ^= block15 ^ (block5 << 7)
            block0 = (block0 << 5) | (block0 >> 27)
            block10 = (block10 << 22) | (block10 >> 10)
            block1 = (block1 << 13) | (block1 >> 19)
            block11 = (block11 << 3) | (block11 >> 29)
            block6 ^= block1 ^ block11
            block12 ^= block11 ^ (block1 << 3)
            block6 = (block6 << 1) | (block6 >> 31)
            block12 = (block12 << 7) | (block12 >> 25)
            block1 ^= block6 ^ block12
            block11 ^= block12 ^ (block6 << 7)
            block1 = (block1 << 5) | (block1 >> 27)
            block11 = (block11 << 22) | (block11 >> 10)
            block2 = (block2 << 13) | (block2 >> 19)
            block8 = (block8 << 3) | (block8 >> 29)
            block7 ^= block2 ^ block8
            block13 ^= block8 ^ (block2 << 3)
            block7 = (block7 << 1) | (block7 >> 31)
            block13 = (block13 << 7) | (block13 >> 25)
            block2 ^= block7 ^ block13
            block8 ^= block13 ^ (block7 << 7)
            block2 = (block2 << 5) | (block2 >> 27)
            block8 = (block8 << 22) | (block8 >> 10)
            block3 = (block3 << 13) | (block3 >> 19)
            block9 = (block9 << 3) | (block9 >> 29)
            block4 ^= block3 ^ block9
            block14 ^= block9 ^ (block3 << 3)
            block4 = (block4 << 1) | (block4 >> 31)
            block14 = (block14 << 7) | (block14 >> 25)
            block3 ^= block4 ^ block14
            block9 ^= block14 ^ (block4 << 7)
            block3 = (block3 << 5) | (block3 >> 27)
            block9 = (block9 << 22) | (block9 >> 10)
        }

        state[0] ^= block0
        state[1] ^= block1
        state[2] ^= block2
        state[3] ^= block3
        state[4] ^= block8
        state[5] ^= block9
        state[6] ^= block10
        state[7] ^= block11
    }
}
