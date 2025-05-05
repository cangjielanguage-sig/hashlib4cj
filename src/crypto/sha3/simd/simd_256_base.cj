package hashlib4cj.crypto.sha3.simd

import hashlib4cj.*
import hashlib4cj.toolkit.*

internal abstract class SIMD256Base <: SIMDBase {
    private static let IV_224: Array<UInt32> = [0x33586e9f, 0x12fff033, 0xb2d9f64d, 0x6f8fea53, 0xde943106, 0x2742e439,
        0x4fbab5ac, 0x62b9ff96, 0x22e7b0af, 0xc862b3a8, 0x33e00cdc, 0x236b86a6, 0xf64ae77c, 0xfa373b76, 0x7dc1ee5b,
        0x7fb29ce8]

    private static let IV_256: Array<UInt32> = [0x4d567983, 0x07190ba9, 0x8474577b, 0x39d726e9, 0xaaf3d925, 0x3ee20b03,
        0xafd5e751, 0xc96006d3, 0xc2c2ba14, 0x49b3bcb4, 0xf67caf46, 0x668626c9, 0xe2eaa8d2, 0x1ff47833, 0xd0c661a5,
        0x55693de1]

    private static let P4: Array<UInt32> = [2, 34, 18, 50, 6, 38, 22, 54, 0, 32, 16, 48, 4, 36, 20, 52, 14, 46, 30, 62,
        10, 42, 26, 58, 12, 44, 28, 60, 8, 40, 24, 56, 15, 47, 31, 63, 13, 45, 29, 61, 3, 35, 19, 51, 1, 33, 17, 49, 9,
        41, 25, 57, 11, 43, 27, 59, 5, 37, 21, 53, 7, 39, 23, 55, 8, 40, 24, 56, 4, 36, 20, 52, 14, 46, 30, 62, 2, 34,
        18, 50, 6, 38, 22, 54, 10, 42, 26, 58, 0, 32, 16, 48, 12, 44, 28, 60, 70, 102, 86, 118, 64, 96, 80, 112, 72, 104,
        88, 120, 78, 110, 94, 126, 76, 108, 92, 124, 74, 106, 90, 122, 66, 98, 82, 114, 68, 100, 84, 116]

    private static let Q4: Array<UInt32> = [66, 98, 82, 114, 70, 102, 86, 118, 64, 96, 80, 112, 68, 100, 84, 116, 78,
        110, 94, 126, 74, 106, 90, 122, 76, 108, 92, 124, 72, 104, 88, 120, 79, 111, 95, 127, 77, 109, 93, 125, 67, 99,
        83, 115, 65, 97, 81, 113, 73, 105, 89, 121, 75, 107, 91, 123, 69, 101, 85, 117, 71, 103, 87, 119, 9, 41, 25, 57,
        5, 37, 21, 53, 15, 47, 31, 63, 3, 35, 19, 51, 7, 39, 23, 55, 11, 43, 27, 59, 1, 33, 17, 49, 13, 45, 29, 61, 71,
        103, 87, 119, 65, 97, 81, 113, 73, 105, 89, 121, 79, 111, 95, 127, 77, 109, 93, 125, 75, 107, 91, 123, 67, 99,
        83, 115, 69, 101, 85, 117]

    private static let FFT64_8_8_Twiddle: Array<Int32> = [1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 4, 8, 16, 32, 64, 128, 1, 60, 2,
        120, 4, -17, 8, -34, 1, 120, 8, -68, 64, -30, -2, 17, 1, 46, 60, -67, 2, 92, 120, 123, 1, 92, -17, -22, 32, 117,
        -30, 67, 1, -67, 120, -73, 8, -22, -68, -70, 1, 123, -34, -70, 128, 67, 17, 35]

    private static let FFT128_2_64_Twiddle: Array<Int32> = [1, -118, 46, -31, 60, 116, -67, -61, 2, 21, 92, -62, 120,
        -25, 123, -122, 4, 42, -73, -124, -17, -50, -11, 13, 8, 84, 111, 9, -34, -100, -22, 26, 16, -89, -35, 18, -68,
        57, -44, 52, 32, 79, -70, 36, 121, 114, -88, 104, 64, -99, 117, 72, -15, -29, 81, -49, 128, 59, -23, -113, -30,
        -58, -95, -98]

    public init(size: HashSize) {
        super(size, 64)
    }

