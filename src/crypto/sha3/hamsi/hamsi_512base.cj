package hashlib4cj.crypto.sha3.hamsi

import hashlib4cj.*
import hashlib4cj.toolkit.*

internal abstract class Hamsi512Base <: HamsiBase {
    protected init(size: HashSize) {
        super(size, 8)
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
        var block20: UInt32
        var block21: UInt32
        var block22: UInt32
        var block23: UInt32
        var block24: UInt32
        var block25: UInt32
        var block26: UInt32
        var block27: UInt32
        var block28: UInt32
        var block29: UInt32
        var block30: UInt32
        var block31: UInt32
        var block32: UInt32
        var block33: UInt32
        var block34: UInt32
        var block35: UInt32
        var block36: UInt32
        var block37: UInt32
        var block38: UInt32
        var block39: UInt32

        block0 = T512[0][Int64(data[index]) * 16] ^ T512[1][Int64(data[index + 1]) * 16] ^ T512[2][Int64(data[index + 2]) *
                16] ^ T512[3][Int64(data[index + 3]) * 16] ^ T512[4][Int64(data[index + 4]) * 16] ^ T512[5][Int64(data[index +
                    5]) * 16] ^ T512[6][Int64(data[index + 6]) * 16] ^ T512[7][Int64(data[index + 7]) * 16]
        block1 = T512[0][Int64(data[index]) * 16 + 1] ^ T512[1][Int64(data[index + 1]) * 16 + 1] ^ T512[2][Int64(data[index +
                    2]) * 16 + 1] ^ T512[3][Int64(data[index + 3]) * 16 + 1] ^ T512[4][Int64(data[index + 4]) * 16 + 1] ^
            T512[5][Int64(data[index + 5]) * 16 + 1] ^ T512[6][Int64(data[index + 6]) * 16 + 1] ^ T512[7][Int64(data[index +
                    7]) * 16 + 1]
        block2 = state[0]
        block3 = state[1]
        block4 = T512[0][Int64(data[index]) * 16 + 2] ^ T512[1][Int64(data[index + 1]) * 16 + 2] ^ T512[2][Int64(data[index +
                    2]) * 16 + 2] ^ T512[3][Int64(data[index + 3]) * 16 + 2] ^ T512[4][Int64(data[index + 4]) * 16 + 2] ^
            T512[5][Int64(data[index + 5]) * 16 + 2] ^ T512[6][Int64(data[index + 6]) * 16 + 2] ^ T512[7][Int64(data[index +
                    7]) * 16 + 2]
        block5 = T512[0][Int64(data[index]) * 16 + 3] ^ T512[1][Int64(data[index + 1]) * 16 + 3] ^ T512[2][Int64(data[index +
                    2]) * 16 + 3] ^ T512[3][Int64(data[index + 3]) * 16 + 3] ^ T512[4][Int64(data[index + 4]) * 16 + 3] ^
            T512[5][Int64(data[index + 5]) * 16 + 3] ^ T512[6][Int64(data[index + 6]) * 16 + 3] ^ T512[7][Int64(data[index +
                    7]) * 16 + 3]
        block6 = state[2]
        block7 = state[3]
        block8 = state[4]
        block9 = state[5]
        block10 = T512[0][Int64(data[index]) * 16 + 4] ^ T512[1][Int64(data[index + 1]) * 16 + 4] ^ T512[2][Int64(data[index +
                    2]) * 16 + 4] ^ T512[3][Int64(data[index + 3]) * 16 + 4] ^ T512[4][Int64(data[index + 4]) * 16 + 4] ^
            T512[5][Int64(data[index + 5]) * 16 + 4] ^ T512[6][Int64(data[index + 6]) * 16 + 4] ^ T512[7][Int64(data[index +
                    7]) * 16 + 4]
        block11 = T512[0][Int64(data[index]) * 16 + 5] ^ T512[1][Int64(data[index + 1]) * 16 + 5] ^ T512[2][Int64(data[index +
                    2]) * 16 + 5] ^ T512[3][Int64(data[index + 3]) * 16 + 5] ^ T512[4][Int64(data[index + 4]) * 16 + 5] ^
            T512[5][Int64(data[index + 5]) * 16 + 5] ^ T512[6][Int64(data[index + 6]) * 16 + 5] ^ T512[7][Int64(data[index +
                    7]) * 16 + 5]
        block12 = state[6]
        block13 = state[7]
        block14 = T512[0][Int64(data[index]) * 16 + 6] ^ T512[1][Int64(data[index + 1]) * 16 + 6] ^ T512[2][Int64(data[index +
                    2]) * 16 + 6] ^ T512[3][Int64(data[index + 3]) * 16 + 6] ^ T512[4][Int64(data[index + 4]) * 16 + 6] ^
            T512[5][Int64(data[index + 5]) * 16 + 6] ^ T512[6][Int64(data[index + 6]) * 16 + 6] ^ T512[7][Int64(data[index +
                    7]) * 16 + 6]
        block15 = T512[0][Int64(data[index]) * 16 + 7] ^ T512[1][Int64(data[index + 1]) * 16 + 7] ^ T512[2][Int64(data[index +
                    2]) * 16 + 7] ^ T512[3][Int64(data[index + 3]) * 16 + 7] ^ T512[4][Int64(data[index + 4]) * 16 + 7] ^
            T512[5][Int64(data[index + 5]) * 16 + 7] ^ T512[6][Int64(data[index + 6]) * 16 + 7] ^ T512[7][Int64(data[index +
                    7]) * 16 + 7]
        block16 = T512[0][Int64(data[index]) * 16 + 8] ^ T512[1][Int64(data[index + 1]) * 16 + 8] ^ T512[2][Int64(data[index +
                    2]) * 16 + 8] ^ T512[3][Int64(data[index + 3]) * 16 + 8] ^ T512[4][Int64(data[index + 4]) * 16 + 8] ^
            T512[5][Int64(data[index + 5]) * 16 + 8] ^ T512[6][Int64(data[index + 6]) * 16 + 8] ^ T512[7][Int64(data[index +
                    7]) * 16 + 8]
        block17 = T512[0][Int64(data[index]) * 16 + 9] ^ T512[1][Int64(data[index + 1]) * 16 + 9] ^ T512[2][Int64(data[index +
                    2]) * 16 + 9] ^ T512[3][Int64(data[index + 3]) * 16 + 9] ^ T512[4][Int64(data[index + 4]) * 16 + 9] ^
            T512[5][Int64(data[index + 5]) * 16 + 9] ^ T512[6][Int64(data[index + 6]) * 16 + 9] ^ T512[7][Int64(data[index +
                    7]) * 16 + 9]
        block18 = state[8]
        block19 = state[9]
        block20 = T512[0][Int64(data[index]) * 16 + 10] ^ T512[1][Int64(data[index + 1]) * 16 + 10] ^ T512[2][Int64(data[index +
                    2]) * 16 + 10] ^ T512[3][Int64(data[index + 3]) * 16 + 10] ^ T512[4][Int64(data[index + 4]) * 16 + 10] ^
            T512[5][Int64(data[index + 5]) * 16 + 10] ^ T512[6][Int64(data[index + 6]) * 16 + 10] ^ T512[7][Int64(data[index +
                    7]) * 16 + 10]
        block21 = T512[0][Int64(data[index]) * 16 + 11] ^ T512[1][Int64(data[index + 1]) * 16 + 11] ^ T512[2][Int64(data[index +
                    2]) * 16 + 11] ^ T512[3][Int64(data[index + 3]) * 16 + 11] ^ T512[4][Int64(data[index + 4]) * 16 + 11] ^
            T512[5][Int64(data[index + 5]) * 16 + 11] ^ T512[6][Int64(data[index + 6]) * 16 + 11] ^ T512[7][Int64(data[index +
                    7]) * 16 + 11]
        block22 = state[10]
        block23 = state[11]
        block24 = state[12]
        block25 = state[13]
        block26 = T512[0][Int64(data[index]) * 16 + 12] ^ T512[1][Int64(data[index + 1]) * 16 + 12] ^ T512[2][Int64(data[index +
                    2]) * 16 + 12] ^ T512[3][Int64(data[index + 3]) * 16 + 12] ^ T512[4][Int64(data[index + 4]) * 16 + 12] ^
            T512[5][Int64(data[index + 5]) * 16 + 12] ^ T512[6][Int64(data[index + 6]) * 16 + 12] ^ T512[7][Int64(data[index +
                    7]) * 16 + 12]
        block27 = T512[0][Int64(data[index]) * 16 + 13] ^ T512[1][Int64(data[index + 1]) * 16 + 13] ^ T512[2][Int64(data[index +
                    2]) * 16 + 13] ^ T512[3][Int64(data[index + 3]) * 16 + 13] ^ T512[4][Int64(data[index + 4]) * 16 + 13] ^
            T512[5][Int64(data[index + 5]) * 16 + 13] ^ T512[6][Int64(data[index + 6]) * 16 + 13] ^ T512[7][Int64(data[index +
                    7]) * 16 + 13]
        block28 = state[14]
        block29 = state[15]
        block30 = T512[0][Int64(data[index]) * 16 + 14] ^ T512[1][Int64(data[index + 1]) * 16 + 14] ^ T512[2][Int64(data[index +
                    2]) * 16 + 14] ^ T512[3][Int64(data[index + 3]) * 16 + 14] ^ T512[4][Int64(data[index + 4]) * 16 + 14] ^
            T512[5][Int64(data[index + 5]) * 16 + 14] ^ T512[6][Int64(data[index + 6]) * 16 + 14] ^ T512[7][Int64(data[index +
                    7]) * 16 + 14]
        block31 = T512[0][Int64(data[index]) * 16 + 15] ^ T512[1][Int64(data[index + 1]) * 16 + 15] ^ T512[2][Int64(data[index +
                    2]) * 16 + 15] ^ T512[3][Int64(data[index + 3]) * 16 + 15] ^ T512[4][Int64(data[index + 4]) * 16 + 15] ^
            T512[5][Int64(data[index + 5]) * 16 + 15] ^ T512[6][Int64(data[index + 6]) * 16 + 15] ^ T512[7][Int64(data[index +
                    7]) * 16 + 15]

        for (i in 0..rounds) {
            block0 ^= alpha[0]
            block1 ^= alpha[1] ^ UInt32(i)
            block2 ^= alpha[2]
            block3 ^= alpha[3]
            block4 ^= alpha[4]
            block5 ^= alpha[5]
            block6 ^= alpha[6]
            block7 ^= alpha[7]
            block8 ^= alpha[8]
            block9 ^= alpha[9]
            block10 ^= alpha[10]
            block11 ^= alpha[11]
            block12 ^= alpha[12]
            block13 ^= alpha[13]
            block14 ^= alpha[14]
            block15 ^= alpha[15]
            block16 ^= alpha[16]
            block17 ^= alpha[17]
            block18 ^= alpha[18]
            block19 ^= alpha[19]
            block20 ^= alpha[20]
            block21 ^= alpha[21]
            block22 ^= alpha[22]
            block23 ^= alpha[23]
            block24 ^= alpha[24]
            block25 ^= alpha[25]
            block26 ^= alpha[26]
            block27 ^= alpha[27]
            block28 ^= alpha[28]
            block29 ^= alpha[29]
            block30 ^= alpha[30]
            block31 ^= alpha[31]

            block32 = block0
            block33 = block1
            block34 = block2
            block35 = block3
            block36 = block4
            block37 = block5
            block38 = block6
            block39 = block7

            block0 &= block16
            block1 &= block17
            block2 &= block18
            block3 &= block19
            block4 &= block20
            block5 &= block21
            block6 &= block22
            block7 &= block23
            block0 ^= block24
            block1 ^= block25
            block2 ^= block26
            block3 ^= block27
            block4 ^= block28
            block5 ^= block29
            block6 ^= block30
            block7 ^= block31
            block16 ^= block8
            block17 ^= block9
            block18 ^= block10
            block19 ^= block11
            block20 ^= block12
            block21 ^= block13
            block22 ^= block14
            block23 ^= block15
            block16 ^= block0
            block17 ^= block1
            block18 ^= block2
            block19 ^= block3
            block20 ^= block4
            block21 ^= block5
            block22 ^= block6
            block23 ^= block7
            block24 |= block32
            block25 |= block33
            block26 |= block34
            block27 |= block35
            block28 |= block36
            block29 |= block37
            block30 |= block38
            block31 |= block39
            block24 ^= block8
            block25 ^= block9
            block26 ^= block10
            block27 ^= block11
            block28 ^= block12
            block29 ^= block13
            block30 ^= block14
            block31 ^= block15
            block32 ^= block16
            block33 ^= block17
            block34 ^= block18
            block35 ^= block19
            block36 ^= block20
            block37 ^= block21
            block38 ^= block22
            block39 ^= block23
            block8 = block24
            block9 = block25
            block10 = block26
            block11 = block27
            block12 = block28
            block13 = block29
            block14 = block30
            block15 = block31
            block24 |= block32
            block25 |= block33
            block26 |= block34
            block27 |= block35
            block28 |= block36
            block29 |= block37
            block30 |= block38
            block31 |= block39
            block24 ^= block0
            block25 ^= block1
            block26 ^= block2
            block27 ^= block3
            block28 ^= block4
            block29 ^= block5
            block30 ^= block6
            block31 ^= block7
            block0 &= block8
            block1 &= block9
            block2 &= block10
            block3 &= block11
            block4 &= block12
            block5 &= block13
            block6 &= block14
            block7 &= block15
            block32 ^= block0
            block33 ^= block1
            block34 ^= block2
            block35 ^= block3
            block36 ^= block4
            block37 ^= block5
            block38 ^= block6
            block39 ^= block7
            block8 ^= block24
            block9 ^= block25
            block10 ^= block26
            block11 ^= block27
            block12 ^= block28
            block13 ^= block29
            block14 ^= block30
            block15 ^= block31
            block8 ^= block32
            block9 ^= block33
            block10 ^= block34
            block11 ^= block35
            block12 ^= block36
            block13 ^= block37
            block14 ^= block38
            block15 ^= block39
            block32 = !block32
            block33 = !block33
            block34 = !block34
            block35 = !block35
            block36 = !block36
            block37 = !block37
            block38 = !block38
            block39 = !block39
            block0 = block16
            block1 = block17
            block2 = block18
            block3 = block19
            block4 = block20
            block5 = block21
            block6 = block22
            block7 = block23
            block16 = block8
            block17 = block9
            block18 = block10
            block19 = block11
            block20 = block12
            block21 = block13
            block22 = block14
            block23 = block15
            block8 = block24
            block9 = block25
            block10 = block26
            block11 = block27
            block12 = block28
            block13 = block29
            block14 = block30
            block15 = block31
            block24 = block32
            block25 = block33
            block26 = block34
            block27 = block35
            block28 = block36
            block29 = block37
            block30 = block38
            block31 = block39

            block0 = (block0 << 13) | (block0 >> 19)
            block18 = (block18 << 3) | (block18 >> 29)
            block9 ^= block0 ^ block18
            block27 ^= block18 ^ (block0 << 3)
            block9 = (block9 << 1) | (block9 >> 31)
            block27 = (block27 << 7) | (block27 >> 25)
            block0 ^= block9 ^ block27
            block18 ^= block27 ^ (block9 << 7)
            block0 = (block0 << 5) | (block0 >> 27)
            block18 = (block18 << 22) | (block18 >> 10)
            block1 = (block1 << 13) | (block1 >> 19)
            block19 = (block19 << 3) | (block19 >> 29)
            block10 ^= block1 ^ block19
            block28 ^= block19 ^ (block1 << 3)
            block10 = (block10 << 1) | (block10 >> 31)
            block28 = (block28 << 7) | (block28 >> 25)
            block1 ^= block10 ^ block28
            block19 ^= block28 ^ (block10 << 7)
            block1 = (block1 << 5) | (block1 >> 27)
            block19 = (block19 << 22) | (block19 >> 10)
            block2 = (block2 << 13) | (block2 >> 19)
            block20 = (block20 << 3) | (block20 >> 29)
            block11 ^= block2 ^ block20
            block29 ^= block20 ^ (block2 << 3)
            block11 = (block11 << 1) | (block11 >> 31)
            block29 = (block29 << 7) | (block29 >> 25)
            block2 ^= block11 ^ block29
            block20 ^= block29 ^ (block11 << 7)
            block2 = (block2 << 5) | (block2 >> 27)
            block20 = (block20 << 22) | (block20 >> 10)
            block3 = (block3 << 13) | (block3 >> 19)
            block21 = (block21 << 3) | (block21 >> 29)
            block12 ^= block3 ^ block21
            block30 ^= block21 ^ (block3 << 3)
            block12 = (block12 << 1) | (block12 >> 31)
            block30 = (block30 << 7) | (block30 >> 25)
            block3 ^= block12 ^ block30
            block21 ^= block30 ^ (block12 << 7)
            block3 = (block3 << 5) | (block3 >> 27)
            block21 = (block21 << 22) | (block21 >> 10)
            block4 = (block4 << 13) | (block4 >> 19)
            block22 = (block22 << 3) | (block22 >> 29)
            block13 ^= block4 ^ block22
            block31 ^= block22 ^ (block4 << 3)
            block13 = (block13 << 1) | (block13 >> 31)
            block31 = (block31 << 7) | (block31 >> 25)
            block4 ^= block13 ^ block31
            block22 ^= block31 ^ (block13 << 7)
            block4 = (block4 << 5) | (block4 >> 27)
            block22 = (block22 << 22) | (block22 >> 10)
            block5 = (block5 << 13) | (block5 >> 19)
            block23 = (block23 << 3) | (block23 >> 29)
            block14 ^= block5 ^ block23
            block24 ^= block23 ^ (block5 << 3)
            block14 = (block14 << 1) | (block14 >> 31)
            block24 = (block24 << 7) | (block24 >> 25)
            block5 ^= block14 ^ block24
            block23 ^= block24 ^ (block14 << 7)
            block5 = (block5 << 5) | (block5 >> 27)
            block23 = (block23 << 22) | (block23 >> 10)
            block6 = (block6 << 13) | (block6 >> 19)
            block16 = (block16 << 3) | (block16 >> 29)
            block15 ^= block6 ^ block16
            block25 ^= block16 ^ (block6 << 3)
            block15 = (block15 << 1) | (block15 >> 31)
            block25 = (block25 << 7) | (block25 >> 25)
            block6 ^= block15 ^ block25
            block16 ^= block25 ^ (block15 << 7)
            block6 = (block6 << 5) | (block6 >> 27)
            block16 = (block16 << 22) | (block16 >> 10)
            block7 = (block7 << 13) | (block7 >> 19)
            block17 = (block17 << 3) | (block17 >> 29)
            block8 ^= block7 ^ block17
            block26 ^= block17 ^ (block7 << 3)
            block8 = (block8 << 1) | (block8 >> 31)
            block26 = (block26 << 7) | (block26 >> 25)
            block7 ^= block8 ^ block26
            block17 ^= block26 ^ (block8 << 7)
            block7 = (block7 << 5) | (block7 >> 27)
            block17 = (block17 << 22) | (block17 >> 10)
            block0 = (block0 << 13) | (block0 >> 19)
            block5 = (block5 << 3) | (block5 >> 29)
            block2 ^= block0 ^ block5
            block7 ^= block5 ^ (block0 << 3)
            block2 = (block2 << 1) | (block2 >> 31)
            block7 = (block7 << 7) | (block7 >> 25)
            block0 ^= block2 ^ block7
            block5 ^= block7 ^ (block2 << 7)
            block0 = (block0 << 5) | (block0 >> 27)
            block5 = (block5 << 22) | (block5 >> 10)
            block9 = (block9 << 13) | (block9 >> 19)
            block12 = (block12 << 3) | (block12 >> 29)
            block11 ^= block9 ^ block12
            block14 ^= block12 ^ (block9 << 3)
            block11 = (block11 << 1) | (block11 >> 31)
            block14 = (block14 << 7) | (block14 >> 25)
            block9 ^= block11 ^ block14
            block12 ^= block14 ^ (block11 << 7)
            block9 = (block9 << 5) | (block9 >> 27)
            block12 = (block12 << 22) | (block12 >> 10)
            block16 = (block16 << 13) | (block16 >> 19)
            block21 = (block21 << 3) | (block21 >> 29)
            block19 ^= block16 ^ block21
            block22 ^= block21 ^ (block16 << 3)
            block19 = (block19 << 1) | (block19 >> 31)
            block22 = (block22 << 7) | (block22 >> 25)
            block16 ^= block19 ^ block22
            block21 ^= block22 ^ (block19 << 7)
            block16 = (block16 << 5) | (block16 >> 27)
            block21 = (block21 << 22) | (block21 >> 10)
            block25 = (block25 << 13) | (block25 >> 19)
            block28 = (block28 << 3) | (block28 >> 29)
            block26 ^= block25 ^ block28
            block31 ^= block28 ^ (block25 << 3)
            block26 = (block26 << 1) | (block26 >> 31)
            block31 = (block31 << 7) | (block31 >> 25)
            block25 ^= block26 ^ block31
            block28 ^= block31 ^ (block26 << 7)
            block25 = (block25 << 5) | (block25 >> 27)
            block28 = (block28 << 22) | (block28 >> 10)
        }

        state[0] ^= block0
        state[1] ^= block1
        state[2] ^= block2
        state[3] ^= block3
        state[4] ^= block4
        state[5] ^= block5
        state[6] ^= block6
        state[7] ^= block7
        state[8] ^= block16
        state[9] ^= block17
        state[10] ^= block18
        state[11] ^= block19
        state[12] ^= block20
        state[13] ^= block21
        state[14] ^= block22
        state[15] ^= block23
    }
}
