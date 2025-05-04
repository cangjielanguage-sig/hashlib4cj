package hashlib4cj.crypto

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Gost <: BlockHash & ICryptoNotBuildIn {
    private static let sbox1: Array<UInt32> = Array<UInt32>(256, repeat: 0)
    private static let sbox2: Array<UInt32> = Array<UInt32>(256, repeat: 0)
    private static let sbox3: Array<UInt32> = Array<UInt32>(256, repeat: 0)
    private static let sbox4: Array<UInt32> = Array<UInt32>(256, repeat: 0)

    static init() {
        let sbox: Array<Array<UInt32>> = [
            [4, 10, 9, 2, 13, 8, 0, 14, 6, 11, 1, 12, 7, 15, 5, 3],
            [14, 11, 4, 12, 6, 13, 15, 10, 2, 3, 8, 1, 0, 7, 5, 9],
            [5, 8, 1, 13, 10, 3, 4, 2, 14, 15, 12, 7, 6, 0, 9, 11],
            [7, 13, 10, 1, 0, 8, 9, 15, 14, 4, 6, 12, 11, 2, 5, 3],
            [6, 12, 7, 1, 5, 15, 13, 8, 4, 10, 9, 14, 0, 3, 11, 2],
            [4, 11, 10, 0, 7, 2, 1, 13, 3, 6, 8, 5, 9, 12, 15, 14],
            [13, 11, 4, 1, 3, 15, 5, 9, 0, 10, 14, 7, 6, 8, 2, 12],
            [1, 15, 13, 0, 5, 7, 10, 4, 9, 2, 3, 14, 6, 11, 8, 12]
        ]

        var i = 0
        for (a in 0..16) {
            let ax = sbox[1][a] << 15
            let bx = sbox[3][a] << 23
            let cx = sbox[5][a]
            let cxShifted = (cx >> 1) | (cx << 31)
            let dx = sbox[7][a] << 7

            for (b in 0..16) {
                sbox1[i] = ax | (sbox[0][b] << 11)
                sbox2[i] = bx | (sbox[2][b] << 19)
                sbox3[i] = cxShifted | (sbox[4][b] << 27)
                sbox4[i] = dx | (sbox[6][b] << 3)
                i += 1
            }
        }
    }

    private var state: Array<UInt32> = Array<UInt32>(8, repeat: 0)
    private var hash: Array<UInt32> = Array<UInt32>(8, repeat: 0)

    public init() {
        super(32, 32)
        initialize()
    }

    @OverflowWrapping
    private func compress(m: Array<UInt32>): Unit {
        var s = Array<UInt32>(8, repeat: 0)

        var u0 = hash[0]
        var u1 = hash[1]
        var u2 = hash[2]
        var u3 = hash[3]
        var u4 = hash[4]
        var u5 = hash[5]
        var u6 = hash[6]
        var u7 = hash[7]

        var v0 = m[0]
        var v1 = m[1]
        var v2 = m[2]
        var v3 = m[3]
        var v4 = m[4]
        var v5 = m[5]
        var v6 = m[6]
        var v7 = m[7]

        for (i in 0..8 : 2) {
            var w0 = u0 ^ v0
            var w1 = u1 ^ v1
            var w2 = u2 ^ v2
            var w3 = u3 ^ v3
            var w4 = u4 ^ v4
            var w5 = u5 ^ v5
            var w6 = u6 ^ v6
            var w7 = u7 ^ v7

            var key0 = maskToByte(w0) | (maskToByte(w2) << 8) | (maskToByte(w4) << 16) | (maskToByte(w6) << 24)
            var key1 = maskToByte(w0 >> 8) | (w2 & 0x0000ff00) | ((w4 & 0x0000ff00) << 8) | ((w6 & 0x0000ff00) << 16)
            var key2 = maskToByte(w0 >> 16) | ((w2 & 0x00ff0000) >> 8) | (w4 & 0x00ff0000) | ((w6 & 0x00ff0000) << 8)
            var key3 = (w0 >> 24) | ((w2 & 0xff000000) >> 16) | ((w4 & 0xff000000) >> 8) | (w6 & 0xff000000)
            var key4 = maskToByte(w1) | ((w3 & 0x000000ff) << 8) | ((w5 & 0x000000ff) << 16) | ((w7 & 0x000000ff) << 24)
            var key5 = maskToByte(w1 >> 8) | (w3 & 0x0000ff00) | ((w5 & 0x0000ff00) << 8) | ((w7 & 0x0000ff00) << 16)
            var key6 = maskToByte(w1 >> 16) | ((w3 & 0x00ff0000) >> 8) | (w5 & 0x00ff0000) | ((w7 & 0x00ff0000) << 8)
            var key7 = (w1 >> 24) | ((w3 & 0xff000000) >> 16) | ((w5 & 0xff000000) >> 8) | (w7 & 0xff000000)

            var r = hash[i]
            var l = hash[i + 1]

            var t = key0 + r
            l ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key1 + l
            r ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]

            t = key2 + r
            l ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key3 + l
            r ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key4 + r
            l ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key5 + l
            r ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key6 + r
            l ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key7 + l
            r ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key0 + r
            l ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key1 + l
            r ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key2 + r
            l ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key3 + l
            r ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key4 + r
            l ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key5 + l
            r ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key6 + r
            l ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key7 + l
            r ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key0 + r
            l ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key1 + l
            r ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key2 + r
            l ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key3 + l
            r ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key4 + r
            l ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key5 + l
            r ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key6 + r
            l ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key7 + l
            r ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key7 + r
            l ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key6 + l
            r ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key5 + r
            l ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key4 + l
            r ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key3 + r
            l ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key2 + l
            r ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key1 + r
            l ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]
            t = key0 + l
            r ^= sbox1[toIndex(t)] ^ sbox2[toIndex(t >> 8)] ^ sbox3[toIndex(t >> 16)] ^ sbox4[toIndex(t >> 24)]

            t = r
            r = l
            l = t

            s[i] = r
            s[i + 1] = l

            if (i == 6) {
                break
            }

            l = u0 ^ u2
            r = u1 ^ u3
            u0 = u2
            u1 = u3
            u2 = u4
            u3 = u5
            u4 = u6
            u5 = u7
            u6 = l
            u7 = r

            if (i == 2) {
                u0 ^= 0xff00ff00
                u1 ^= 0xff00ff00
                u2 ^= 0x00ff00ff
                u3 ^= 0x00ff00ff
                u4 ^= 0x00ffff00
                u5 ^= 0xff0000ff
                u6 ^= 0x000000ff
                u7 ^= 0xff00ffff
            }

            l = v0
            r = v2
            v0 = v4
            v2 = v6
            v4 = l ^ r
            v6 = v0 ^ r
            l = v1
            r = v3
            v1 = v5
            v3 = v7
            v5 = l ^ r
            v7 = v1 ^ r
        }

        u0 = m[0] ^ s[6]
        u1 = m[1] ^ s[7]
        u2 = m[2] ^ (s[0] << 16) ^ (s[0] >> 16) ^ (s[0] & 0xffff) ^ (s[1] & 0xffff) ^ (s[1] >> 16) ^ (s[2] << 16) ^ s[6] ^
            (s[6] << 16) ^ (s[7] & 0xffff0000) ^ (s[7] >> 16)
        u3 = m[3] ^ (s[0] & 0xffff) ^ (s[0] << 16) ^ (s[1] & 0xffff) ^ (s[1] << 16) ^ (s[1] >> 16) ^ (s[2] << 16) ^ (s[2] >>
            16) ^ (s[3] << 16) ^ s[6] ^ (s[6] << 16) ^ (s[6] >> 16) ^ (s[7] & 0xffff) ^ (s[7] << 16) ^ (s[7] >> 16)
        u4 = m[4] ^ (s[0] & 0xffff0000) ^ (s[0] << 16) ^ (s[0] >> 16) ^ (s[1] & 0xffff0000) ^ (s[1] >> 16) ^ (s[2] << 16) ^
            (s[2] >> 16) ^ (s[3] << 16) ^ (s[3] >> 16) ^ (s[4] << 16) ^ (s[6] << 16) ^ (s[6] >> 16) ^ (s[7] & 0xffff) ^ (s[7] <<
            16) ^ (s[7] >> 16)
        u5 = m[5] ^ (s[0] << 16) ^ (s[0] >> 16) ^ (s[0] & 0xffff0000) ^ (s[1] & 0xffff) ^ s[2] ^ (s[2] >> 16) ^ (s[3] <<
            16) ^ (s[3] >> 16) ^ (s[4] << 16) ^ (s[4] >> 16) ^ (s[5] << 16) ^ (s[6] << 16) ^ (s[6] >> 16) ^ (s[7] &
            0xffff0000) ^ (s[7] << 16) ^ (s[7] >> 16)
        u6 = m[6] ^ s[0] ^ (s[1] >> 16) ^ (s[2] << 16) ^ s[3] ^ (s[3] >> 16) ^ (s[4] << 16) ^ (s[4] >> 16) ^ (s[5] << 16) ^
            (s[5] >> 16) ^ s[6] ^ (s[6] << 16) ^ (s[6] >> 16) ^ (s[7] << 16)
        u7 = m[7] ^ (s[0] & 0xffff0000) ^ (s[0] << 16) ^ (s[1] & 0xffff) ^ (s[1] << 16) ^ (s[2] >> 16) ^ (s[3] << 16) ^ s[4] ^
            (s[4] >> 16) ^ (s[5] << 16) ^ (s[5] >> 16) ^ (s[6] >> 16) ^ (s[7] & 0xffff) ^ (s[7] << 16) ^ (s[7] >> 16)

        v0 = hash[0] ^ (u1 << 16) ^ (u0 >> 16)
        v1 = hash[1] ^ (u2 << 16) ^ (u1 >> 16)
        v2 = hash[2] ^ (u3 << 16) ^ (u2 >> 16)
        v3 = hash[3] ^ (u4 << 16) ^ (u3 >> 16)
        v4 = hash[4] ^ (u5 << 16) ^ (u4 >> 16)
        v5 = hash[5] ^ (u6 << 16) ^ (u5 >> 16)
        v6 = hash[6] ^ (u7 << 16) ^ (u6 >> 16)
        v7 = hash[7] ^ (u0 & 0xffff0000) ^ (u0 << 16) ^ (u7 >> 16) ^ (u1 & 0xffff0000) ^ (u1 << 16) ^ (u6 << 16) ^ (u7 &
            0xffff0000)

        hash[0] = (v0 & 0xffff0000) ^ (v0 << 16) ^ (v0 >> 16) ^ (v1 >> 16) ^ (v1 & 0xffff0000) ^ (v2 << 16) ^ (v3 >> 16) ^
            (v4 << 16) ^ (v5 >> 16) ^ v5 ^ (v6 >> 16) ^ (v7 << 16) ^ (v7 >> 16) ^ (v7 & 0xffff)
        hash[1] = (v0 << 16) ^ (v0 >> 16) ^ (v0 & 0xffff0000) ^ (v1 & 0xffff) ^ v2 ^ (v2 >> 16) ^ (v3 << 16) ^ (v4 >> 16) ^
            (v5 << 16) ^ (v6 << 16) ^ v6 ^ (v7 & 0xffff0000) ^ (v7 >> 16)
        hash[2] = (v0 & 0xffff) ^ (v0 << 16) ^ (v1 << 16) ^ (v1 >> 16) ^ (v1 & 0xffff0000) ^ (v2 << 16) ^ (v3 >> 16) ^ v3 ^
            (v4 << 16) ^ (v5 >> 16) ^ v6 ^ (v6 >> 16) ^ (v7 & 0xffff) ^ (v7 << 16) ^ (v7 >> 16)
        hash[3] = (v0 << 16) ^ (v0 >> 16) ^ (v0 & 0xffff0000) ^ (v1 & 0xffff0000) ^ (v1 >> 16) ^ (v2 << 16) ^ (v2 >> 16) ^
            v2 ^ (v3 << 16) ^ (v4 >> 16) ^ v4 ^ (v5 << 16) ^ (v6 << 16) ^ (v7 & 0xffff) ^ (v7 >> 16)
        hash[4] = (v0 >> 16) ^ (v1 << 16) ^ v1 ^ (v2 >> 16) ^ v2 ^ (v3 << 16) ^ (v3 >> 16) ^ v3 ^ (v4 << 16) ^ (v5 >> 16) ^
            v5 ^ (v6 << 16) ^ (v6 >> 16) ^ (v7 << 16)
        hash[5] = (v0 << 16) ^ (v0 & 0xffff0000) ^ (v1 << 16) ^ (v1 >> 16) ^ (v1 & 0xffff0000) ^ (v2 << 16) ^ v2 ^ (v3 >>
            16) ^ v3 ^ (v4 << 16) ^ (v4 >> 16) ^ v4 ^ (v5 << 16) ^ (v6 << 16) ^ (v6 >> 16) ^ v6 ^ (v7 << 16) ^ (v7 >> 16) ^
            (v7 & 0xffff0000)
        hash[6] = v0 ^ v2 ^ (v2 >> 16) ^ v3 ^ (v3 << 16) ^ v4 ^ (v4 >> 16) ^ (v5 << 16) ^ (v5 >> 16) ^ v5 ^ (v6 << 16) ^
            (v6 >> 16) ^ v6 ^ (v7 << 16) ^ v7
        hash[7] = v0 ^ (v0 >> 16) ^ (v1 << 16) ^ (v1 >> 16) ^ (v2 << 16) ^ (v3 >> 16) ^ v3 ^ (v4 << 16) ^ v4 ^ (v5 >> 16) ^
            v5 ^ (v6 << 16) ^ (v6 >> 16) ^ (v7 << 16) ^ v7
    }

    @OverflowWrapping
    protected override func transformBlock(inputData: Array<UInt8>, index: Int) {
        if (inputData.size == 0) {
            return
        }
        let m: Array<UInt32> = Array<UInt32>(8, repeat: 0)
        var c = UInt32(0)
        let data: Array<UInt32> = convertBytesToUInt32s(inputData, index: index, length: 32)
        for (i in 0..8) {
            let a = data[i]
            m[i] = a
            let b = state[i]
            c = a + c + b
            state[i] = c
            c = match (c < a || c < b) {
                case true => 1
                case false => 0
            }
        }
        compress(m)
    }

    protected override func getResult(): Array<UInt8> {
        return convertUInt32sToBytes(hash)
    }

    protected override func finish() {
        let bits = UInt64(processedBytes) * 8

        if (buffer.position > 0) {
            let pad = Array<UInt8>(32 - buffer.position, repeat: 0)
            transformBytes(pad, 0, 32 - buffer.position)
        }

        let m_length: Array<UInt32> = [UInt32(bits & 0xFFFFFFFF), UInt32((bits >> 32) & 0xFFFFFFFF), 0, 0, 0, 0, 0, 0]
        compress(m_length)
        compress(state)
    }

    public override func initialize() {
        state.fill(0)
        hash.fill(0)
        super.initialize()
    }
}

