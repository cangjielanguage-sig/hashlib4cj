package hashlib4cj.crypto.sha3.simd

import hashlib4cj.*
import hashlib4cj.toolkit.*

internal abstract class SIMD512Base <: SIMDBase {
    private static let IV_384: Array<UInt32> = [0x8a36eebc, 0x94a3bd90, 0xd1537b83, 0xb25b070b, 0xf463f1b5, 0xb6f81e20,
        0x0055c339, 0xb4d144d1, 0x7360ca61, 0x18361a03, 0x17dcb4b9, 0x3414c45a, 0xa699a9d2, 0xe39e9664, 0x468bfe77,
        0x51d062f8, 0xb9e3bfe8, 0x63bece2a, 0x8fe506b9, 0xf8cc4ac2, 0x7ae11542, 0xb1aadda1, 0x64b06794, 0x28d2f462,
        0xe64071ec, 0x1deb91a8, 0x8ac8db23, 0x3f782ab5, 0x039b5cb8, 0x71ddd962, 0xfade2cea, 0x1416df71]

    private static let IV_512: Array<UInt32> = [0x0ba16b95, 0x72f999ad, 0x9fecc2ae, 0xba3264fc, 0x5e894929, 0x8e9f30e5,
        0x2f1daa37, 0xf0f2c558, 0xac506643, 0xa90635a5, 0xe25b878b, 0xaab7878f, 0x88817f7a, 0x0a02892b, 0x559a7550,
        0x598f657e, 0x7eef60a1, 0x6b70e3e8, 0x9c1714d1, 0xb958e2a8, 0xab02675e, 0xed1c014f, 0xcd8d65bb, 0xfdb7a257,
        0x09254899, 0xd699c7bc, 0x9019b6dc, 0x2b9022e4, 0x8fa14956, 0x21bf9bd3, 0xb94d0943, 0x6ffddc22]

    private static let P8: Array<UInt32> = [2, 66, 34, 98, 18, 82, 50, 114, 6, 70, 38, 102, 22, 86, 54, 118, 0, 64, 32,
        96, 16, 80, 48, 112, 4, 68, 36, 100, 20, 84, 52, 116, 14, 78, 46, 110, 30, 94, 62, 126, 10, 74, 42, 106, 26, 90,
        58, 122, 12, 76, 44, 108, 28, 92, 60, 124, 8, 72, 40, 104, 24, 88, 56, 120, 15, 79, 47, 111, 31, 95, 63, 127, 13,
        77, 45, 109, 29, 93, 61, 125, 3, 67, 35, 99, 19, 83, 51, 115, 1, 65, 33, 97, 17, 81, 49, 113, 9, 73, 41, 105, 25,
        89, 57, 121, 11, 75, 43, 107, 27, 91, 59, 123, 5, 69, 37, 101, 21, 85, 53, 117, 7, 71, 39, 103, 23, 87, 55, 119,
        8, 72, 40, 104, 24, 88, 56, 120, 4, 68, 36, 100, 20, 84, 52, 116, 14, 78, 46, 110, 30, 94, 62, 126, 2, 66, 34,
        98, 18, 82, 50, 114, 6, 70, 38, 102, 22, 86, 54, 118, 10, 74, 42, 106, 26, 90, 58, 122, 0, 64, 32, 96, 16, 80,
        48, 112, 12, 76, 44, 108, 28, 92, 60, 124, 134, 198, 166, 230, 150, 214, 182, 246, 128, 192, 160, 224, 144, 208,
        176, 240, 136, 200, 168, 232, 152, 216, 184, 248, 142, 206, 174, 238, 158, 222, 190, 254, 140, 204, 172, 236,
        156, 220, 188, 252, 138, 202, 170, 234, 154, 218, 186, 250, 130, 194, 162, 226, 146, 210, 178, 242, 132, 196,
        164, 228, 148, 212, 180, 244]

