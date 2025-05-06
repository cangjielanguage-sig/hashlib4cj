package hashlib4cj.crypto.sha3.echo

import hashlib4cj.*
import hashlib4cj.toolkit.*

internal abstract class Echo512Base <: EchoBase {
    public init(size: HashSize) {
        super(size, 128)
    }

    @OverflowWrapping
    protected override func transformBlock(data: Array<UInt8>, index: Int) {
        if (data.size == 0) {
            return
        }
        convertBytesToUInt64s(data, index, blockSize, state, 16)

        var WA: UInt32 = 0
        var WB: UInt32 = 0
        var WC: UInt32 = 0
        var WD: UInt32 = 0

        var cv: Array<UInt64> = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

        cv[0] = state[0] ^ state[16]
        cv[1] = state[1] ^ state[17]
        cv[2] = state[2] ^ state[18]
        cv[3] = state[3] ^ state[19]
        cv[4] = state[4] ^ state[20]
        cv[5] = state[5] ^ state[21]
        cv[6] = state[6] ^ state[22]
        cv[7] = state[7] ^ state[23]
        cv[8] = state[8] ^ state[24]
        cv[9] = state[9] ^ state[25]
        cv[10] = state[10] ^ state[26]
        cv[11] = state[11] ^ state[27]
        cv[12] = state[12] ^ state[28]
        cv[13] = state[13] ^ state[29]
        cv[14] = state[14] ^ state[30]
        cv[15] = state[15] ^ state[31]

        var WL0 = state[0];
        var WH0 = state[1];
        var WL1 = state[2];
        var WH1 = state[3];
        var WL2 = state[4];
        var WH2 = state[5];
        var WL3 = state[6];
        var WH3 = state[7];
        var WL4 = state[8];
        var WH4 = state[9];
        var WL5 = state[10];
        var WH5 = state[11];
        var WL6 = state[12];
        var WH6 = state[13];
        var WL7 = state[14];
        var WH7 = state[15];
        var WL8 = state[16];
        var WH8 = state[17];
        var WL9 = state[18];
        var WH9 = state[19];
        var WL10 = state[20];
        var WH10 = state[21];
        var WL11 = state[22];
        var WH11 = state[23];
        var WL12 = state[24];
        var WH12 = state[25];
        var WL13 = state[26];
        var WH13 = state[27];
        var WL14 = state[28];
        var WH14 = state[29];
        var WL15 = state[30];
        var WH15 = state[31];

        var r = 10;

        var cnt = 0u64;
        if (!lastBlock) {
            cnt = processedBytes * 8u64
        }

        do {
            WA = T0[toIndex(WL0)] ^ T1[toIndex(WL0 >> 40)] ^ T2[toIndex(WH0 >> 16)] ^ T3[toIndex(WH0 >> 56)] ^ UInt32(cnt)
            WB = T0[toIndex(WL0 >> 32)] ^ T1[toIndex(WH0 >> 8)] ^ T2[toIndex(WH0 >> 48)] ^ T3[toIndex(WL0 >> 24)] ^
                UInt32(cnt >> 32)
            WC = T0[toIndex(WH0)] ^ T1[toIndex(WH0 >> 40)] ^ T2[toIndex(WL0 >> 16)] ^ T3[toIndex(WL0 >> 56)]
            WD = T0[toIndex(WH0 >> 32)] ^ T1[toIndex(WL0 >> 8)] ^ T2[toIndex(WL0 >> 48)] ^ T3[toIndex(WH0 >> 24)]
            cnt++;
            WL0 = UInt64(T0[toIndex(WA)] ^ T1[toIndex(WB >> 8)] ^ T2[toIndex(WC >> 16)] ^ T3[toIndex(WD >> 24)])
            WL0 ^= UInt64(T0[toIndex(WB)] ^ T1[toIndex(WC >> 8)] ^ T2[toIndex(WD >> 16)] ^ T3[toIndex(WA >> 24)]) << 32
            WH0 = UInt64(T0[toIndex(WC)] ^ T1[toIndex(WD >> 8)] ^ T2[toIndex(WA >> 16)] ^ T3[toIndex(WB >> 24)])
            WH0 ^= UInt64(T0[toIndex(WD)] ^ T1[toIndex(WA >> 8)] ^ T2[toIndex(WB >> 16)] ^ T3[toIndex(WC >> 24)]) << 32

            WA = T0[toIndex(WL1)] ^ T1[toIndex(WL1 >> 40)] ^ T2[toIndex(WH1 >> 16)] ^ T3[toIndex(WH1 >> 56)] ^ UInt32(cnt)
            WB = T0[toIndex(WL1 >> 32)] ^ T1[toIndex(WH1 >> 8)] ^ T2[toIndex(WH1 >> 48)] ^ T3[toIndex(WL1 >> 24)] ^
                UInt32(cnt >> 32)
            WC = T0[toIndex(WH1)] ^ T1[toIndex(WH1 >> 40)] ^ T2[toIndex(WL1 >> 16)] ^ T3[toIndex(WL1 >> 56)]
            WD = T0[toIndex(WH1 >> 32)] ^ T1[toIndex(WL1 >> 8)] ^ T2[toIndex(WL1 >> 48)] ^ T3[toIndex(WH1 >> 24)]
            cnt++;
            WL1 = UInt64(T0[toIndex(WA)] ^ T1[toIndex(WB >> 8)] ^ T2[toIndex(WC >> 16)] ^ T3[toIndex(WD >> 24)])
            WL1 ^= UInt64(T0[toIndex(WB)] ^ T1[toIndex(WC >> 8)] ^ T2[toIndex(WD >> 16)] ^ T3[toIndex(WA >> 24)]) << 32
            WH1 = UInt64(T0[toIndex(WC)] ^ T1[toIndex(WD >> 8)] ^ T2[toIndex(WA >> 16)] ^ T3[toIndex(WB >> 24)])
            WH1 ^= UInt64(T0[toIndex(WD)] ^ T1[toIndex(WA >> 8)] ^ T2[toIndex(WB >> 16)] ^ T3[toIndex(WC >> 24)]) << 32

            WA = T0[toIndex(WL2)] ^ T1[toIndex(WL2 >> 40)] ^ T2[toIndex(WH2 >> 16)] ^ T3[toIndex(WH2 >> 56)] ^ UInt32(cnt)
            WB = T0[toIndex(WL2 >> 32)] ^ T1[toIndex(WH2 >> 8)] ^ T2[toIndex(WH2 >> 48)] ^ T3[toIndex(WL2 >> 24)] ^
                UInt32(cnt >> 32)
            WC = T0[toIndex(WH2)] ^ T1[toIndex(WH2 >> 40)] ^ T2[toIndex(WL2 >> 16)] ^ T3[toIndex(WL2 >> 56)]
            WD = T0[toIndex(WH2 >> 32)] ^ T1[toIndex(WL2 >> 8)] ^ T2[toIndex(WL2 >> 48)] ^ T3[toIndex(WH2 >> 24)]
            cnt++;
            WL2 = UInt64(T0[toIndex(WA)] ^ T1[toIndex(WB >> 8)] ^ T2[toIndex(WC >> 16)] ^ T3[toIndex(WD >> 24)])
            WL2 ^= UInt64(T0[toIndex(WB)] ^ T1[toIndex(WC >> 8)] ^ T2[toIndex(WD >> 16)] ^ T3[toIndex(WA >> 24)]) << 32
            WH2 = UInt64(T0[toIndex(WC)] ^ T1[toIndex(WD >> 8)] ^ T2[toIndex(WA >> 16)] ^ T3[toIndex(WB >> 24)])
            WH2 ^= UInt64(T0[toIndex(WD)] ^ T1[toIndex(WA >> 8)] ^ T2[toIndex(WB >> 16)] ^ T3[toIndex(WC >> 24)]) << 32

            WA = T0[toIndex(WL3)] ^ T1[toIndex(WL3 >> 40)] ^ T2[toIndex(WH3 >> 16)] ^ T3[toIndex(WH3 >> 56)] ^ UInt32(cnt)
            WB = T0[toIndex(WL3 >> 32)] ^ T1[toIndex(WH3 >> 8)] ^ T2[toIndex(WH3 >> 48)] ^ T3[toIndex(WL3 >> 24)] ^
                UInt32(cnt >> 32)
            WC = T0[toIndex(WH3)] ^ T1[toIndex(WH3 >> 40)] ^ T2[toIndex(WL3 >> 16)] ^ T3[toIndex(WL3 >> 56)]
            WD = T0[toIndex(WH3 >> 32)] ^ T1[toIndex(WL3 >> 8)] ^ T2[toIndex(WL3 >> 48)] ^ T3[toIndex(WH3 >> 24)]
            cnt++;
            WL3 = UInt64(T0[toIndex(WA)] ^ T1[toIndex(WB >> 8)] ^ T2[toIndex(WC >> 16)] ^ T3[toIndex(WD >> 24)])
            WL3 ^= UInt64(T0[toIndex(WB)] ^ T1[toIndex(WC >> 8)] ^ T2[toIndex(WD >> 16)] ^ T3[toIndex(WA >> 24)]) << 32
            WH3 = UInt64(T0[toIndex(WC)] ^ T1[toIndex(WD >> 8)] ^ T2[toIndex(WA >> 16)] ^ T3[toIndex(WB >> 24)])
            WH3 ^= UInt64(T0[toIndex(WD)] ^ T1[toIndex(WA >> 8)] ^ T2[toIndex(WB >> 16)] ^ T3[toIndex(WC >> 24)]) << 32

            WA = T0[toIndex(WL4)] ^ T1[toIndex(WL4 >> 40)] ^ T2[toIndex(WH4 >> 16)] ^ T3[toIndex(WH4 >> 56)] ^ UInt32(cnt)
            WB = T0[toIndex(WL4 >> 32)] ^ T1[toIndex(WH4 >> 8)] ^ T2[toIndex(WH4 >> 48)] ^ T3[toIndex(WL4 >> 24)] ^
                UInt32(cnt >> 32)
            WC = T0[toIndex(WH4)] ^ T1[toIndex(WH4 >> 40)] ^ T2[toIndex(WL4 >> 16)] ^ T3[toIndex(WL4 >> 56)]
            WD = T0[toIndex(WH4 >> 32)] ^ T1[toIndex(WL4 >> 8)] ^ T2[toIndex(WL4 >> 48)] ^ T3[toIndex(WH4 >> 24)]
            cnt++;
            WL4 = UInt64(T0[toIndex(WA)] ^ T1[toIndex(WB >> 8)] ^ T2[toIndex(WC >> 16)] ^ T3[toIndex(WD >> 24)])
            WL4 ^= UInt64(T0[toIndex(WB)] ^ T1[toIndex(WC >> 8)] ^ T2[toIndex(WD >> 16)] ^ T3[toIndex(WA >> 24)]) << 32
            WH4 = UInt64(T0[toIndex(WC)] ^ T1[toIndex(WD >> 8)] ^ T2[toIndex(WA >> 16)] ^ T3[toIndex(WB >> 24)])
            WH4 ^= UInt64(T0[toIndex(WD)] ^ T1[toIndex(WA >> 8)] ^ T2[toIndex(WB >> 16)] ^ T3[toIndex(WC >> 24)]) << 32

            WA = T0[toIndex(WL5)] ^ T1[toIndex(WL5 >> 40)] ^ T2[toIndex(WH5 >> 16)] ^ T3[toIndex(WH5 >> 56)] ^ UInt32(cnt)
            WB = T0[toIndex(WL5 >> 32)] ^ T1[toIndex(WH5 >> 8)] ^ T2[toIndex(WH5 >> 48)] ^ T3[toIndex(WL5 >> 24)] ^
                UInt32(cnt >> 32)
            WC = T0[toIndex(WH5)] ^ T1[toIndex(WH5 >> 40)] ^ T2[toIndex(WL5 >> 16)] ^ T3[toIndex(WL5 >> 56)]
            WD = T0[toIndex(WH5 >> 32)] ^ T1[toIndex(WL5 >> 8)] ^ T2[toIndex(WL5 >> 48)] ^ T3[toIndex(WH5 >> 24)]
            cnt++;
            WL5 = UInt64(T0[toIndex(WA)] ^ T1[toIndex(WB >> 8)] ^ T2[toIndex(WC >> 16)] ^ T3[toIndex(WD >> 24)])
            WL5 ^= UInt64(T0[toIndex(WB)] ^ T1[toIndex(WC >> 8)] ^ T2[toIndex(WD >> 16)] ^ T3[toIndex(WA >> 24)]) << 32
            WH5 = UInt64(T0[toIndex(WC)] ^ T1[toIndex(WD >> 8)] ^ T2[toIndex(WA >> 16)] ^ T3[toIndex(WB >> 24)])
            WH5 ^= UInt64(T0[toIndex(WD)] ^ T1[toIndex(WA >> 8)] ^ T2[toIndex(WB >> 16)] ^ T3[toIndex(WC >> 24)]) << 32

            WA = T0[toIndex(WL6)] ^ T1[toIndex(WL6 >> 40)] ^ T2[toIndex(WH6 >> 16)] ^ T3[toIndex(WH6 >> 56)] ^ UInt32(cnt)
            WB = T0[toIndex(WL6 >> 32)] ^ T1[toIndex(WH6 >> 8)] ^ T2[toIndex(WH6 >> 48)] ^ T3[toIndex(WL6 >> 24)] ^
                UInt32(cnt >> 32)
            WC = T0[toIndex(WH6)] ^ T1[toIndex(WH6 >> 40)] ^ T2[toIndex(WL6 >> 16)] ^ T3[toIndex(WL6 >> 56)]
            WD = T0[toIndex(WH6 >> 32)] ^ T1[toIndex(WL6 >> 8)] ^ T2[toIndex(WL6 >> 48)] ^ T3[toIndex(WH6 >> 24)]
            cnt++;
            WL6 = UInt64(T0[toIndex(WA)] ^ T1[toIndex(WB >> 8)] ^ T2[toIndex(WC >> 16)] ^ T3[toIndex(WD >> 24)])
            WL6 ^= UInt64(T0[toIndex(WB)] ^ T1[toIndex(WC >> 8)] ^ T2[toIndex(WD >> 16)] ^ T3[toIndex(WA >> 24)]) << 32
            WH6 = UInt64(T0[toIndex(WC)] ^ T1[toIndex(WD >> 8)] ^ T2[toIndex(WA >> 16)] ^ T3[toIndex(WB >> 24)])
            WH6 ^= UInt64(T0[toIndex(WD)] ^ T1[toIndex(WA >> 8)] ^ T2[toIndex(WB >> 16)] ^ T3[toIndex(WC >> 24)]) << 32

            WA = T0[toIndex(WL7)] ^ T1[toIndex(WL7 >> 40)] ^ T2[toIndex(WH7 >> 16)] ^ T3[toIndex(WH7 >> 56)] ^ UInt32(cnt)
            WB = T0[toIndex(WL7 >> 32)] ^ T1[toIndex(WH7 >> 8)] ^ T2[toIndex(WH7 >> 48)] ^ T3[toIndex(WL7 >> 24)] ^
                UInt32(cnt >> 32)
            WC = T0[toIndex(WH7)] ^ T1[toIndex(WH7 >> 40)] ^ T2[toIndex(WL7 >> 16)] ^ T3[toIndex(WL7 >> 56)]
            WD = T0[toIndex(WH7 >> 32)] ^ T1[toIndex(WL7 >> 8)] ^ T2[toIndex(WL7 >> 48)] ^ T3[toIndex(WH7 >> 24)]
            cnt++;
            WL7 = UInt64(T0[toIndex(WA)] ^ T1[toIndex(WB >> 8)] ^ T2[toIndex(WC >> 16)] ^ T3[toIndex(WD >> 24)])
            WL7 ^= UInt64(T0[toIndex(WB)] ^ T1[toIndex(WC >> 8)] ^ T2[toIndex(WD >> 16)] ^ T3[toIndex(WA >> 24)]) << 32
            WH7 = UInt64(T0[toIndex(WC)] ^ T1[toIndex(WD >> 8)] ^ T2[toIndex(WA >> 16)] ^ T3[toIndex(WB >> 24)])
            WH7 ^= UInt64(T0[toIndex(WD)] ^ T1[toIndex(WA >> 8)] ^ T2[toIndex(WB >> 16)] ^ T3[toIndex(WC >> 24)]) << 32

            WA = T0[toIndex(WL8)] ^ T1[toIndex(WL8 >> 40)] ^ T2[toIndex(WH8 >> 16)] ^ T3[toIndex(WH8 >> 56)] ^ UInt32(cnt)
            WB = T0[toIndex(WL8 >> 32)] ^ T1[toIndex(WH8 >> 8)] ^ T2[toIndex(WH8 >> 48)] ^ T3[toIndex(WL8 >> 24)] ^
                UInt32(cnt >> 32)
            WC = T0[toIndex(WH8)] ^ T1[toIndex(WH8 >> 40)] ^ T2[toIndex(WL8 >> 16)] ^ T3[toIndex(WL8 >> 56)]
            WD = T0[toIndex(WH8 >> 32)] ^ T1[toIndex(WL8 >> 8)] ^ T2[toIndex(WL8 >> 48)] ^ T3[toIndex(WH8 >> 24)]
            cnt++;
            WL8 = UInt64(T0[toIndex(WA)] ^ T1[toIndex(WB >> 8)] ^ T2[toIndex(WC >> 16)] ^ T3[toIndex(WD >> 24)])
            WL8 ^= UInt64(T0[toIndex(WB)] ^ T1[toIndex(WC >> 8)] ^ T2[toIndex(WD >> 16)] ^ T3[toIndex(WA >> 24)]) << 32
            WH8 = UInt64(T0[toIndex(WC)] ^ T1[toIndex(WD >> 8)] ^ T2[toIndex(WA >> 16)] ^ T3[toIndex(WB >> 24)])
            WH8 ^= UInt64(T0[toIndex(WD)] ^ T1[toIndex(WA >> 8)] ^ T2[toIndex(WB >> 16)] ^ T3[toIndex(WC >> 24)]) << 32

            WA = T0[toIndex(WL9)] ^ T1[toIndex(WL9 >> 40)] ^ T2[toIndex(WH9 >> 16)] ^ T3[toIndex(WH9 >> 56)] ^ UInt32(cnt)
            WB = T0[toIndex(WL9 >> 32)] ^ T1[toIndex(WH9 >> 8)] ^ T2[toIndex(WH9 >> 48)] ^ T3[toIndex(WL9 >> 24)] ^
                UInt32(cnt >> 32)
            WC = T0[toIndex(WH9)] ^ T1[toIndex(WH9 >> 40)] ^ T2[toIndex(WL9 >> 16)] ^ T3[toIndex(WL9 >> 56)]
            WD = T0[toIndex(WH9 >> 32)] ^ T1[toIndex(WL9 >> 8)] ^ T2[toIndex(WL9 >> 48)] ^ T3[toIndex(WH9 >> 24)]
            cnt++;
            WL9 = UInt64(T0[toIndex(WA)] ^ T1[toIndex(WB >> 8)] ^ T2[toIndex(WC >> 16)] ^ T3[toIndex(WD >> 24)])
            WL9 ^= UInt64(T0[toIndex(WB)] ^ T1[toIndex(WC >> 8)] ^ T2[toIndex(WD >> 16)] ^ T3[toIndex(WA >> 24)]) << 32
            WH9 = UInt64(T0[toIndex(WC)] ^ T1[toIndex(WD >> 8)] ^ T2[toIndex(WA >> 16)] ^ T3[toIndex(WB >> 24)])
            WH9 ^= UInt64(T0[toIndex(WD)] ^ T1[toIndex(WA >> 8)] ^ T2[toIndex(WB >> 16)] ^ T3[toIndex(WC >> 24)]) << 32

            WA = T0[toIndex(WL10)] ^ T1[toIndex(WL10 >> 40)] ^ T2[toIndex(WH10 >> 16)] ^ T3[toIndex(WH10 >> 56)] ^
                UInt32(cnt)
            WB = T0[toIndex(WL10 >> 32)] ^ T1[toIndex(WH10 >> 8)] ^ T2[toIndex(WH10 >> 48)] ^ T3[toIndex(WL10 >> 24)] ^
                UInt32(cnt >> 32)
            WC = T0[toIndex(WH10)] ^ T1[toIndex(WH10 >> 40)] ^ T2[toIndex(WL10 >> 16)] ^ T3[toIndex(WL10 >> 56)]
            WD = T0[toIndex(WH10 >> 32)] ^ T1[toIndex(WL10 >> 8)] ^ T2[toIndex(WL10 >> 48)] ^ T3[toIndex(WH10 >> 24)]
            cnt++;
            WL10 = UInt64(T0[toIndex(WA)] ^ T1[toIndex(WB >> 8)] ^ T2[toIndex(WC >> 16)] ^ T3[toIndex(WD >> 24)])
            WL10 ^= UInt64(T0[toIndex(WB)] ^ T1[toIndex(WC >> 8)] ^ T2[toIndex(WD >> 16)] ^ T3[toIndex(WA >> 24)]) << 32
            WH10 = UInt64(T0[toIndex(WC)] ^ T1[toIndex(WD >> 8)] ^ T2[toIndex(WA >> 16)] ^ T3[toIndex(WB >> 24)])
            WH10 ^= UInt64(T0[toIndex(WD)] ^ T1[toIndex(WA >> 8)] ^ T2[toIndex(WB >> 16)] ^ T3[toIndex(WC >> 24)]) << 32

            WA = T0[toIndex(WL11)] ^ T1[toIndex(WL11 >> 40)] ^ T2[toIndex(WH11 >> 16)] ^ T3[toIndex(WH11 >> 56)] ^
                UInt32(cnt)
            WB = T0[toIndex(WL11 >> 32)] ^ T1[toIndex(WH11 >> 8)] ^ T2[toIndex(WH11 >> 48)] ^ T3[toIndex(WL11 >> 24)] ^
                UInt32(cnt >> 32)
            WC = T0[toIndex(WH11)] ^ T1[toIndex(WH11 >> 40)] ^ T2[toIndex(WL11 >> 16)] ^ T3[toIndex(WL11 >> 56)]
            WD = T0[toIndex(WH11 >> 32)] ^ T1[toIndex(WL11 >> 8)] ^ T2[toIndex(WL11 >> 48)] ^ T3[toIndex(WH11 >> 24)]
            cnt++;
            WL11 = UInt64(T0[toIndex(WA)] ^ T1[toIndex(WB >> 8)] ^ T2[toIndex(WC >> 16)] ^ T3[toIndex(WD >> 24)])
            WL11 ^= UInt64(T0[toIndex(WB)] ^ T1[toIndex(WC >> 8)] ^ T2[toIndex(WD >> 16)] ^ T3[toIndex(WA >> 24)]) << 32
            WH11 = UInt64(T0[toIndex(WC)] ^ T1[toIndex(WD >> 8)] ^ T2[toIndex(WA >> 16)] ^ T3[toIndex(WB >> 24)])
            WH11 ^= UInt64(T0[toIndex(WD)] ^ T1[toIndex(WA >> 8)] ^ T2[toIndex(WB >> 16)] ^ T3[toIndex(WC >> 24)]) << 32

            WA = T0[toIndex(WL12)] ^ T1[toIndex(WL12 >> 40)] ^ T2[toIndex(WH12 >> 16)] ^ T3[toIndex(WH12 >> 56)] ^
                UInt32(cnt)
            WB = T0[toIndex(WL12 >> 32)] ^ T1[toIndex(WH12 >> 8)] ^ T2[toIndex(WH12 >> 48)] ^ T3[toIndex(WL12 >> 24)] ^
                UInt32(cnt >> 32)
            WC = T0[toIndex(WH12)] ^ T1[toIndex(WH12 >> 40)] ^ T2[toIndex(WL12 >> 16)] ^ T3[toIndex(WL12 >> 56)]
            WD = T0[toIndex(WH12 >> 32)] ^ T1[toIndex(WL12 >> 8)] ^ T2[toIndex(WL12 >> 48)] ^ T3[toIndex(WH12 >> 24)]
            cnt++;
            WL12 = UInt64(T0[toIndex(WA)] ^ T1[toIndex(WB >> 8)] ^ T2[toIndex(WC >> 16)] ^ T3[toIndex(WD >> 24)])
            WL12 ^= UInt64(T0[toIndex(WB)] ^ T1[toIndex(WC >> 8)] ^ T2[toIndex(WD >> 16)] ^ T3[toIndex(WA >> 24)]) << 32
            WH12 = UInt64(T0[toIndex(WC)] ^ T1[toIndex(WD >> 8)] ^ T2[toIndex(WA >> 16)] ^ T3[toIndex(WB >> 24)])
            WH12 ^= UInt64(T0[toIndex(WD)] ^ T1[toIndex(WA >> 8)] ^ T2[toIndex(WB >> 16)] ^ T3[toIndex(WC >> 24)]) << 32

            WA = T0[toIndex(WL13)] ^ T1[toIndex(WL13 >> 40)] ^ T2[toIndex(WH13 >> 16)] ^ T3[toIndex(WH13 >> 56)] ^
                UInt32(cnt)
            WB = T0[toIndex(WL13 >> 32)] ^ T1[toIndex(WH13 >> 8)] ^ T2[toIndex(WH13 >> 48)] ^ T3[toIndex(WL13 >> 24)] ^
                UInt32(cnt >> 32)
            WC = T0[toIndex(WH13)] ^ T1[toIndex(WH13 >> 40)] ^ T2[toIndex(WL13 >> 16)] ^ T3[toIndex(WL13 >> 56)]
            WD = T0[toIndex(WH13 >> 32)] ^ T1[toIndex(WL13 >> 8)] ^ T2[toIndex(WL13 >> 48)] ^ T3[toIndex(WH13 >> 24)]
            cnt++;
            WL13 = UInt64(T0[toIndex(WA)] ^ T1[toIndex(WB >> 8)] ^ T2[toIndex(WC >> 16)] ^ T3[toIndex(WD >> 24)])
            WL13 ^= UInt64(T0[toIndex(WB)] ^ T1[toIndex(WC >> 8)] ^ T2[toIndex(WD >> 16)] ^ T3[toIndex(WA >> 24)]) << 32
            WH13 = UInt64(T0[toIndex(WC)] ^ T1[toIndex(WD >> 8)] ^ T2[toIndex(WA >> 16)] ^ T3[toIndex(WB >> 24)])
            WH13 ^= UInt64(T0[toIndex(WD)] ^ T1[toIndex(WA >> 8)] ^ T2[toIndex(WB >> 16)] ^ T3[toIndex(WC >> 24)]) << 32

            WA = T0[toIndex(WL14)] ^ T1[toIndex(WL14 >> 40)] ^ T2[toIndex(WH14 >> 16)] ^ T3[toIndex(WH14 >> 56)] ^
                UInt32(cnt)
            WB = T0[toIndex(WL14 >> 32)] ^ T1[toIndex(WH14 >> 8)] ^ T2[toIndex(WH14 >> 48)] ^ T3[toIndex(WL14 >> 24)] ^
                UInt32(cnt >> 32)
            WC = T0[toIndex(WH14)] ^ T1[toIndex(WH14 >> 40)] ^ T2[toIndex(WL14 >> 16)] ^ T3[toIndex(WL14 >> 56)]
            WD = T0[toIndex(WH14 >> 32)] ^ T1[toIndex(WL14 >> 8)] ^ T2[toIndex(WL14 >> 48)] ^ T3[toIndex(WH14 >> 24)]
            cnt++;
            WL14 = UInt64(T0[toIndex(WA)] ^ T1[toIndex(WB >> 8)] ^ T2[toIndex(WC >> 16)] ^ T3[toIndex(WD >> 24)])
            WL14 ^= UInt64(T0[toIndex(WB)] ^ T1[toIndex(WC >> 8)] ^ T2[toIndex(WD >> 16)] ^ T3[toIndex(WA >> 24)]) << 32
            WH14 = UInt64(T0[toIndex(WC)] ^ T1[toIndex(WD >> 8)] ^ T2[toIndex(WA >> 16)] ^ T3[toIndex(WB >> 24)])
            WH14 ^= UInt64(T0[toIndex(WD)] ^ T1[toIndex(WA >> 8)] ^ T2[toIndex(WB >> 16)] ^ T3[toIndex(WC >> 24)]) << 32

            WA = T0[toIndex(WL15)] ^ T1[toIndex(WL15 >> 40)] ^ T2[toIndex(WH15 >> 16)] ^ T3[toIndex(WH15 >> 56)] ^
                UInt32(cnt)
            WB = T0[toIndex(WL15 >> 32)] ^ T1[toIndex(WH15 >> 8)] ^ T2[toIndex(WH15 >> 48)] ^ T3[toIndex(WL15 >> 24)] ^
                UInt32(cnt >> 32)
            WC = T0[toIndex(WH15)] ^ T1[toIndex(WH15 >> 40)] ^ T2[toIndex(WL15 >> 16)] ^ T3[toIndex(WL15 >> 56)]
            WD = T0[toIndex(WH15 >> 32)] ^ T1[toIndex(WL15 >> 8)] ^ T2[toIndex(WL15 >> 48)] ^ T3[toIndex(WH15 >> 24)]
            cnt++;
            WL15 = UInt64(T0[toIndex(WA)] ^ T1[toIndex(WB >> 8)] ^ T2[toIndex(WC >> 16)] ^ T3[toIndex(WD >> 24)])
            WL15 ^= UInt64(T0[toIndex(WB)] ^ T1[toIndex(WC >> 8)] ^ T2[toIndex(WD >> 16)] ^ T3[toIndex(WA >> 24)]) << 32
            WH15 = UInt64(T0[toIndex(WC)] ^ T1[toIndex(WD >> 8)] ^ T2[toIndex(WA >> 16)] ^ T3[toIndex(WB >> 24)])
            WH15 ^= UInt64(T0[toIndex(WD)] ^ T1[toIndex(WA >> 8)] ^ T2[toIndex(WB >> 16)] ^ T3[toIndex(WC >> 24)]) << 32

            var WT0 = WL2;
            WL2 = WL10
            WL10 = WT0
            var WT1 = WH2;
            WH2 = WH10
            WH10 = WT1

            WT0 = WL1
            WL1 = WL5
            WL5 = WT0
            WT1 = WH1
            WH1 = WH5
            WH5 = WT1

            WT0 = WL3
            WL3 = WL15
            WL15 = WT0
            WT1 = WH3
            WH3 = WH15
            WH15 = WT1

            WT0 = ((WL0 >> 7) & 0x0101010101010101) * 27
            WT0 ^= ((WL0 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT1 = ((WL1 >> 7) & 0x0101010101010101) * 27
            WT1 ^= ((WL1 << 1) & 0xFEFEFEFEFEFEFEFE)
            var WT2 = ((WL2 >> 7) & 0x0101010101010101) * 27;
            WT2 ^= ((WL2 << 1) & 0xFEFEFEFEFEFEFEFE)
            var WT3 = ((WL3 >> 7) & 0x0101010101010101) * 27;
            WT3 ^= ((WL3 << 1) & 0xFEFEFEFEFEFEFEFE)
            var WT4 = WL0 ^ WL1 ^ WL2 ^ WL3;
            WL0 ^= WT0 ^ WT1 ^ WT4
            WL1 ^= WT1 ^ WT2 ^ WT4
            WL2 ^= WT2 ^ WT3 ^ WT4
            WL3 ^= WT0 ^ WT4 ^ WT3

            WT0 = ((WH0 >> 7) & 0x0101010101010101) * 27
            WT0 ^= ((WH0 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT1 = ((WH1 >> 7) & 0x0101010101010101) * 27
            WT1 ^= ((WH1 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT2 = ((WH2 >> 7) & 0x0101010101010101) * 27
            WT2 ^= ((WH2 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT3 = ((WH3 >> 7) & 0x0101010101010101) * 27
            WT3 ^= ((WH3 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT4 = WH0 ^ WH1 ^ WH2 ^ WH3
            WH0 ^= WT0 ^ WT1 ^ WT4
            WH1 ^= WT1 ^ WT2 ^ WT4
            WH2 ^= WT2 ^ WT3 ^ WT4
            WH3 ^= WT0 ^ WT4 ^ WT3

            WT0 = WL13
            WL13 = WL9
            WL9 = WT0
            WT1 = WH13
            WH13 = WH9
            WH9 = WT1

            WT0 = WL11
            WL11 = WL7
            WL7 = WT0
            WT1 = WH11
            WH11 = WH7
            WH7 = WT1

            WT0 = ((WL8 >> 7) & 0x0101010101010101) * 27
            WT0 ^= ((WL8 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT1 = ((WL9 >> 7) & 0x0101010101010101) * 27
            WT1 ^= ((WL9 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT2 = ((WL10 >> 7) & 0x0101010101010101) * 27
            WT2 ^= ((WL10 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT3 = ((WL11 >> 7) & 0x0101010101010101) * 27
            WT3 ^= ((WL11 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT4 = WL8 ^ WL9 ^ WL10 ^ WL11
            WL8 ^= WT0 ^ WT1 ^ WT4
            WL9 ^= WT1 ^ WT2 ^ WT4
            WL10 ^= WT2 ^ WT3 ^ WT4
            WL11 ^= WT0 ^ WT4 ^ WT3

            WT0 = ((WH8 >> 7) & 0x0101010101010101) * 27
            WT0 ^= ((WH8 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT1 = ((WH9 >> 7) & 0x0101010101010101) * 27
            WT1 ^= ((WH9 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT2 = ((WH10 >> 7) & 0x0101010101010101) * 27
            WT2 ^= ((WH10 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT3 = ((WH11 >> 7) & 0x0101010101010101) * 27
            WT3 ^= ((WH11 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT4 = WH8 ^ WH9 ^ WH10 ^ WH11
            WH8 ^= WT0 ^ WT1 ^ WT4
            WH9 ^= WT1 ^ WT2 ^ WT4
            WH10 ^= WT2 ^ WT3 ^ WT4
            WH11 ^= WT0 ^ WT4 ^ WT3

            WT0 = WL6
            WL6 = WL14
            WL14 = WT0
            WT1 = WH6
            WH6 = WH14
            WH14 = WT1

            WT0 = WL13
            WL13 = WL5
            WL5 = WT0
            WT1 = WH13
            WH13 = WH5
            WH5 = WT1

            WT0 = WL15
            WL15 = WL7
            WL7 = WT0
            WT1 = WH15
            WH15 = WH7
            WH7 = WT1

            WT0 = ((WL4 >> 7) & 0x0101010101010101) * 27
            WT0 ^= ((WL4 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT1 = ((WL5 >> 7) & 0x0101010101010101) * 27
            WT1 ^= ((WL5 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT2 = ((WL6 >> 7) & 0x0101010101010101) * 27
            WT2 ^= ((WL6 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT3 = ((WL7 >> 7) & 0x0101010101010101) * 27
            WT3 ^= ((WL7 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT4 = WL4 ^ WL5 ^ WL6 ^ WL7
            WL4 ^= WT0 ^ WT1 ^ WT4
            WL5 ^= WT1 ^ WT2 ^ WT4
            WL6 ^= WT2 ^ WT3 ^ WT4
            WL7 ^= WT0 ^ WT4 ^ WT3

            WT0 = ((WH4 >> 7) & 0x0101010101010101) * 27
            WT0 ^= ((WH4 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT1 = ((WH5 >> 7) & 0x0101010101010101) * 27
            WT1 ^= ((WH5 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT2 = ((WH6 >> 7) & 0x0101010101010101) * 27
            WT2 ^= ((WH6 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT3 = ((WH7 >> 7) & 0x0101010101010101) * 27
            WT3 ^= ((WH7 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT4 = WH4 ^ WH5 ^ WH6 ^ WH7
            WH4 ^= WT0 ^ WT1 ^ WT4
            WH5 ^= WT1 ^ WT2 ^ WT4
            WH6 ^= WT2 ^ WT3 ^ WT4
            WH7 ^= WT0 ^ WT4 ^ WT3

            WT0 = ((WL12 >> 7) & 0x0101010101010101) * 27
            WT0 ^= ((WL12 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT1 = ((WL13 >> 7) & 0x0101010101010101) * 27
            WT1 ^= ((WL13 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT2 = ((WL14 >> 7) & 0x0101010101010101) * 27
            WT2 ^= ((WL14 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT3 = ((WL15 >> 7) & 0x0101010101010101) * 27
            WT3 ^= ((WL15 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT4 = WL12 ^ WL13 ^ WL14 ^ WL15
            WL12 ^= WT0 ^ WT1 ^ WT4
            WL13 ^= WT1 ^ WT2 ^ WT4
            WL14 ^= WT2 ^ WT3 ^ WT4
            WL15 ^= WT0 ^ WT4 ^ WT3

            WT0 = ((WH12 >> 7) & 0x0101010101010101) * 27
            WT0 ^= ((WH12 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT1 = ((WH13 >> 7) & 0x0101010101010101) * 27
            WT1 ^= ((WH13 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT2 = ((WH14 >> 7) & 0x0101010101010101) * 27
            WT2 ^= ((WH14 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT3 = ((WH15 >> 7) & 0x0101010101010101) * 27
            WT3 ^= ((WH15 << 1) & 0xFEFEFEFEFEFEFEFE)
            WT4 = WH12 ^ WH13 ^ WH14 ^ WH15
            WH12 ^= WT0 ^ WT1 ^ WT4
            WH13 ^= WT1 ^ WT2 ^ WT4
            WH14 ^= WT2 ^ WT3 ^ WT4
            WH15 ^= WT0 ^ WT4 ^ WT3

            r--;
        } while (r > 0);

        state[0] = cv[0] ^ WL0 ^ WL8
        state[1] = cv[1] ^ WH0 ^ WH8
        state[2] = cv[2] ^ WL1 ^ WL9
        state[3] = cv[3] ^ WH1 ^ WH9
        state[4] = cv[4] ^ WL2 ^ WL10
        state[5] = cv[5] ^ WH2 ^ WH10
        state[6] = cv[6] ^ WL3 ^ WL11
        state[7] = cv[7] ^ WH3 ^ WH11
        state[8] = cv[8] ^ WL4 ^ WL12
        state[9] = cv[9] ^ WH4 ^ WH12
        state[10] = cv[10] ^ WL5 ^ WL13
        state[11] = cv[11] ^ WH5 ^ WH13
        state[12] = cv[12] ^ WL6 ^ WL14
        state[13] = cv[13] ^ WH6 ^ WH14
        state[14] = cv[14] ^ WL7 ^ WL15
        state[15] = cv[15] ^ WH7 ^ WH15
    }

    public override func initialize() {
        super.initialize()
        for (i in 0..8) {
            state[2 * i] = UInt64(hashSize) * 8
        }
    }
}
