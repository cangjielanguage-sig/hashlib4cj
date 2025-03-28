package hashlib4cj.crypto.sha3.echo

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Echo512 <: Echo256Base {
    public init() {
        super(HashSize512)
        initialize()
    }
}
//TODO 修改填充
internal abstract class Echo512Base <: EchoBase {
    public init(size: HashSize) {
        super(size, 128)
    }

    protected override func transformBlock(data: Array<UInt8>, index: Int) {
        if (data.size == 0) {
            return
        }
        convertBytesToUInt64s(data, index, blockSize, state, 16)

        var wa: UInt32 = 0
        var wb: UInt32 = 0
        var wc: UInt32 = 0
        var wd: UInt32 = 0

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

        var WL0: UInt64 = state[0]
        var WH0: UInt64 = state[1]
        var WL1: UInt64 = state[2]
        var WH1: UInt64 = state[3]
        var WL2: UInt64 = state[4]
        var WH2: UInt64 = state[5]
        var WL3: UInt64 = state[6]
        var WH3: UInt64 = state[7]
        var WL4: UInt64 = state[8]
        var WH4: UInt64 = state[9]
        var WL5: UInt64 = state[10]
        var WH5: UInt64 = state[11]
        var WL6: UInt64 = state[12]
        var WH6: UInt64 = state[13]
        var WL7: UInt64 = state[14]
        var WH7: UInt64 = state[15]
        var WL8: UInt64 = state[16]
        var WH8: UInt64 = state[17]
        var WL9: UInt64 = state[18]
        var WH9: UInt64 = state[19]
        var WL10: UInt64 = state[20]
        var WH10: UInt64 = state[21]
        var WL11: UInt64 = state[22]
        var WH11: UInt64 = state[23]
        var WL12: UInt64 = state[24]
        var WH12: UInt64 = state[25]
        var WL13: UInt64 = state[26]
        var WH13: UInt64 = state[27]
        var WL14: UInt64 = state[28]
        var WH14: UInt64 = state[29]
        var WL15: UInt64 = state[30]
        var WH15: UInt64 = state[31]

        var r: Int = 10

        var cnt: UInt64 = 0
        if (!lastBlock) {
            cnt = processedBytes * 8
        }

        do {
            // 第一轮计算
            wa = UInt32(T0[Int64(UInt8(WL0))] ^ T1[Int64(UInt8(WL0 >> 40))] ^ T2[Int64(UInt8(WH0 >> 16))] ^ T3[Int64(UInt8(WH0 >>
                    56))] ^ UInt32(cnt))
            wb = UInt32(T0[Int64(UInt8(WL0 >> 32))] ^ T1[Int64(UInt8(WH0 >> 8))] ^ T2[Int64(UInt8(WH0 >> 48))] ^ T3[Int64(UInt8(WL0 >>
                    24))] ^ UInt32(cnt >> 32))
            wc = UInt32(T0[Int64(UInt8(WH0))] ^ T1[Int64(UInt8(WH0 >> 40))] ^ T2[Int64(UInt8(WL0 >> 16))] ^ T3[Int64(UInt8(WL0 >>
                    56))])
            wd = UInt32(T0[Int64(UInt8(WH0 >> 32))] ^ T1[Int64(UInt8(WL0 >> 8))] ^ T2[Int64(UInt8(WL0 >> 48))] ^ T3[Int64(UInt8(WH0 >>
                    24))])
            cnt += 1
            WL0 = UInt64(T0[Int64(UInt8(wa))] ^ T1[Int64(UInt8(wb >> 8))] ^ T2[Int64(UInt8(wc >> 16))] ^ T3[Int64(UInt8(wd >>
                    24))])
            WL0 ^= UInt64(T0[Int64(UInt8(wb))] ^ T1[Int64(UInt8(wc >> 8))] ^ T2[Int64(UInt8(wd >> 16))] ^ T3[Int64(UInt8(wa >>
                    24))]) << 32
            WH0 = UInt64(T0[Int64(UInt8(wc))] ^ T1[Int64(UInt8(wd >> 8))] ^ T2[Int64(UInt8(wa >> 16))] ^ T3[Int64(UInt8(wb >>
                    24))])
            WH0 ^= UInt64(T0[Int64(UInt8(wd))] ^ T1[Int64(UInt8(wa >> 8))] ^ T2[Int64(UInt8(wb >> 16))] ^ T3[Int64(UInt8(wc >>
                    24))]) << 32

            // 第二轮计算
            wa = UInt32(T0[Int64(UInt8(WL1))] ^ T1[Int64(UInt8(WL1 >> 40))] ^ T2[Int64(UInt8(WH1 >> 16))] ^ T3[Int64(UInt8(WH1 >>
                    56))] ^ UInt32(cnt))
            wb = UInt32(T0[Int64(UInt8(WL1 >> 32))] ^ T1[Int64(UInt8(WH1 >> 8))] ^ T2[Int64(UInt8(WH1 >> 48))] ^ T3[Int64(UInt8(WL1 >>
                    24))] ^ UInt32(cnt >> 32))
            wc = UInt32(T0[Int64(UInt8(WH1))] ^ T1[Int64(UInt8(WH1 >> 40))] ^ T2[Int64(UInt8(WL1 >> 16))] ^ T3[Int64(UInt8(WL1 >>
                    56))])
            wd = UInt32(T0[Int64(UInt8(WH1 >> 32))] ^ T1[Int64(UInt8(WL1 >> 8))] ^ T2[Int64(UInt8(WL1 >> 48))] ^ T3[Int64(UInt8(WH1 >>
                    24))])
            cnt += 1
            WL1 = UInt64(T0[Int64(UInt8(wa))] ^ T1[Int64(UInt8(wb >> 8))] ^ T2[Int64(UInt8(wc >> 16))] ^ T3[Int64(UInt8(wd >>
                    24))])
            WL1 ^= UInt64(T0[Int64(UInt8(wb))] ^ T1[Int64(UInt8(wc >> 8))] ^ T2[Int64(UInt8(wd >> 16))] ^ T3[Int64(UInt8(wa >>
                    24))]) << 32
            WH1 = UInt64(T0[Int64(UInt8(wc))] ^ T1[Int64(UInt8(wd >> 8))] ^ T2[Int64(UInt8(wa >> 16))] ^ T3[Int64(UInt8(wb >>
                    24))])
            WH1 ^= UInt64(T0[Int64(UInt8(wd))] ^ T1[Int64(UInt8(wa >> 8))] ^ T2[Int64(UInt8(wb >> 16))] ^ T3[Int64(UInt8(wc >>
                    24))]) << 32

            // 第三轮计算
            wa = UInt32(T0[Int64(UInt8(WL2))] ^ T1[Int64(UInt8(WL2 >> 40))] ^ T2[Int64(UInt8(WH2 >> 16))] ^ T3[Int64(UInt8(WH2 >>
                    56))] ^ UInt32(cnt))
            wb = UInt32(T0[Int64(UInt8(WL2 >> 32))] ^ T1[Int64(UInt8(WH2 >> 8))] ^ T2[Int64(UInt8(WH2 >> 48))] ^ T3[Int64(UInt8(WL2 >>
                    24))] ^ UInt32(cnt >> 32))
            wc = UInt32(T0[Int64(UInt8(WH2))] ^ T1[Int64(UInt8(WH2 >> 40))] ^ T2[Int64(UInt8(WL2 >> 16))] ^ T3[Int64(UInt8(WL2 >>
                    56))])
            wd = UInt32(T0[Int64(UInt8(WH2 >> 32))] ^ T1[Int64(UInt8(WL2 >> 8))] ^ T2[Int64(UInt8(WL2 >> 48))] ^ T3[Int64(UInt8(WH2 >>
                    24))])
            cnt += 1
            WL2 = UInt64(T0[Int64(UInt8(wa))] ^ T1[Int64(UInt8(wb >> 8))] ^ T2[Int64(UInt8(wc >> 16))] ^ T3[Int64(UInt8(wd >>
                    24))])
            WL2 ^= UInt64(T0[Int64(UInt8(wb))] ^ T1[Int64(UInt8(wc >> 8))] ^ T2[Int64(UInt8(wd >> 16))] ^ T3[Int64(UInt8(wa >>
                    24))]) << 32
            WH2 = UInt64(T0[Int64(UInt8(wc))] ^ T1[Int64(UInt8(wd >> 8))] ^ T2[Int64(UInt8(wa >> 16))] ^ T3[Int64(UInt8(wb >>
                    24))])
            WH2 ^= UInt64(T0[Int64(UInt8(wd))] ^ T1[Int64(UInt8(wa >> 8))] ^ T2[Int64(UInt8(wb >> 16))] ^ T3[Int64(UInt8(wc >>
                    24))]) << 32

            // 第四轮计算
            wa = UInt32(T0[Int64(UInt8(WL3))] ^ T1[Int64(UInt8(WL3 >> 40))] ^ T2[Int64(UInt8(WH3 >> 16))] ^ T3[Int64(UInt8(WH3 >>
                    56))] ^ UInt32(cnt))
            wb = UInt32(T0[Int64(UInt8(WL3 >> 32))] ^ T1[Int64(UInt8(WH3 >> 8))] ^ T2[Int64(UInt8(WH3 >> 48))] ^ T3[Int64(UInt8(WL3 >>
                    24))] ^ UInt32(cnt >> 32))
            wc = UInt32(T0[Int64(UInt8(WH3))] ^ T1[Int64(UInt8(WH3 >> 40))] ^ T2[Int64(UInt8(WL3 >> 16))] ^ T3[Int64(UInt8(WL3 >>
                    56))])
            wd = UInt32(T0[Int64(UInt8(WH3 >> 32))] ^ T1[Int64(UInt8(WL3 >> 8))] ^ T2[Int64(UInt8(WL3 >> 48))] ^ T3[Int64(UInt8(WH3 >>
                    24))])
            cnt += 1
            WL3 = UInt64(T0[Int64(UInt8(wa))] ^ T1[Int64(UInt8(wb >> 8))] ^ T2[Int64(UInt8(wc >> 16))] ^ T3[Int64(UInt8(wd >>
                    24))])
            WL3 ^= UInt64(T0[Int64(UInt8(wb))] ^ T1[Int64(UInt8(wc >> 8))] ^ T2[Int64(UInt8(wd >> 16))] ^ T3[Int64(UInt8(wa >>
                    24))]) << 32
            WH3 = UInt64(T0[Int64(UInt8(wc))] ^ T1[Int64(UInt8(wd >> 8))] ^ T2[Int64(UInt8(wa >> 16))] ^ T3[Int64(UInt8(wb >>
                    24))])
            WH3 ^= UInt64(T0[Int64(UInt8(wd))] ^ T1[Int64(UInt8(wa >> 8))] ^ T2[Int64(UInt8(wb >> 16))] ^ T3[Int64(UInt8(wc >>
                    24))]) << 32

            // 第五轮计算
            wa = UInt32(T0[Int64(UInt8(WL4))] ^ T1[Int64(UInt8(WL4 >> 40))] ^ T2[Int64(UInt8(WH4 >> 16))] ^ T3[Int64(UInt8(WH4 >>
                    56))] ^ UInt32(cnt))
            wb = UInt32(T0[Int64(UInt8(WL4 >> 32))] ^ T1[Int64(UInt8(WH4 >> 8))] ^ T2[Int64(UInt8(WH4 >> 48))] ^ T3[Int64(UInt8(WL4 >>
                    24))] ^ UInt32(cnt >> 32))
            wc = UInt32(T0[Int64(UInt8(WH4))] ^ T1[Int64(UInt8(WH4 >> 40))] ^ T2[Int64(UInt8(WL4 >> 16))] ^ T3[Int64(UInt8(WL4 >>
                    56))])
            wd = UInt32(T0[Int64(UInt8(WH4 >> 32))] ^ T1[Int64(UInt8(WL4 >> 8))] ^ T2[Int64(UInt8(WL4 >> 48))] ^ T3[Int64(UInt8(WH4 >>
                    24))])
            cnt += 1
            WL4 = UInt64(T0[Int64(UInt8(wa))] ^ T1[Int64(UInt8(wb >> 8))] ^ T2[Int64(UInt8(wc >> 16))] ^ T3[Int64(UInt8(wd >>
                    24))])
            WL4 ^= UInt64(T0[Int64(UInt8(wb))] ^ T1[Int64(UInt8(wc >> 8))] ^ T2[Int64(UInt8(wd >> 16))] ^ T3[Int64(UInt8(wa >>
                    24))]) << 32
            WH4 = UInt64(T0[Int64(UInt8(wc))] ^ T1[Int64(UInt8(wd >> 8))] ^ T2[Int64(UInt8(wa >> 16))] ^ T3[Int64(UInt8(wb >>
                    24))])
            WH4 ^= UInt64(T0[Int64(UInt8(wd))] ^ T1[Int64(UInt8(wa >> 8))] ^ T2[Int64(UInt8(wb >> 16))] ^ T3[Int64(UInt8(wc >>
                    24))]) << 32

            // 第六轮计算
            wa = UInt32(T0[Int64(UInt8(WL5))] ^ T1[Int64(UInt8(WL5 >> 40))] ^ T2[Int64(UInt8(WH5 >> 16))] ^ T3[Int64(UInt8(WH5 >>
                    56))] ^ UInt32(cnt))
            wb = UInt32(T0[Int64(UInt8(WL5 >> 32))] ^ T1[Int64(UInt8(WH5 >> 8))] ^ T2[Int64(UInt8(WH5 >> 48))] ^ T3[Int64(UInt8(WL5 >>
                    24))] ^ UInt32(cnt >> 32))
            wc = UInt32(T0[Int64(UInt8(WH5))] ^ T1[Int64(UInt8(WH5 >> 40))] ^ T2[Int64(UInt8(WL5 >> 16))] ^ T3[Int64(UInt8(WL5 >>
                    56))])
            wd = UInt32(T0[Int64(UInt8(WH5 >> 32))] ^ T1[Int64(UInt8(WL5 >> 8))] ^ T2[Int64(UInt8(WL5 >> 48))] ^ T3[Int64(UInt8(WH5 >>
                    24))])
            cnt += 1
            WL5 = UInt64(T0[Int64(UInt8(wa))] ^ T1[Int64(UInt8(wb >> 8))] ^ T2[Int64(UInt8(wc >> 16))] ^ T3[Int64(UInt8(wd >>
                    24))])
            WL5 ^= UInt64(T0[Int64(UInt8(wb))] ^ T1[Int64(UInt8(wc >> 8))] ^ T2[Int64(UInt8(wd >> 16))] ^ T3[Int64(UInt8(wa >>
                    24))]) << 32
            WH5 = UInt64(T0[Int64(UInt8(wc))] ^ T1[Int64(UInt8(wd >> 8))] ^ T2[Int64(UInt8(wa >> 16))] ^ T3[Int64(UInt8(wb >>
                    24))])
            WH5 ^= UInt64(T0[Int64(UInt8(wd))] ^ T1[Int64(UInt8(wa >> 8))] ^ T2[Int64(UInt8(wb >> 16))] ^ T3[Int64(UInt8(wc >>
                    24))]) << 32

            // 第七轮计算
            wa = UInt32(T0[Int64(UInt8(WL6))] ^ T1[Int64(UInt8(WL6 >> 40))] ^ T2[Int64(UInt8(WH6 >> 16))] ^ T3[Int64(UInt8(WH6 >>
                    56))] ^ UInt32(cnt))
            wb = UInt32(T0[Int64(UInt8(WL6 >> 32))] ^ T1[Int64(UInt8(WH6 >> 8))] ^ T2[Int64(UInt8(WH6 >> 48))] ^ T3[Int64(UInt8(WL6 >>
                    24))] ^ UInt32(cnt >> 32))
            wc = UInt32(T0[Int64(UInt8(WH6))] ^ T1[Int64(UInt8(WH6 >> 40))] ^ T2[Int64(UInt8(WL6 >> 16))] ^ T3[Int64(UInt8(WL6 >>
                    56))])
            wd = UInt32(T0[Int64(UInt8(WH6 >> 32))] ^ T1[Int64(UInt8(WL6 >> 8))] ^ T2[Int64(UInt8(WL6 >> 48))] ^ T3[Int64(UInt8(WH6 >>
                    24))])
            cnt += 1
            WL6 = UInt64(T0[Int64(UInt8(wa))] ^ T1[Int64(UInt8(wb >> 8))] ^ T2[Int64(UInt8(wc >> 16))] ^ T3[Int64(UInt8(wd >>
                    24))])
            WL6 ^= UInt64(T0[Int64(UInt8(wb))] ^ T1[Int64(UInt8(wc >> 8))] ^ T2[Int64(UInt8(wd >> 16))] ^ T3[Int64(UInt8(wa >>
                    24))]) << 32
            WH6 = UInt64(T0[Int64(UInt8(wc))] ^ T1[Int64(UInt8(wd >> 8))] ^ T2[Int64(UInt8(wa >> 16))] ^ T3[Int64(UInt8(wb >>
                    24))])
            WH6 ^= UInt64(T0[Int64(UInt8(wd))] ^ T1[Int64(UInt8(wa >> 8))] ^ T2[Int64(UInt8(wb >> 16))] ^ T3[Int64(UInt8(wc >>
                    24))]) << 32

            // 第八轮计算
            wa = UInt32(T0[Int64(UInt8(WL7))] ^ T1[Int64(UInt8(WL7 >> 40))] ^ T2[Int64(UInt8(WH7 >> 16))] ^ T3[Int64(UInt8(WH7 >>
                    56))] ^ UInt32(cnt))
            wb = UInt32(T0[Int64(UInt8(WL7 >> 32))] ^ T1[Int64(UInt8(WH7 >> 8))] ^ T2[Int64(UInt8(WH7 >> 48))] ^ T3[Int64(UInt8(WL7 >>
                    24))] ^ UInt32(cnt >> 32))
            wc = UInt32(T0[Int64(UInt8(WH7))] ^ T1[Int64(UInt8(WH7 >> 40))] ^ T2[Int64(UInt8(WL7 >> 16))] ^ T3[Int64(UInt8(WL7 >>
                    56))])
            wd = UInt32(T0[Int64(UInt8(WH7 >> 32))] ^ T1[Int64(UInt8(WL7 >> 8))] ^ T2[Int64(UInt8(WL7 >> 48))] ^ T3[Int64(UInt8(WH7 >>
                    24))])
            cnt += 1
            WL7 = UInt64(T0[Int64(UInt8(wa))] ^ T1[Int64(UInt8(wb >> 8))] ^ T2[Int64(UInt8(wc >> 16))] ^ T3[Int64(UInt8(wd >>
                    24))])
            WL7 ^= UInt64(T0[Int64(UInt8(wb))] ^ T1[Int64(UInt8(wc >> 8))] ^ T2[Int64(UInt8(wd >> 16))] ^ T3[Int64(UInt8(wa >>
                    24))]) << 32
            WH7 = UInt64(T0[Int64(UInt8(wc))] ^ T1[Int64(UInt8(wd >> 8))] ^ T2[Int64(UInt8(wa >> 16))] ^ T3[Int64(UInt8(wb >>
                    24))])
            WH7 ^= UInt64(T0[Int64(UInt8(wd))] ^ T1[Int64(UInt8(wa >> 8))] ^ T2[Int64(UInt8(wb >> 16))] ^ T3[Int64(UInt8(wc >>
                    24))]) << 32

            // 第九轮计算
            wa = UInt32(T0[Int64(UInt8(WL8))] ^ T1[Int64(UInt8(WL8 >> 40))] ^ T2[Int64(UInt8(WH8 >> 16))] ^ T3[Int64(UInt8(WH8 >>
                    56))] ^ UInt32(cnt))
            wb = UInt32(T0[Int64(UInt8(WL8 >> 32))] ^ T1[Int64(UInt8(WH8 >> 8))] ^ T2[Int64(UInt8(WH8 >> 48))] ^ T3[Int64(UInt8(WL8 >>
                    24))] ^ UInt32(cnt >> 32))
            wc = UInt32(T0[Int64(UInt8(WH8))] ^ T1[Int64(UInt8(WH8 >> 40))] ^ T2[Int64(UInt8(WL8 >> 16))] ^ T3[Int64(UInt8(WL8 >>
                    56))])
            wd = UInt32(T0[Int64(UInt8(WH8 >> 32))] ^ T1[Int64(UInt8(WL8 >> 8))] ^ T2[Int64(UInt8(WL8 >> 48))] ^ T3[Int64(UInt8(WH8 >>
                    24))])
            cnt += 1
            WL8 = UInt64(T0[Int64(UInt8(wa))] ^ T1[Int64(UInt8(wb >> 8))] ^ T2[Int64(UInt8(wc >> 16))] ^ T3[Int64(UInt8(wd >>
                    24))])
            WL8 ^= UInt64(T0[Int64(UInt8(wb))] ^ T1[Int64(UInt8(wc >> 8))] ^ T2[Int64(UInt8(wd >> 16))] ^ T3[Int64(UInt8(wa >>
                    24))]) << 32
            WH8 = UInt64(T0[Int64(UInt8(wc))] ^ T1[Int64(UInt8(wd >> 8))] ^ T2[Int64(UInt8(wa >> 16))] ^ T3[Int64(UInt8(wb >>
                    24))])
            WH8 ^= UInt64(T0[Int64(UInt8(wd))] ^ T1[Int64(UInt8(wa >> 8))] ^ T2[Int64(UInt8(wb >> 16))] ^ T3[Int64(UInt8(wc >>
                    24))]) << 32

            // 第十轮计算
            wa = UInt32(T0[Int64(UInt8(WL9))] ^ T1[Int64(UInt8(WL9 >> 40))] ^ T2[Int64(UInt8(WH9 >> 16))] ^ T3[Int64(UInt8(WH9 >>
                    56))] ^ UInt32(cnt))
            wb = UInt32(T0[Int64(UInt8(WL9 >> 32))] ^ T1[Int64(UInt8(WH9 >> 8))] ^ T2[Int64(UInt8(WH9 >> 48))] ^ T3[Int64(UInt8(WL9 >>
                    24))] ^ UInt32(cnt >> 32))
            wc = UInt32(T0[Int64(UInt8(WH9))] ^ T1[Int64(UInt8(WH9 >> 40))] ^ T2[Int64(UInt8(WL9 >> 16))] ^ T3[Int64(UInt8(WL9 >>
                    56))])
            wd = UInt32(T0[Int64(UInt8(WH9 >> 32))] ^ T1[Int64(UInt8(WL9 >> 8))] ^ T2[Int64(UInt8(WL9 >> 48))] ^ T3[Int64(UInt8(WH9 >>
                    24))])
            cnt += 1
            WL9 = UInt64(T0[Int64(UInt8(wa))] ^ T1[Int64(UInt8(wb >> 8))] ^ T2[Int64(UInt8(wc >> 16))] ^ T3[Int64(UInt8(wd >>
                    24))])
            WL9 ^= UInt64(T0[Int64(UInt8(wb))] ^ T1[Int64(UInt8(wc >> 8))] ^ T2[Int64(UInt8(wd >> 16))] ^ T3[Int64(UInt8(wa >>
                    24))]) << 32
            WH9 = UInt64(T0[Int64(UInt8(wc))] ^ T1[Int64(UInt8(wd >> 8))] ^ T2[Int64(UInt8(wa >> 16))] ^ T3[Int64(UInt8(wb >>
                    24))])
            WH9 ^= UInt64(T0[Int64(UInt8(wd))] ^ T1[Int64(UInt8(wa >> 8))] ^ T2[Int64(UInt8(wb >> 16))] ^ T3[Int64(UInt8(wc >>
                    24))]) << 32

            // 第十一轮计算
            wa = UInt32(T0[Int64(UInt8(WL10))] ^ T1[Int64(UInt8(WL10 >> 40))] ^ T2[Int64(UInt8(WH10 >> 16))] ^ T3[Int64(UInt8(WH10 >>
                    56))] ^ UInt32(cnt))
            wb = UInt32(T0[Int64(UInt8(WL10 >> 32))] ^ T1[Int64(UInt8(WH10 >> 8))] ^ T2[Int64(UInt8(WH10 >> 48))] ^ T3[Int64(UInt8(WL10 >>
                    24))] ^ UInt32(cnt >> 32))
            wc = UInt32(T0[Int64(UInt8(WH10))] ^ T1[Int64(UInt8(WH10 >> 40))] ^ T2[Int64(UInt8(WL10 >> 16))] ^ T3[Int64(UInt8(WL10 >>
                    56))])
            wd = UInt32(T0[Int64(UInt8(WH10 >> 32))] ^ T1[Int64(UInt8(WL10 >> 8))] ^ T2[Int64(UInt8(WL10 >> 48))] ^ T3[Int64(UInt8(WH10 >>
                    24))])
            cnt += 1
            WL10 = UInt64(T0[Int64(UInt8(wa))] ^ T1[Int64(UInt8(wb >> 8))] ^ T2[Int64(UInt8(wc >> 16))] ^ T3[Int64(UInt8(wd >>
                    24))])
            WL10 ^= UInt64(T0[Int64(UInt8(wb))] ^ T1[Int64(UInt8(wc >> 8))] ^ T2[Int64(UInt8(wd >> 16))] ^ T3[Int64(UInt8(wa >>
                    24))]) << 32
            WH10 = UInt64(T0[Int64(UInt8(wc))] ^ T1[Int64(UInt8(wd >> 8))] ^ T2[Int64(UInt8(wa >> 16))] ^ T3[Int64(UInt8(wb >>
                    24))])
            WH10 ^= UInt64(T0[Int64(UInt8(wd))] ^ T1[Int64(UInt8(wa >> 8))] ^ T2[Int64(UInt8(wb >> 16))] ^ T3[Int64(UInt8(wc >>
                    24))]) << 32

            // 第十二轮计算
            wa = UInt32(T0[Int64(UInt8(WL11))] ^ T1[Int64(UInt8(WL11 >> 40))] ^ T2[Int64(UInt8(WH11 >> 16))] ^ T3[Int64(UInt8(WH11 >>
                    56))] ^ UInt32(cnt))
            wb = UInt32(T0[Int64(UInt8(WL11 >> 32))] ^ T1[Int64(UInt8(WH11 >> 8))] ^ T2[Int64(UInt8(WH11 >> 48))] ^ T3[Int64(UInt8(WL11 >>
                    24))] ^ UInt32(cnt >> 32))
            wc = UInt32(T0[Int64(UInt8(WH11))] ^ T1[Int64(UInt8(WH11 >> 40))] ^ T2[Int64(UInt8(WL11 >> 16))] ^ T3[Int64(UInt8(WL11 >>
                    56))])
            wd = UInt32(T0[Int64(UInt8(WH11 >> 32))] ^ T1[Int64(UInt8(WL11 >> 8))] ^ T2[Int64(UInt8(WL11 >> 48))] ^ T3[Int64(UInt8(WH11 >>
                    24))])
            cnt += 1
            WL11 = UInt64(T0[Int64(UInt8(wa))] ^ T1[Int64(UInt8(wb >> 8))] ^ T2[Int64(UInt8(wc >> 16))] ^ T3[Int64(UInt8(wd >>
                    24))])
            WL11 ^= UInt64(T0[Int64(UInt8(wb))] ^ T1[Int64(UInt8(wc >> 8))] ^ T2[Int64(UInt8(wd >> 16))] ^ T3[Int64(UInt8(wa >>
                    24))]) << 32
            WH11 = UInt64(T0[Int64(UInt8(wc))] ^ T1[Int64(UInt8(wd >> 8))] ^ T2[Int64(UInt8(wa >> 16))] ^ T3[Int64(UInt8(wb >>
                    24))])
            WH11 ^= UInt64(T0[Int64(UInt8(wd))] ^ T1[Int64(UInt8(wa >> 8))] ^ T2[Int64(UInt8(wb >> 16))] ^ T3[Int64(UInt8(wc >>
                    24))]) << 32

            // 第十三轮计算
            wa = UInt32(T0[Int64(UInt8(WL12))] ^ T1[Int64(UInt8(WL12 >> 40))] ^ T2[Int64(UInt8(WH12 >> 16))] ^ T3[Int64(UInt8(WH12 >>
                    56))] ^ UInt32(cnt))
            wb = UInt32(T0[Int64(UInt8(WL12 >> 32))] ^ T1[Int64(UInt8(WH12 >> 8))] ^ T2[Int64(UInt8(WH12 >> 48))] ^ T3[Int64(UInt8(WL12 >>
                    24))] ^ UInt32(cnt >> 32))
            wc = UInt32(T0[Int64(UInt8(WH12))] ^ T1[Int64(UInt8(WH12 >> 40))] ^ T2[Int64(UInt8(WL12 >> 16))] ^ T3[Int64(UInt8(WL12 >>
                    56))])
            wd = UInt32(T0[Int64(UInt8(WH12 >> 32))] ^ T1[Int64(UInt8(WL12 >> 8))] ^ T2[Int64(UInt8(WL12 >> 48))] ^ T3[Int64(UInt8(WH12 >>
                    24))])
            cnt += 1
            WL12 = UInt64(T0[Int64(UInt8(wa))] ^ T1[Int64(UInt8(wb >> 8))] ^ T2[Int64(UInt8(wc >> 16))] ^ T3[Int64(UInt8(wd >>
                    24))])
            WL12 ^= UInt64(T0[Int64(UInt8(wb))] ^ T1[Int64(UInt8(wc >> 8))] ^ T2[Int64(UInt8(wd >> 16))] ^ T3[Int64(UInt8(wa >>
                    24))]) << 32
            WH12 = UInt64(T0[Int64(UInt8(wc))] ^ T1[Int64(UInt8(wd >> 8))] ^ T2[Int64(UInt8(wa >> 16))] ^ T3[Int64(UInt8(wb >>
                    24))])
            WH12 ^= UInt64(T0[Int64(UInt8(wd))] ^ T1[Int64(UInt8(wa >> 8))] ^ T2[Int64(UInt8(wb >> 16))] ^ T3[Int64(UInt8(wc >>
                    24))]) << 32

            // 第十四轮计算
            wa = UInt32(T0[Int64(UInt8(WL13))] ^ T1[Int64(UInt8(WL13 >> 40))] ^ T2[Int64(UInt8(WH13 >> 16))] ^ T3[Int64(UInt8(WH13 >>
                    56))] ^ UInt32(cnt))
            wb = UInt32(T0[Int64(UInt8(WL13 >> 32))] ^ T1[Int64(UInt8(WH13 >> 8))] ^ T2[Int64(UInt8(WH13 >> 48))] ^ T3[Int64(UInt8(WL13 >>
                    24))] ^ UInt32(cnt >> 32))
            wc = UInt32(T0[Int64(UInt8(WH13))] ^ T1[Int64(UInt8(WH13 >> 40))] ^ T2[Int64(UInt8(WL13 >> 16))] ^ T3[Int64(UInt8(WL13 >>
                    56))])
            wd = UInt32(T0[Int64(UInt8(WH13 >> 32))] ^ T1[Int64(UInt8(WL13 >> 8))] ^ T2[Int64(UInt8(WL13 >> 48))] ^ T3[Int64(UInt8(WH13 >>
                    24))])
            cnt += 1
            WL13 = UInt64(T0[Int64(UInt8(wa))] ^ T1[Int64(UInt8(wb >> 8))] ^ T2[Int64(UInt8(wc >> 16))] ^ T3[Int64(UInt8(wd >>
                    24))])
            WL13 ^= UInt64(T0[Int64(UInt8(wb))] ^ T1[Int64(UInt8(wc >> 8))] ^ T2[Int64(UInt8(wd >> 16))] ^ T3[Int64(UInt8(wa >>
                    24))]) << 32
            WH13 = UInt64(T0[Int64(UInt8(wc))] ^ T1[Int64(UInt8(wd >> 8))] ^ T2[Int64(UInt8(wa >> 16))] ^ T3[Int64(UInt8(wb >>
                    24))])
            WH13 ^= UInt64(T0[Int64(UInt8(wd))] ^ T1[Int64(UInt8(wa >> 8))] ^ T2[Int64(UInt8(wb >> 16))] ^ T3[Int64(UInt8(wc >>
                    24))]) << 32

            // 第十五轮计算
            wa = UInt32(T0[Int64(UInt8(WL14))] ^ T1[Int64(UInt8(WL14 >> 40))] ^ T2[Int64(UInt8(WH14 >> 16))] ^ T3[Int64(UInt8(WH14 >>
                    56))] ^ UInt32(cnt))
            wb = UInt32(T0[Int64(UInt8(WL14 >> 32))] ^ T1[Int64(UInt8(WH14 >> 8))] ^ T2[Int64(UInt8(WH14 >> 48))] ^ T3[Int64(UInt8(WL14 >>
                    24))] ^ UInt32(cnt >> 32))
            wc = UInt32(T0[Int64(UInt8(WH14))] ^ T1[Int64(UInt8(WH14 >> 40))] ^ T2[Int64(UInt8(WL14 >> 16))] ^ T3[Int64(UInt8(WL14 >>
                    56))])
            wd = UInt32(T0[Int64(UInt8(WH14 >> 32))] ^ T1[Int64(UInt8(WL14 >> 8))] ^ T2[Int64(UInt8(WL14 >> 48))] ^ T3[Int64(UInt8(WH14 >>
                    24))])
            cnt += 1
            WL14 = UInt64(T0[Int64(UInt8(wa))] ^ T1[Int64(UInt8(wb >> 8))] ^ T2[Int64(UInt8(wc >> 16))] ^ T3[Int64(UInt8(wd >>
                    24))])
            WL14 ^= UInt64(T0[Int64(UInt8(wb))] ^ T1[Int64(UInt8(wc >> 8))] ^ T2[Int64(UInt8(wd >> 16))] ^ T3[Int64(UInt8(wa >>
                    24))]) << 32
            WH14 = UInt64(T0[Int64(UInt8(wc))] ^ T1[Int64(UInt8(wd >> 8))] ^ T2[Int64(UInt8(wa >> 16))] ^ T3[Int64(UInt8(wb >>
                    24))])
            WH14 ^= UInt64(T0[Int64(UInt8(wd))] ^ T1[Int64(UInt8(wa >> 8))] ^ T2[Int64(UInt8(wb >> 16))] ^ T3[Int64(UInt8(wc >>
                    24))]) << 32

            // 第十六轮计算
            wa = UInt32(T0[Int64(UInt8(WL15))] ^ T1[Int64(UInt8(WL15 >> 40))] ^ T2[Int64(UInt8(WH15 >> 16))] ^ T3[Int64(UInt8(WH15 >>
                    56))] ^ UInt32(cnt))
            wb = UInt32(T0[Int64(UInt8(WL15 >> 32))] ^ T1[Int64(UInt8(WH15 >> 8))] ^ T2[Int64(UInt8(WH15 >> 48))] ^ T3[Int64(UInt8(WL15 >>
                    24))] ^ UInt32(cnt >> 32))
            wc = UInt32(T0[Int64(UInt8(WH15))] ^ T1[Int64(UInt8(WH15 >> 40))] ^ T2[Int64(UInt8(WL15 >> 16))] ^ T3[Int64(UInt8(WL15 >>
                    56))])
            wd = UInt32(T0[Int64(UInt8(WH15 >> 32))] ^ T1[Int64(UInt8(WL15 >> 8))] ^ T2[Int64(UInt8(WL15 >> 48))] ^ T3[Int64(UInt8(WH15 >>
                    24))])
            cnt += 1
            WL15 = UInt64(T0[Int64(UInt8(wa))] ^ T1[Int64(UInt8(wb >> 8))] ^ T2[Int64(UInt8(wc >> 16))] ^ T3[Int64(UInt8(wd >>
                    24))])
            WL15 ^= UInt64(T0[Int64(UInt8(wb))] ^ T1[Int64(UInt8(wc >> 8))] ^ T2[Int64(UInt8(wd >> 16))] ^ T3[Int64(UInt8(wa >>
                    24))]) << 32
            WH15 = UInt64(T0[Int64(UInt8(wc))] ^ T1[Int64(UInt8(wd >> 8))] ^ T2[Int64(UInt8(wa >> 16))] ^ T3[Int64(UInt8(wb >>
                    24))])
            WH15 ^= UInt64(T0[Int64(UInt8(wd))] ^ T1[Int64(UInt8(wa >> 8))] ^ T2[Int64(UInt8(wb >> 16))] ^ T3[Int64(UInt8(wc >>
                    24))]) << 32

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
        } while (r > 0)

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