    @OverflowWrapping
    private func round4(y: Array<Int32>, i: Int, r: Int, s: Int, t: Int, u: Int) {
        let code: Int32 = match (i < 2) {
            case true => 185
            case false => 233
        }
        var w = Array<UInt32>(32, repeat: 0)
        let i32 = i * 32

        for (a in 0..32) {
            w[a] = (((UInt32(y[Int64(Q4[i32 + a])] * code)) << 16) | ((UInt32(y[Int64(P4[i32 + a])] * code)) & 0xffff))
        }

        var R = Array<UInt32>(4, repeat: 0)

        for (j in 0..4) {
            R[j] = (state[0 + j] << r) | (state[0 + j] >> (32 - r))
        }

        for (j in 0..4) {
            state[12 + j] = state[12 + j] + w[0 + j] + ((((state[4 + j] ^ state[8 + j]) & state[0 + j]) ^ state[8 + j]))
            state[12 + j] = ((state[12 + j] << s) | (state[12 + j] >> (32 - s))) + R[j ^ (((8 * i + 0) % 3) + 1)]
            state[0 + j] = R[j]
        }

        for (j in 0..4) {
            R[j] = (state[12 + j] << s) | (state[12 + j] >> (32 - s))
        }

        for (j in 0..4) {
            state[8 + j] = state[8 + j] + w[4 + j] + ((((state[0 + j] ^ state[4 + j]) & state[12 + j]) ^ state[4 + j]))
            state[8 + j] = ((state[8 + j] << t) | (state[8 + j] >> (32 - t))) + R[j ^ (((8 * i + 1) % 3) + 1)]
            state[12 + j] = R[j]
        }

        for (j in 0..4) {
            R[j] = (state[8 + j] << t) | (state[8 + j] >> (32 - t))
        }

        for (j in 0..4) {
            state[4 + j] = state[4 + j] + w[8 + j] + ((((state[12 + j] ^ state[0 + j]) & state[8 + j]) ^ state[0 + j]))
            state[4 + j] = ((state[4 + j] << u) | (state[4 + j] >> (32 - u))) + R[j ^ (((8 * i + 2) % 3) + 1)]
            state[8 + j] = R[j]
        }

        for (j in 0..4) {
            R[j] = (state[4 + j] << u) | (state[4 + j] >> (32 - u))
        }

        for (j in 0..4) {
            state[0 + j] = state[0 + j] + w[12 + j] + ((((state[8 + j] ^ state[12 + j]) & state[4 + j]) ^ state[12 + j]))
            state[0 + j] = ((state[0 + j] << r) | (state[0 + j] >> (32 - r))) + R[j ^ (((8 * i + 3) % 3) + 1)]
            state[4 + j] = R[j]
        }

        for (j in 0..4) {
            R[j] = (state[0 + j] << r) | (state[0 + j] >> (32 - r))
        }

        for (j in 0..4) {
            state[12 + j] = state[12 + j] + w[16 + j] + (((state[8 + j] & state[4 + j]) | ((state[8 + j] | state[4 + j]) &
                state[0 + j])))
            state[12 + j] = ((state[12 + j] << s) | (state[12 + j] >> (32 - s))) + R[j ^ (((8 * i + 4) % 3) + 1)]
            state[0 + j] = R[j]
        }

        for (j in 0..4) {
            R[j] = (state[12 + j] << s) | (state[12 + j] >> (32 - s))
        }

        for (j in 0..4) {
            state[8 + j] = state[8 + j] + w[20 + j] + (((state[4 + j] & state[0 + j]) | ((state[4 + j] | state[0 + j]) &
                state[12 + j])))
            state[8 + j] = ((state[8 + j] << t) | (state[8 + j] >> (32 - t))) + R[j ^ (((8 * i + 5) % 3) + 1)]
            state[12 + j] = R[j]
        }

        for (j in 0..4) {
            R[j] = (state[8 + j] << t) | (state[8 + j] >> (32 - t))
        }

        for (j in 0..4) {
            state[4 + j] = state[4 + j] + w[24 + j] + (((state[0 + j] & state[12 + j]) | ((state[0 + j] | state[12 + j]) &
                state[8 + j])))
            state[4 + j] = ((state[4 + j] << u) | (state[4 + j] >> (32 - u))) + R[j ^ (((8 * i + 6) % 3) + 1)]
            state[8 + j] = R[j]
        }

        for (j in 0..4) {
            R[j] = (state[4 + j] << u) | (state[4 + j] >> (32 - u))
        }

        for (j in 0..4) {
            state[0 + j] = state[0 + j] + w[28 + j] + (((state[12 + j] & state[8 + j]) | ((state[12 + j] | state[8 + j]) &
                state[4 + j])))
            state[0 + j] = ((state[0 + j] << r) | (state[0 + j] >> (32 - r))) + R[j ^ (((8 * i + 7) % 3) + 1)]
            state[4 + j] = R[j]
        }
    }