    private static let Q8: Array<UInt32> = [130, 194, 162, 226, 146, 210, 178, 242, 134, 198, 166, 230, 150, 214, 182,
        246, 128, 192, 160, 224, 144, 208, 176, 240, 132, 196, 164, 228, 148, 212, 180, 244, 142, 206, 174, 238, 158,
        222, 190, 254, 138, 202, 170, 234, 154, 218, 186, 250, 140, 204, 172, 236, 156, 220, 188, 252, 136, 200, 168,
        232, 152, 216, 184, 248, 143, 207, 175, 239, 159, 223, 191, 255, 141, 205, 173, 237, 157, 221, 189, 253, 131,
        195, 163, 227, 147, 211, 179, 243, 129, 193, 161, 225, 145, 209, 177, 241, 137, 201, 169, 233, 153, 217, 185,
        249, 139, 203, 171, 235, 155, 219, 187, 251, 133, 197, 165, 229, 149, 213, 181, 245, 135, 199, 167, 231, 151,
        215, 183, 247, 9, 73, 41, 105, 25, 89, 57, 121, 5, 69, 37, 101, 21, 85, 53, 117, 15, 79, 47, 111, 31, 95, 63,
        127, 3, 67, 35, 99, 19, 83, 51, 115, 7, 71, 39, 103, 23, 87, 55, 119, 11, 75, 43, 107, 27, 91, 59, 123, 1, 65,
        33, 97, 17, 81, 49, 113, 13, 77, 45, 109, 29, 93, 61, 125, 135, 199, 167, 231, 151, 215, 183, 247, 129, 193, 161,
        225, 145, 209, 177, 241, 137, 201, 169, 233, 153, 217, 185, 249, 143, 207, 175, 239, 159, 223, 191, 255, 141,
        205, 173, 237, 157, 221, 189, 253, 139, 203, 171, 235, 155, 219, 187, 251, 131, 195, 163, 227, 147, 211, 179,
        243, 133, 197, 165, 229, 149, 213, 181, 245]

    private static let FFT128_8_16_Twiddle: Array<Int32> = [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 60, 2,
        120, 4, -17, 8, -34, 16, -68, 32, 121, 64, -15, 128, -30, 1, 46, 60, -67, 2, 92, 120, 123, 4, -73, -17, -11, 8,
        111, -34, -22, 1, -67, 120, -73, 8, -22, -68, -70, 64, 81, -30, -46, -2, -123, 17, -111, 1, -118, 46, -31, 60,
        116, -67, -61, 2, 21, 92, -62, 120, -25, 123, -122, 1, 116, 92, -122, -17, 84, -22, 18, 32, 114, 117, -49, -30,
        118, 67, 62, 1, -31, -67, 21, 120, -122, -73, -50, 8, 9, -22, -89, -68, 52, -70, 114, 1, -61, 123, -50, -34, 18,
        -70, -99, 128, -98, 67, 25, 17, -9, 35, -79]

    private static let FFT256_2_128_Twiddle: Array<Int32> = [1, 41, -118, 45, 46, 87, -31, 14, 60, -110, 116, -127, -67,
        80, -61, 69, 2, 82, 21, 90, 92, -83, -62, 28, 120, 37, -25, 3, 123, -97, -122, -119, 4, -93, 42, -77, -73, 91,
        -124, 56, -17, 74, -50, 6, -11, 63, 13, 19, 8, 71, 84, 103, 111, -75, 9, 112, -34, -109, -100, 12, -22, 126, 26,
        38, 16, -115, -89, -51, -35, 107, 18, -33, -68, 39, 57, 24, -44, -5, 52, 76, 32, 27, 79, -102, -70, -43, 36, -66,
        121, 78, 114, 48, -88, -10, 104, -105, 64, 54, -99, 53, 117, -86, 72, 125, -15, -101, -29, 96, 81, -20, -49, 47,
        128, 108, 59, 106, -23, 85, -113, -7, -30, 55, -58, -65, -95, -40, -98, 94]

    private static let p8_xor: Array<Int32> = [1, 6, 2, 3, 5, 7, 4]

    public init(size: HashSize) {
        super(size, 128)
    }

