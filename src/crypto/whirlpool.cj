package hashlib4cj.crypto

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Whirlpool <: BlockHash & ICryptoNotBuildIn {
    private static let ROUNDS = 10
    private static let REDUCTION_POLYNOMIAL = 0x011Du32

    private static let SBOX: Array<UInt32> = [0x18, 0x23, 0xc6, 0xe8, 0x87, 0xb8, 0x01, 0x4f, 0x36, 0xa6, 0xd2, 0xf5,
        0x79, 0x6f, 0x91, 0x52, 0x60, 0xbc, 0x9b, 0x8e, 0xa3, 0x0c, 0x7b, 0x35, 0x1d, 0xe0, 0xd7, 0xc2, 0x2e, 0x4b, 0xfe,
        0x57, 0x15, 0x77, 0x37, 0xe5, 0x9f, 0xf0, 0x4a, 0xda, 0x58, 0xc9, 0x29, 0x0a, 0xb1, 0xa0, 0x6b, 0x85, 0xbd, 0x5d,
        0x10, 0xf4, 0xcb, 0x3e, 0x05, 0x67, 0xe4, 0x27, 0x41, 0x8b, 0xa7, 0x7d, 0x95, 0xd8, 0xfb, 0xee, 0x7c, 0x66, 0xdd,
        0x17, 0x47, 0x9e, 0xca, 0x2d, 0xbf, 0x07, 0xad, 0x5a, 0x83, 0x33, 0x63, 0x02, 0xaa, 0x71, 0xc8, 0x19, 0x49, 0xd9,
        0xf2, 0xe3, 0x5b, 0x88, 0x9a, 0x26, 0x32, 0xb0, 0xe9, 0x0f, 0xd5, 0x80, 0xbe, 0xcd, 0x34, 0x48, 0xff, 0x7a, 0x90,
        0x5f, 0x20, 0x68, 0x1a, 0xae, 0xb4, 0x54, 0x93, 0x22, 0x64, 0xf1, 0x73, 0x12, 0x40, 0x08, 0xc3, 0xec, 0xdb, 0xa1,
        0x8d, 0x3d, 0x97, 0x00, 0xcf, 0x2b, 0x76, 0x82, 0xd6, 0x1b, 0xb5, 0xaf, 0x6a, 0x50, 0x45, 0xf3, 0x30, 0xef, 0x3f,
        0x55, 0xa2, 0xea, 0x65, 0xba, 0x2f, 0xc0, 0xde, 0x1c, 0xfd, 0x4d, 0x92, 0x75, 0x06, 0x8a, 0xb2, 0xe6, 0x0e, 0x1f,
        0x62, 0xd4, 0xa8, 0x96, 0xf9, 0xc5, 0x25, 0x59, 0x84, 0x72, 0x39, 0x4c, 0x5e, 0x78, 0x38, 0x8c, 0xd1, 0xa5, 0xe2,
        0x61, 0xb3, 0x21, 0x9c, 0x1e, 0x43, 0xc7, 0xfc, 0x04, 0x51, 0x99, 0x6d, 0x0d, 0xfa, 0xdf, 0x7e, 0x24, 0x3b, 0xab,
        0xce, 0x11, 0x8f, 0x4e, 0xb7, 0xeb, 0x3c, 0x81, 0x94, 0xf7, 0xb9, 0x13, 0x2c, 0xd3, 0xe7, 0x6e, 0xc4, 0x03, 0x56,
        0x44, 0x7f, 0xa9, 0x2a, 0xbb, 0xc1, 0x53, 0xdc, 0x0b, 0x9d, 0x6c, 0x31, 0x74, 0xf6, 0x46, 0xac, 0x89, 0x14, 0xe1,
        0x16, 0x3a, 0x69, 0x09, 0x70, 0xb6, 0xd0, 0xed, 0xcc, 0x42, 0x98, 0xa4, 0x28, 0x5c, 0xf8, 0x86]

    private static let C0 = Array<UInt64>(256, repeat: 0u64)
    private static let C1 = Array<UInt64>(256, repeat: 0u64)
    private static let C2 = Array<UInt64>(256, repeat: 0u64)
    private static let C3 = Array<UInt64>(256, repeat: 0u64)
    private static let C4 = Array<UInt64>(256, repeat: 0u64)
    private static let C5 = Array<UInt64>(256, repeat: 0u64)
    private static let C6 = Array<UInt64>(256, repeat: 0u64)
    private static let C7 = Array<UInt64>(256, repeat: 0u64)

    private static let RC = Array<UInt64>(ROUNDS + 1, repeat: 0u64)

    static init() {
        for (i in 0..256) {
            let v1 = SBOX[i]
            let v2 = maskWithReductionPolynomial(v1 << 1)
            let v4 = maskWithReductionPolynomial(v2 << 1)
            let v5 = v4 ^ v1
            let v8 = maskWithReductionPolynomial(v4 << 1)
            let v9 = v8 ^ v1

            C0[i] = packIntoULong(v1, v1, v4, v1, v8, v5, v2, v9)
            C1[i] = packIntoULong(v9, v1, v1, v4, v1, v8, v5, v2)
            C2[i] = packIntoULong(v2, v9, v1, v1, v4, v1, v8, v5)
            C3[i] = packIntoULong(v5, v2, v9, v1, v1, v4, v1, v8)
            C4[i] = packIntoULong(v8, v5, v2, v9, v1, v1, v4, v1)
            C5[i] = packIntoULong(v1, v8, v5, v2, v9, v1, v1, v4)
            C6[i] = packIntoULong(v4, v1, v8, v5, v2, v9, v1, v1)
            C7[i] = packIntoULong(v1, v4, v1, v8, v5, v2, v9, v1)
        }

        RC[0] = 0u64

        for (r in 1..=ROUNDS) {
            let i = 8 * (r - 1)
            RC[r] = (C0[i] & 0xff00000000000000u64) ^ (C1[i + 1] & 0x00ff000000000000u64) ^ (C2[i + 2] &
                0x0000ff0000000000u64) ^ (C3[i + 3] & 0x000000ff00000000u64) ^ (C4[i + 4] & 0x00000000ff000000u64) ^ (C5[i +
                    5] & 0x0000000000ff0000u64) ^ (C6[i + 6] & 0x000000000000ff00u64) ^ (C7[i + 7] &
                0x00000000000000ffu64)
        }
    }

    private var hash = Array<UInt64>(8, repeat: 0u64)

    public init() {
        super(64, 64)
        initialize()
    }

    private static func maskWithReductionPolynomial(input: UInt32): UInt32 {
        if (input >= 0x100u32) {
            return input ^ REDUCTION_POLYNOMIAL
        }
        return input
    }

    private static func packIntoULong(b7: UInt32, b6: UInt32, b5: UInt32, b4: UInt32, b3: UInt32, b2: UInt32,
        b1: UInt32, b0: UInt32): UInt64 {
        return (UInt64(b7) << 56) | (UInt64(b6) << 48) | (UInt64(b5) << 40) | (UInt64(b4) << 32) | (UInt64(b3) << 24) | (UInt64(b2) <<
            16) | (UInt64(b1) << 8) | UInt64(b0)
    }

    public override func initialize() {
        hash.fill(0u64)
        super.initialize()
    }

    protected override func finish() {
        let bits = processedBytes * 8u64
        let padIndex = match (buffer.position > 31) {
            case true => 120 - buffer.position
            case false => 56 - buffer.position
        }
        var pad = Array<Byte>(padIndex + 8, repeat: 0)
        pad[0] = 0x80

        convertUInt64ToBytesSwapOrder(bits, pad, padIndex)
        transformBytes(pad, 0, padIndex + 8)
    }

    protected override func getResult(): Array<Byte> {
        return convertUInt64sToBytesSwapOrder(hash)
    }

    protected override func transformBlock(data: Array<Byte>, index: Int) {
        var k = Array<UInt64>(8, repeat: 0u64)
        var m = Array<UInt64>(8, repeat: 0u64)
        var temp = Array<UInt64>(8, repeat: 0u64)
        let workData = convertBytesToUInt64sSwapOrder(data, index, blockSize)

        for (i in 0..8) {
            k[i] = hash[i]
            temp[i] = workData[i] ^ k[i]
        }
        for (round in 1..=ROUNDS) {
            for (i in 0..8) {
                m[i] = 0u64
                m[i] ^= C0[Int64((k[(i + 0) % 8] >> 56) & 0xFFu64)]
                m[i] ^= C1[Int64((k[(i + 7) % 8] >> 48) & 0xFFu64)]
                m[i] ^= C2[Int64((k[(i + 6) % 8] >> 40) & 0xFFu64)]
                m[i] ^= C3[Int64((k[(i + 5) % 8] >> 32) & 0xFFu64)]
                m[i] ^= C4[Int64((k[(i + 4) % 8] >> 24) & 0xFFu64)]
                m[i] ^= C5[Int64((k[(i + 3) % 8] >> 16) & 0xFFu64)]
                m[i] ^= C6[Int64((k[(i + 2) % 8] >> 8) & 0xFFu64)]
                m[i] ^= C7[Int64(k[(i + 1) % 8] & 0xFFu64)]
            }
            m.copyTo(k, 0, 0, 8)
            k[0] ^= RC[round]

            for (i in 0..8) {
                m[i] = k[i]
                m[i] ^= C0[Int64((temp[(i + 0) % 8] >> 56) & 0xFFu64)]
                m[i] ^= C1[Int64((temp[(i + 7) % 8] >> 48) & 0xFFu64)]
                m[i] ^= C2[Int64((temp[(i + 6) % 8] >> 40) & 0xFFu64)]
                m[i] ^= C3[Int64((temp[(i + 5) % 8] >> 32) & 0xFFu64)]
                m[i] ^= C4[Int64((temp[(i + 4) % 8] >> 24) & 0xFFu64)]
                m[i] ^= C5[Int64((temp[(i + 3) % 8] >> 16) & 0xFFu64)]
                m[i] ^= C6[Int64((temp[(i + 2) % 8] >> 8) & 0xFFu64)]
                m[i] ^= C7[Int64(temp[(i + 1) % 8] & 0xFFu64)]
            }
            m.copyTo(temp, 0, 0, 8)
        }

        for (i in 0..8) {
            hash[i] ^= temp[i] ^ workData[i]
        }
    }
}