    private func fft64(y: Array<Int32>, index: Int) {
        for (i in 0..8) {
            fft8(y, index + i, 8)
        }

        for (i in 8..64) {
            if ((i & 7) != 0) {
                y[index + i] = (y[index + i] * FFT64_8_8_Twiddle[i] & 255) - (y[index + i] * FFT64_8_8_Twiddle[i] >> 8)
            }
        }

        for (i in 0..8) {
            fft8(y, index + 8 * i, 1)
        }
        println("fft64: " + state[0].toString())
    }

    @OverflowWrapping
    protected override func transformBlock(data: Array<UInt8>, index: Int, final: Bool) {
        var y = Array<Int32>(128, repeat: 0)

        for (i in 0..64) {
            y[i] = Int32(data[Int64(index) + Int64(i)])
        }

        let tmp = y[63]

        for (i in 0..63) {
            y[64 + i] = (y[i] * FFT128_2_64_Twiddle[i] & 255) - (y[i] * FFT128_2_64_Twiddle[i] >> 8)
        }

        if (final) {
            let tmp2 = y[61]
            y[61] = ((tmp2 + 1) & 255) - ((tmp2 + 1) >> 8)
            y[125] = ((tmp2 - 1) * FFT128_2_64_Twiddle[61] & 255) - ((tmp2 - 1) * FFT128_2_64_Twiddle[61] >> 8)
        }

        y[63] = ((tmp + 1) & 255) - ((tmp + 1) >> 8)
        y[127] = ((tmp - 1) * FFT128_2_64_Twiddle[63] & 255) - ((tmp - 1) * FFT128_2_64_Twiddle[63] >> 8)

        fft64(y, 0)
        fft64(y, 64)
        println("transformBlock 1: state[0]" + state[0].toString())
        var tempState = Array<UInt32>(16, repeat: 0)
        state.copyTo(tempState, 0, 0, tempState.size)
        println("transformBlock 1: tempstate[0]" + tempState[0].toString())
        let message = convertBytesToUInt32s(data, index: index, length: 64)

        for (i in 0..16) {
            state[i] ^= message[i]
        }

        round4(y, 0, 3, 23, 17, 27)

        round4(y, 1, 28, 19, 22, 7)
        round4(y, 2, 29, 9, 15, 5)
        round4(y, 3, 4, 13, 10, 25)

        // uint[] R = new uint[4];
        var R = Array<UInt32>(4, repeat: 0)

        for (j in 0..4) {
            R[j] = ((state[0 + j] << 4) | (state[0 + j] >> (32 - 4)))
        }
        for (j in 0..4) {
            state[12 + j] = state[12 + j] + tempState[0 + j] + ((((state[4 + j]) ^ (state[8 + j])) & (state[0 + j])) ^ (state[8 +
                    j]))
            state[12 + j] = ((state[12 + j] << 13) | (state[12 + j] >> (32 - 13))) + R[(j ^ (((32) % 3) + 1))]
            state[0 + j] = R[j]
        }

        for (j in 0..4) {
            R[j] = ((state[12 + j] << 13) | (state[12 + j] >> (32 - 13)))
        }

        for (j in 0..4) {
            state[8 + j] = state[8 + j] + tempState[4 + j] + ((((state[0 + j]) ^ (state[4 + j])) & (state[12 + j])) ^ (state[4 +
                    j]))
            state[8 + j] = ((state[8 + j] << 10) | (state[8 + j] >> (32 - 10))) + R[(j ^ (((33) % 3) + 1))]
            state[12 + j] = R[j]
        }

        for (j in 0..4) {
            R[j] = ((state[8 + j] << 10) | (state[8 + j] >> (32 - 10)))
        }

        for (j in 0..4) {
            state[4 + j] = state[4 + j] + tempState[8 + j] + ((((state[12 + j]) ^ (state[0 + j])) & (state[8 + j])) ^ (state[0 +
                    j]))
            state[4 + j] = ((state[4 + j] << 25) | (state[4 + j] >> (32 - 25))) + R[(j ^ (((34) % 3) + 1))]
            state[8 + j] = R[j]
        }

        for (j in 0..4) {
            R[j] = ((state[4 + j] << 25) | (state[4 + j] >> (32 - 25)))
        }

        for (j in 0..4) {
            state[0 + j] = state[0 + j] + tempState[12 + j] + ((((state[8 + j]) ^ (state[12 + j])) & (state[4 + j])) ^ (state[12 +
                    j]))
            state[0 + j] = ((state[0 + j] << 4) | (state[0 + j] >> (32 - 4))) + R[(j ^ (((35) % 3) + 1))]
            state[4 + j] = R[j]
        }
    }

    public override func initialize() {
        match (hashSize) {
            case 28 => IV_224.copyTo(state)
            case _ => IV_256.copyTo(state)
        }
        super.initialize()
    }
}