    @OverflowWrapping
    private func round8(y: Array<Int32>, i: Int, r: Int, s: Int, t: Int, u: Int) {
        let code: Int32 = match (i < 2) {
            case true => 185
            case false => 233
        }
        var w = Array<UInt32>(64, repeat: 0)
        let i64 = i * 64

        for (a in 0..64) {
            w[a] = (((UInt32(y[Int64(Q8[i64 + a])] * code)) << 16) | ((UInt32(y[Int64(P8[i64 + a])] * code)) & 0xffff))
        }

        var R = Array<UInt32>(8, repeat: 0)

        for (j in 0..8) {
            R[j] = (state[0 + j] << r) | (state[0 + j] >> (32 - r))
        }

        for (j in 0..8) {
            state[24 + j] = state[24 + j] + w[0 + j] + ((((state[8 + j] ^ state[16 + j]) & state[0 + j]) ^ state[16 + j]))
            state[24 + j] = ((state[24 + j] << s) | (state[24 + j] >> (32 - s))) + R[j ^ Int64(p8_xor[(8 * i + 0) % 7])]
            state[0 + j] = R[j]
        }

        for (j in 0..8) {
            R[j] = (state[24 + j] << s) | (state[24 + j] >> (32 - s))
        }

        for (j in 0..8) {
            state[16 + j] = state[16 + j] + w[8 + j] + ((((state[0 + j] ^ state[8 + j]) & state[24 + j]) ^ state[8 + j]))
            state[16 + j] = ((state[16 + j] << t) | (state[16 + j] >> (32 - t))) + R[j ^ Int64(p8_xor[(8 * i + 1) % 7])]
            state[24 + j] = R[j]
        }

        for (j in 0..8) {
            R[j] = (state[16 + j] << t) | (state[16 + j] >> (32 - t))
        }

        for (j in 0..8) {
            state[8 + j] = state[8 + j] + w[16 + j] + ((((state[24 + j] ^ state[0 + j]) & state[16 + j]) ^ state[0 + j]))
            state[8 + j] = ((state[8 + j] << u) | (state[8 + j] >> (32 - u))) + R[j ^ Int64(p8_xor[(8 * i + 2) % 7])]
            state[16 + j] = R[j]
        }

        for (j in 0..8) {
            R[j] = (state[8 + j] << u) | (state[8 + j] >> (32 - u))
        }

        for (j in 0..8) {
            state[0 + j] = state[0 + j] + w[24 + j] + ((((state[16 + j] ^ state[24 + j]) & state[8 + j]) ^ state[24 + j]))
            state[0 + j] = ((state[0 + j] << r) | (state[0 + j] >> (32 - r))) + R[j ^ Int64(p8_xor[(8 * i + 3) % 7])]
            state[8 + j] = R[j]
        }

        for (j in 0..8) {
            R[j] = (state[0 + j] << r) | (state[0 + j] >> (32 - r))
        }

        for (j in 0..8) {
            state[24 + j] = state[24 + j] + w[32 + j] + (((state[16 + j] & state[8 + j]) | ((state[16 + j] | state[8 + j]) &
                state[0 + j])))
            state[24 + j] = ((state[24 + j] << s) | (state[24 + j] >> (32 - s))) + R[j ^ Int64(p8_xor[(8 * i + 4) % 7])]
            state[0 + j] = R[j]
        }

        for (j in 0..8) {
            R[j] = (state[24 + j] << s) | (state[24 + j] >> (32 - s))
        }

        for (j in 0..8) {
            state[16 + j] = state[16 + j] + w[40 + j] + (((state[8 + j] & state[0 + j]) | ((state[8 + j] | state[0 + j]) &
                state[24 + j])))
            state[16 + j] = ((state[16 + j] << t) | (state[16 + j] >> (32 - t))) + R[j ^ Int64(p8_xor[(8 * i + 5) % 7])]
            state[24 + j] = R[j]
        }

        for (j in 0..8) {
            R[j] = (state[16 + j] << t) | (state[16 + j] >> (32 - t))
        }

        for (j in 0..8) {
            state[8 + j] = state[8 + j] + w[48 + j] + (((state[0 + j] & state[24 + j]) | ((state[0 + j] | state[24 + j]) &
                state[16 + j])))
            state[8 + j] = ((state[8 + j] << u) | (state[8 + j] >> (32 - u))) + R[j ^ Int64(p8_xor[(8 * i + 6) % 7])]
            state[16 + j] = R[j]
        }

        for (j in 0..8) {
            R[j] = (state[8 + j] << u) | (state[8 + j] >> (32 - u))
        }

        for (j in 0..8) {
            state[0 + j] = state[0 + j] + w[56 + j] + (((state[24 + j] & state[16 + j]) | ((state[24 + j] | state[16 + j]) &
                state[8 + j])))
            state[0 + j] = ((state[0 + j] << r) | (state[0 + j] >> (32 - r))) + R[j ^ Int64(p8_xor[(8 * i + 7) % 7])]
            state[8 + j] = R[j]
        }
    }

    private func fft16(y: Array<Int32>, index: Int, stripe: Int) {
        var u: Int32
        var v: Int32

        u = y[index + stripe * 0]
        v = y[index + stripe * 8]
        y[index + stripe * 0] = u + v
        y[index + stripe * 8] = (u - v) << 0
        u = y[index + stripe * 1]
        v = y[index + stripe * 9]
        y[index + stripe * 1] = u + v
        y[index + stripe * 9] = (u - v) << 1
        u = y[index + stripe * 2]
        v = y[index + stripe * 10]
        y[index + stripe * 2] = u + v
        y[index + stripe * 10] = (u - v) << 2
        u = y[index + stripe * 3]
        v = y[index + stripe * 11]
        y[index + stripe * 3] = u + v
        y[index + stripe * 11] = (u - v) << 3
        u = y[index + stripe * 4]
        v = y[index + stripe * 12]
        y[index + stripe * 4] = u + v
        y[index + stripe * 12] = (u - v) << 4
        u = y[index + stripe * 5]
        v = y[index + stripe * 13]
        y[index + stripe * 5] = u + v
        y[index + stripe * 13] = (u - v) << 5
        u = y[index + stripe * 6]
        v = y[index + stripe * 14]
        y[index + stripe * 6] = u + v
        y[index + stripe * 14] = (u - v) << 6
        u = y[index + stripe * 7]
        v = y[index + stripe * 15]
        y[index + stripe * 7] = u + v
        y[index + stripe * 15] = (u - v) << 7

        y[index + stripe * 11] = (y[index + stripe * 11] & 255) - (y[index + stripe * 11] >> 8)
        y[index + stripe * 12] = (y[index + stripe * 12] & 255) - (y[index + stripe * 12] >> 8)
        y[index + stripe * 13] = (y[index + stripe * 13] & 255) - (y[index + stripe * 13] >> 8)
        y[index + stripe * 14] = (y[index + stripe * 14] & 255) - (y[index + stripe * 14] >> 8)
        y[index + stripe * 15] = (y[index + stripe * 15] & 255) - (y[index + stripe * 15] >> 8)

        u = y[index + stripe * 0]
        v = y[index + stripe * 4]
        y[index + stripe * 0] = u + v
        y[index + stripe * 4] = (u - v) << 0
        u = y[index + stripe * 8]
        v = y[index + stripe * 12]
        y[index + stripe * 8] = u + v
        y[index + stripe * 12] = (u - v) << 0
        u = y[index + stripe * 1]
        v = y[index + stripe * 5]
        y[index + stripe * 1] = u + v
        y[index + stripe * 5] = (u - v) << 2
        u = y[index + stripe * 9]
        v = y[index + stripe * 13]
        y[index + stripe * 9] = u + v
        y[index + stripe * 13] = (u - v) << 2
        u = y[index + stripe * 2]
        v = y[index + stripe * 6]
        y[index + stripe * 2] = u + v
        y[index + stripe * 6] = (u - v) << 4
        u = y[index + stripe * 10]
        v = y[index + stripe * 14]
        y[index + stripe * 10] = u + v
        y[index + stripe * 14] = (u - v) << 4
        u = y[index + stripe * 3]
        v = y[index + stripe * 7]
        y[index + stripe * 3] = u + v
        y[index + stripe * 7] = (u - v) << 6
        u = y[index + stripe * 11]
        v = y[index + stripe * 15]
        y[index + stripe * 11] = u + v
        y[index + stripe * 15] = (u - v) << 6

        y[index + stripe * 5] = (y[index + stripe * 5] & 255) - (y[index + stripe * 5] >> 8)
        y[index + stripe * 7] = (y[index + stripe * 7] & 255) - (y[index + stripe * 7] >> 8)
        y[index + stripe * 13] = (y[index + stripe * 13] & 255) - (y[index + stripe * 13] >> 8)
        y[index + stripe * 15] = (y[index + stripe * 15] & 255) - (y[index + stripe * 15] >> 8)

        u = y[index + stripe * 0]
        v = y[index + stripe * 2]
        y[index + stripe * 0] = u + v
        y[index + stripe * 2] = (u - v) << 0
        u = y[index + stripe * 4]
        v = y[index + stripe * 6]
        y[index + stripe * 4] = u + v
        y[index + stripe * 6] = (u - v) << 0
        u = y[index + stripe * 8]
        v = y[index + stripe * 10]
        y[index + stripe * 8] = u + v
        y[index + stripe * 10] = (u - v) << 0
        u = y[index + stripe * 12]
        v = y[index + stripe * 14]
        y[index + stripe * 12] = u + v
        y[index + stripe * 14] = (u - v) << 0
        u = y[index + stripe * 1]
        v = y[index + stripe * 3]
        y[index + stripe * 1] = u + v
        y[index + stripe * 3] = (u - v) << 4
        u = y[index + stripe * 5]
        v = y[index + stripe * 7]
        y[index + stripe * 5] = u + v
        y[index + stripe * 7] = (u - v) << 4
        u = y[index + stripe * 9]
        v = y[index + stripe * 11]
        y[index + stripe * 9] = u + v
        y[index + stripe * 11] = (u - v) << 4
        u = y[index + stripe * 13]
        v = y[index + stripe * 15]
        y[index + stripe * 13] = u + v
        y[index + stripe * 15] = (u - v) << 4

        u = y[index + stripe * 0]
        v = y[index + stripe * 1]
        y[index + stripe * 0] = u + v
        y[index + stripe * 1] = (u - v) << 0
        u = y[index + stripe * 2]
        v = y[index + stripe * 3]
        y[index + stripe * 2] = u + v
        y[index + stripe * 3] = (u - v) << 0
        u = y[index + stripe * 4]
        v = y[index + stripe * 5]
        y[index + stripe * 4] = u + v
        y[index + stripe * 5] = (u - v) << 0
        u = y[index + stripe * 6]
        v = y[index + stripe * 7]
        y[index + stripe * 6] = u + v
        y[index + stripe * 7] = (u - v) << 0
        u = y[index + stripe * 8]
        v = y[index + stripe * 9]
        y[index + stripe * 8] = u + v
        y[index + stripe * 9] = (u - v) << 0
        u = y[index + stripe * 10]
        v = y[index + stripe * 11]
        y[index + stripe * 10] = u + v
        y[index + stripe * 11] = (u - v) << 0
        u = y[index + stripe * 12]
        v = y[index + stripe * 13]
        y[index + stripe * 12] = u + v
        y[index + stripe * 13] = (u - v) << 0
        u = y[index + stripe * 14]
        v = y[index + stripe * 15]
        y[index + stripe * 14] = u + v
        y[index + stripe * 15] = (u - v) << 0

        // 验证索引范围防止越界
        var maxIndex = Int64(index) + Int64(stripe) * 15
        if (maxIndex >= y.size) {
            throw Exception("Stripe calculation exceeds array bounds")
        }

        // 带溢出检查的版本
        for (i in 0..=15) {
            var offset = Int64(stripe) * Int64(i)
            var idx = Int64(index) + offset

            // 第一步运算
            var temp = y[idx]
            var masked = temp & 0xff
            var shifted = temp >> 8
            y[idx] = masked - shifted

            // 第二步条件调整
            y[idx] = match {
                case y[idx] <= 128 => y[idx]
                case _ => Int32((y[idx] - 257)) // 确保结果类型
            }
        }
    }

    private func fft128(y: Array<Int32>, index: Int) {
        for (i in 0..16) {
            fft8(y, index + i, 16)
        }

        for (i in 0..128) {
            y[index + i] = (y[index + i] * FFT128_8_16_Twiddle[i] & 255) - (y[index + i] * FFT128_8_16_Twiddle[i] >> 8)
        }

        for (i in 0..8) {
            fft16(y, index + 16 * i, 1)
        }
    }

    @OverflowWrapping
    protected override func transformBlock(data: Array<UInt8>, index: Int, final: Bool) {
        var y = Array<Int32>(256, repeat: 0)

        for (i in 0..128) {
            y[i] = Int32(data[Int64(index) + Int64(i)])
        }

        let tmp = y[127]

        for (i in 0..127) {
            y[128 + i] = (y[i] * FFT256_2_128_Twiddle[i] & 255) - (y[i] * FFT256_2_128_Twiddle[i] >> 8)
        }

        if (final) {
            let tmp2 = y[125]
            y[125] = ((tmp2 + 1) & 255) - ((tmp2 + 1) >> 8)
            y[253] = ((tmp2 - 1) * FFT256_2_128_Twiddle[125] & 255) - ((tmp2 - 1) * FFT256_2_128_Twiddle[125] >> 8)
        }

        y[127] = ((tmp + 1) & 255) - ((tmp + 1) >> 8)
        y[255] = ((tmp - 1) * FFT256_2_128_Twiddle[127] & 255) - ((tmp - 1) * FFT256_2_128_Twiddle[127] >> 8)

        fft128(y, 0)
        fft128(y, 128)

        // var tempState = Array<UInt32>( 32, repeat: 0)
        // state.copyTo(tempState)

        // let message = convertBytesToUInt32s(data, index, 128)

        var tempState = Array<UInt32>(32, repeat: 0)
        state.copyTo(tempState)

        let message = convertBytesToUInt32s(data, index:index, length: 128)

        for (i in 0..32) {
            state[i] ^= message[i]
        }

        round8(y, 0, 3, 23, 17, 27)
        round8(y, 1, 28, 19, 22, 7)
        round8(y, 2, 29, 9, 15, 5)
        round8(y, 3, 4, 13, 10, 25)

        var R = Array<UInt32>(8, repeat: 0)

        for (j in 0..8) {
            R[j] = (state[0 + j] << 4) | (state[0 + j] >> (32 - 4))
        }

        for (j in 0..8) {
            state[24 + j] = state[24 + j] + tempState[0 + j] + ((((state[8 + j] ^ state[16 + j]) & state[0 + j]) ^ state[16 +
                    j]))
            state[24 + j] = ((state[24 + j] << 13) | (state[24 + j] >> (32 - 13))) + R[j ^ Int64(Int64(p8_xor[32 % 7]))]
            state[0 + j] = R[j]
        }

        for (j in 0..8) {
            R[j] = (state[24 + j] << 13) | (state[24 + j] >> (32 - 13))
        }

        for (j in 0..8) {
            state[16 + j] = state[16 + j] + tempState[8 + j] + ((((state[0 + j] ^ state[8 + j]) & state[24 + j]) ^ state[8 +
                    j]))
            state[16 + j] = ((state[16 + j] << 10) | (state[16 + j] >> (32 - 10))) + R[j ^ Int64(Int64(p8_xor[33 % 7]))]
            state[24 + j] = R[j]
        }

        for (j in 0..8) {
            R[j] = (state[16 + j] << 10) | (state[16 + j] >> (32 - 10))
        }

        for (j in 0..8) {
            state[8 + j] = state[8 + j] + tempState[16 + j] + ((((state[24 + j] ^ state[0 + j]) & state[16 + j]) ^ state[0 +
                    j]))
            state[8 + j] = ((state[8 + j] << 25) | (state[8 + j] >> (32 - 25))) + R[j ^ Int64(Int64(p8_xor[34 % 7]))]
            state[16 + j] = R[j]
        }

        for (j in 0..8) {
            R[j] = (state[8 + j] << 25) | (state[8 + j] >> (32 - 25))
        }

        for (j in 0..8) {
            state[0 + j] = state[0 + j] + tempState[24 + j] + ((((state[16 + j] ^ state[24 + j]) & state[8 + j]) ^ state[24 +
                    j]))
            state[0 + j] = ((state[0 + j] << 4) | (state[0 + j] >> (32 - 4))) + R[j ^ Int64(p8_xor[35 % 7])]
            state[8 + j] = R[j]
        }

        for (j in 0..8) {
            R[j] = (state[16 + j] << 10) | (state[16 + j] >> (32 - 10))
        }

        for (j in 0..8) {
            state[8 + j] = state[8 + j] + state[16 + j] + ((((state[24 + j] ^ state[0 + j]) & state[16 + j]) ^ state[0 +
                    j]))
            state[8 + j] = ((state[8 + j] << 25) | (state[8 + j] >> (32 - 25))) + R[j ^ Int64(Int64(p8_xor[34 % 7]))]
            state[16 + j] = R[j]
        }

        for (j in 0..8) {
            R[j] = (state[8 + j] << 25) | (state[8 + j] >> (32 - 25))
        }

        for (j in 0..8) {
            state[0 + j] = state[0 + j] + state[24 + j] + ((((state[16 + j] ^ state[24 + j]) & state[8 + j]) ^ state[24 +
                    j]))
            state[0 + j] = ((state[0 + j] << 4) | (state[0 + j] >> (32 - 4))) + R[j ^ Int64(p8_xor[35 % 7])]
            state[8 + j] = R[j]
        }
    }

    public override func initialize() {
        match (hashSize) {
            case 48 => IV_384.copyTo(state)
            case _ => IV_512.copyTo(state)
        }
        super.initialize()
    }
}
