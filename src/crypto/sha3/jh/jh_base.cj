package hashlib4cj.crypto.sha3.jh

import hashlib4cj.*
import hashlib4cj.toolkit.*

internal abstract class JHBase <: BlockHash & ICryptoNotBuildIn {
    private static let s_bitslices = [0x67F815DFA2DED572u64, 0x571523B70A15847Bu64, 0xF6875A4D90D6AB81u64,
        0x402BD1C3C54F9F4Eu64, 0x9CFA455CE03A98EAu64, 0x9A99B26699D2C503u64, 0x8A53BBF2B4960266u64,
        0x31A2DB881A1456B5u64, 0xDB0E199A5C5AA303u64, 0x1044C1870AB23F40u64, 0x1D959E848019051Cu64,
        0xDCCDE75EADEB336Fu64, 0x416BBF029213BA10u64, 0xD027BBF7156578DCu64, 0x5078AA3739812C0Au64,
        0xD3910041D2BF1A3Fu64, 0x907ECCF60D5A2D42u64, 0xCE97C0929C9F62DDu64, 0xAC442BC70BA75C18u64,
        0x23FCC663D665DFD1u64, 0x1AB8E09E036C6E97u64, 0xA8EC6C447E450521u64, 0xFA618E5DBB03F1EEu64,
        0x97818394B29796FDu64, 0x2F3003DB37858E4Au64, 0x956A9FFB2D8D672Au64, 0x6C69B8F88173FE8Au64,
        0x14427FC04672C78Au64, 0xC45EC7BD8F15F4C5u64, 0x80BB118FA76F4475u64, 0xBC88E4AEB775DE52u64,
        0xF4A3A6981E00B882u64, 0x1563A3A9338FF48Eu64, 0x89F9B7D524565FAAu64, 0xFDE05A7C20EDF1B6u64,
        0x362C42065AE9CA36u64, 0x3D98FE4E433529CEu64, 0xA74B9A7374F93A53u64, 0x86814E6F591FF5D0u64,
        0x9F5AD8AF81AD9D0Eu64, 0x6A6234EE670605A7u64, 0x2717B96EBE280B8Bu64, 0x3F1080C626077447u64,
        0x7B487EC66F7EA0E0u64, 0xC0A4F84AA50A550Du64, 0x9EF18E979FE7E391u64, 0xD48D605081727686u64,
        0x62B0E5F3415A9E7Eu64, 0x7A205440EC1F9FFCu64, 0x84C9F4CE001AE4E3u64, 0xD895FA9DF594D74Fu64,
        0xA554C324117E2E55u64, 0x286EFEBD2872DF5Bu64, 0xB2C4A50FE27FF578u64, 0x2ED349EEEF7C8905u64,
        0x7F5928EB85937E44u64, 0x4A3124B337695F70u64, 0x65E4D61DF128865Eu64, 0xE720B95104771BC7u64,
        0x8A87D423E843FE74u64, 0xF2947692A3E8297Du64, 0xC1D9309B097ACBDDu64, 0xE01BDC5BFB301B1Du64,
        0xBF829CF24F4924DAu64, 0xFFBF70B431BAE7A4u64, 0x48BCF8DE0544320Du64, 0x39D3BB5332FCAE3Bu64,
        0xA08B29E0C1C39F45u64, 0x0F09AEF7FD05C9E5u64, 0x34F1904212347094u64, 0x95ED44E301B771A2u64,
        0x4A982F4F368E3BE9u64, 0x15F66CA0631D4088u64, 0xFFAF52874B44C147u64, 0x30C60AE2F14ABB7Eu64,
        0xE68C6ECCC5B67046u64, 0x00CA4FBD56A4D5A4u64, 0xAE183EC84B849DDAu64, 0xADD1643045CE5773u64,
        0x67255C1468CEA6E8u64, 0x16E10ECBF28CDAA3u64, 0x9A99949A5806E933u64, 0x7B846FC220B2601Fu64,
        0x1885D1A07FACCED1u64, 0xD319DD8DA15B5932u64, 0x46B4A5AAC01C9A50u64, 0xBA6B04E467633D9Fu64,
        0x7EEE560BAB19CAF6u64, 0x742128A9EA79B11Fu64, 0xEE51363B35F7BDE9u64, 0x76D350755AAC571Du64,
        0x01707DA3FEC2463Au64, 0x42D8A498AFC135F7u64, 0x79676B9E20ECED78u64, 0xA8DB3AEA15638341u64,
        0x832C83324D3BC3FAu64, 0xF347271C1F3B40A7u64, 0x9A762DB734F04059u64, 0xFD4F21D26C4E3EE7u64,
        0xEF5957DC398DFDB8u64, 0xDAEB492B490C9B8Du64, 0x0D70F36849D7A25Bu64, 0x84558D7AD0AE3B7Du64,
        0x658EF8E4F0E9A5F5u64, 0x533B1036F4A2B8A0u64, 0x5AEC3E759E07A80Cu64, 0x4F88E85692946891u64,
        0x4CBCBAF8555CB05Bu64, 0x7B9487F3993BBBE3u64, 0x5D1C6B72D6F4DA75u64, 0x6DB334DC28ACAE64u64,
        0x71DB28B850A5346Cu64, 0x2A518D10F2E261F8u64, 0xFC75DD593364DBE3u64, 0xA23FCE43F1BCAC1Cu64,
        0xB043E8023CD1BB67u64, 0x75A12988CA5B0A33u64, 0x5C5316B44D19347Fu64, 0x1E4D790EC3943B92u64,
        0x3FAFEEB6D7757479u64, 0x21391ABEF7D4A8EAu64, 0x5127234C097EF45Cu64, 0xD23C32BA5324A326u64,
        0xADD5A66D4A17A344u64, 0x08C9F2AFA63E1DB5u64, 0x563C6B91983D5983u64, 0x4D608672A17CF84Cu64,
        0xF6C76E08CC3EE246u64, 0x5E76BCB1B333982Fu64, 0x2AE6C4EFA566D62Bu64, 0x36D4C1BEE8B6F406u64,
        0x6321EFBC1582EE74u64, 0x69C953F40D4EC1FDu64, 0x26585806C45A7DA7u64, 0x16FAE0061614C17Eu64,
        0x3F9D63283DAF907Eu64, 0x0CD29B00E3F2C9D2u64, 0x300CD4B730CEAA5Fu64, 0x9832E0F216512A74u64,
        0x9AF8CEE3D830EB0Du64, 0x9279F1B57B9EC54Bu64, 0xD36886046EE651FFu64, 0x316796E6574D239Bu64,
        0x05750A17F3A6E6CCu64, 0xCE6C3213D98176B1u64, 0x62A205F88452173Cu64, 0x47154778B3CB2BF4u64,
        0x486A9323825446FFu64, 0x65655E4E0758DF38u64, 0x8E5086FC897CFCF2u64, 0x86CA0BD0442E7031u64,
        0x4E477830A20940F0u64, 0x8338F7D139EEA065u64, 0xBD3A2CE437E95EF7u64, 0x6FF8130126B29721u64,
        0xE7DE9FEFD1ED44A3u64, 0xD992257615DFA08Bu64, 0xBE42DC12F6F7853Cu64, 0x7EB027AB7CECA7D8u64,
        0xDEA83EAADA7D8D53u64, 0xD86902BD93CE25AAu64, 0xF908731AFD43F65Au64, 0xA5194A17DAEF5FC0u64,
        0x6A21FD4C33664D97u64, 0x701541DB3198B435u64, 0x9B54CDEDBB0F1EEAu64, 0x72409751A163D09Au64,
        0xE26F4791BF9D75F6u64]
    private static let s_initial_states = [
        [0xac989af962ddfe2du64, 0xe734d619d6ac7caeu64, 0x161230bc051083a4u64, 0x941466c9c63860b8u64,
            0x6f7080259f89d966u64, 0xdc1a9b1d1ba39eceu64, 0x106e367b5f32e811u64, 0xc106fa027f8594f9u64,
            0xb340c8d85c1b4f1bu64, 0x9980736e7fa1f697u64, 0xd3a3eaada593dfdcu64, 0x689a53c9dee831a4u64,
            0xe4a186ec8aa9b422u64, 0xf06ce59c95ac74d5u64, 0xbf2babb5ea0d9615u64, 0x6eea64ddf0dc1196u64],
        [0xebd3202c41a398ebu64, 0xc145b29c7bbecd92u64, 0xfac7d4609151931cu64, 0x038a507ed6820026u64,
            0x45b92677269e23a4u64, 0x77941ad4481afbe0u64, 0x7a176b0226abb5cdu64, 0xa82fff0f4224f056u64,
            0x754d2e7f8996a371u64, 0x62e27df70849141du64, 0x948f2476f7957627u64, 0x6c29804757b6d587u64,
            0x6c0d8eac2d275e5cu64, 0x0f7a0557c6508451u64, 0xea12247067d3e47bu64, 0x69d71cd313abe389u64],
        [0x8a3913d8c63b1e48u64, 0x9b87de4a895e3b6du64, 0x2ead80d468eafa63u64, 0x67820f4821cb2c33u64,
            0x28b982904dc8ae98u64, 0x4942114130ea55d4u64, 0xec474892b255f536u64, 0xe13cf4ba930a25c7u64,
            0x4c45db278a7f9b56u64, 0x0eaf976349bdfc9eu64, 0xcd80aa267dc29f58u64, 0xda2eeb9d8c8bc080u64,
            0x3a37d5f8e881798au64, 0x717ad1ddad6739f4u64, 0x94d375a4bdd3b4a9u64, 0x7f734298ba3f6c97u64],
        [0x17aa003e964bd16fu64, 0x43d5157a052e6a63u64, 0x0bef970c8d5e228au64, 0x61c3b3f2591234e9u64,
            0x1e806f53c1a01d89u64, 0x806d2bea6b05a92au64, 0xa6ba7520dbcc8e58u64, 0xf73bf8ba763a0fa9u64,
            0x694ae34105e66901u64, 0x5ae66f2e8e8ab546u64, 0x243c84c1d0a74710u64, 0x99c15a2db1716e3bu64,
            0x56f8b19decf657cfu64, 0x56b116577c8806a7u64, 0xfb1785e6dffcc2e3u64, 0x4bdd8ccc78465a54u64]
    ]

    protected let state: Array<UInt64> = Array<UInt64>(16, repeat: 0)

    public init(hashSize: HashSize) {
        super(hashSize.getInt(), 128, bufferSize: 64)
        //initialize
    }

    protected override func transformBlock(data: Array<UInt8>, index: Int) {
        var data_ = convertBytesToUInt64s(data, index: index, length: 64)

        var c_2_1 = 0x5555555555555555u64
        var c_2_2 = 0xaaaaaaaaaaaaaaaau64
        var c_4_1 = 0x3333333333333333u64
        var c_4_2 = 0xccccccccccccccccu64
        var c_8_1 = 0x0f0f0f0f0f0f0f0fu64
        var c_8_2 = 0xf0f0f0f0f0f0f0f0u64
        var c_16_1 = 0x00ff00ff00ff00ffu64
        var c_16_2 = 0xff00ff00ff00ff00u64
        var c_32_1 = 0x0000ffff0000ffffu64
        var c_32_2 = 0xffff0000ffff0000u64

        var m0 = state[0] ^ data_[0]
        var m1 = state[1] ^ data_[1]
        var m2 = state[2] ^ data_[2]
        var m3 = state[3] ^ data_[3]
        var m4 = state[4] ^ data_[4]
        var m5 = state[5] ^ data_[5]
        var m6 = state[6] ^ data_[6]
        var m7 = state[7] ^ data_[7]

        var m8 = state[8]
        var m9 = state[9]
        var m10 = state[10]
        var m11 = state[11]
        var m12 = state[12]
        var m13 = state[13]
        var m14 = state[14]
        var m15 = state[15]

        var t0: UInt64 = 0
        var t1: UInt64 = 0

        for (r in 0..42 where r % 7 == 0) {
            m12 = !m12
            m14 = !m14
            m0 ^= !m8 & s_bitslices[r * 4]
            m2 ^= !m10 & s_bitslices[r * 4 + 2]
            t0 = s_bitslices[r * 4] ^ (m0 & m4)
            t1 = s_bitslices[r * 4 + 2] ^ (m2 & m6)
            m0 ^= m8 & m12
            m2 ^= m10 & m14
            m12 ^= !m4 & m8
            m14 ^= !m6 & m10
            m4 ^= m0 & m8
            m6 ^= m2 & m10
            m8 ^= m0 & !m12
            m10 ^= m2 & !m14
            m0 ^= m4 | m12
            m2 ^= m6 | m14
            m12 ^= m4 & m8
            m14 ^= m6 & m10
            m4 ^= t0 & m0
            m6 ^= t1 & m2
            m8 ^= t0
            m10 ^= t1

            m2 ^= m4
            m6 ^= m8
            m10 ^= m0 ^ m12
            m14 ^= m0
            m0 ^= m6
            m4 ^= m10
            m8 ^= m2 ^ m14
            m12 ^= m2

            m2 = ((m2 & c_2_1) << 1) | ((m2 & c_2_2) >> 1)
            m6 = ((m6 & c_2_1) << 1) | ((m6 & c_2_2) >> 1)
            m10 = ((m10 & c_2_1) << 1) | ((m10 & c_2_2) >> 1)
            m14 = ((m14 & c_2_1) << 1) | ((m14 & c_2_2) >> 1)

            m13 = !m13
            m15 = !m15
            m1 ^= !m9 & s_bitslices[r * 4 + 1]
            m3 ^= !m11 & s_bitslices[r * 4 + 1 + 2]
            t0 = s_bitslices[r * 4 + 1] ^ (m1 & m5)
            t1 = s_bitslices[r * 4 + 1 + 2] ^ (m3 & m7)
            m1 ^= m9 & m13
            m3 ^= m11 & m15
            m13 ^= !m5 & m9
            m15 ^= !m7 & m11
            m5 ^= m1 & m9
            m7 ^= m3 & m11
            m9 ^= m1 & !m13
            m11 ^= m3 & !m15
            m1 ^= m5 | m13
            m3 ^= m7 | m15
            m13 ^= m5 & m9
            m15 ^= m7 & m11
            m5 ^= t0 & m1
            m7 ^= t1 & m3
            m9 ^= t0
            m11 ^= t1

            m3 ^= m5
            m7 ^= m9
            m11 ^= m1 ^ m13
            m15 ^= m1
            m1 ^= m7
            m5 ^= m11
            m9 ^= m3 ^ m15
            m13 ^= m3

            m3 = ((m3 & c_2_1) << 1) | ((m3 & c_2_2) >> 1)
            m7 = ((m7 & c_2_1) << 1) | ((m7 & c_2_2) >> 1)
            m11 = ((m11 & c_2_1) << 1) | ((m11 & c_2_2) >> 1)
            m15 = ((m15 & c_2_1) << 1) | ((m15 & c_2_2) >> 1)

            m12 = !m12
            m14 = !m14
            m0 ^= !m8 & s_bitslices[(r + 1) * 4]
            m2 ^= !m10 & s_bitslices[(r + 1) * 4 + 2]
            t0 = s_bitslices[(r + 1) * 4] ^ (m0 & m4)
            t1 = s_bitslices[(r + 1) * 4 + 2] ^ (m2 & m6)
            m0 ^= m8 & m12
            m2 ^= m10 & m14
            m12 ^= !m4 & m8
            m14 ^= !m6 & m10
            m4 ^= m0 & m8
            m6 ^= m2 & m10
            m8 ^= m0 & !m12
            m10 ^= m2 & !m14
            m0 ^= m4 | m12
            m2 ^= m6 | m14
            m12 ^= m4 & m8
            m14 ^= m6 & m10
            m4 ^= t0 & m0
            m6 ^= t1 & m2
            m8 ^= t0
            m10 ^= t1

            m2 ^= m4
            m6 ^= m8
            m10 ^= m0 ^ m12
            m14 ^= m0
            m0 ^= m6
            m4 ^= m10
            m8 ^= m2 ^ m14
            m12 ^= m2

            m2 = ((m2 & c_4_1) << 2) | ((m2 & c_4_2) >> 2)
            m6 = ((m6 & c_4_1) << 2) | ((m6 & c_4_2) >> 2)
            m10 = ((m10 & c_4_1) << 2) | ((m10 & c_4_2) >> 2)
            m14 = ((m14 & c_4_1) << 2) | ((m14 & c_4_2) >> 2)

            m13 = !m13
            m15 = !m15
            m1 ^= !m9 & s_bitslices[(r + 1) * 4 + 1]
            m3 ^= !m11 & s_bitslices[(r + 1) * 4 + 1 + 2]
            t0 = s_bitslices[(r + 1) * 4 + 1] ^ (m1 & m5)
            t1 = s_bitslices[(r + 1) * 4 + 1 + 2] ^ (m3 & m7)
            m1 ^= m9 & m13
            m3 ^= m11 & m15
            m13 ^= !m5 & m9
            m15 ^= !m7 & m11
            m5 ^= m1 & m9
            m7 ^= m3 & m11
            m9 ^= m1 & !m13
            m11 ^= m3 & !m15
            m1 ^= m5 | m13
            m3 ^= m7 | m15
            m13 ^= m5 & m9
            m15 ^= m7 & m11
            m5 ^= t0 & m1
            m7 ^= t1 & m3
            m9 ^= t0
            m11 ^= t1

            m3 ^= m5
            m7 ^= m9
            m11 ^= m1 ^ m13
            m15 ^= m1
            m1 ^= m7
            m5 ^= m11
            m9 ^= m3 ^ m15
            m13 ^= m3

            m3 = ((m3 & c_4_1) << 2) | ((m3 & c_4_2) >> 2)
            m7 = ((m7 & c_4_1) << 2) | ((m7 & c_4_2) >> 2)
            m11 = ((m11 & c_4_1) << 2) | ((m11 & c_4_2) >> 2)
            m15 = ((m15 & c_4_1) << 2) | ((m15 & c_4_2) >> 2)

            m12 = !m12
            m14 = !m14
            m0 ^= !m8 & s_bitslices[(r + 2) * 4]
            m2 ^= !m10 & s_bitslices[(r + 2) * 4 + 2]
            t0 = s_bitslices[(r + 2) * 4] ^ (m0 & m4)
            t1 = s_bitslices[(r + 2) * 4 + 2] ^ (m2 & m6)
            m0 ^= m8 & m12
            m2 ^= m10 & m14
            m12 ^= !m4 & m8
            m14 ^= !m6 & m10
            m4 ^= m0 & m8
            m6 ^= m2 & m10
            m8 ^= m0 & !m12
            m10 ^= m2 & !m14
            m0 ^= m4 | m12
            m2 ^= m6 | m14
            m12 ^= m4 & m8
            m14 ^= m6 & m10
            m4 ^= t0 & m0
            m6 ^= t1 & m2
            m8 ^= t0
            m10 ^= t1

            m2 ^= m4
            m6 ^= m8
            m10 ^= m0 ^ m12
            m14 ^= m0
            m0 ^= m6
            m4 ^= m10
            m8 ^= m2 ^ m14
            m12 ^= m2

            m2 = ((m2 & c_8_1) << 4) | ((m2 & c_8_2) >> 4)
            m6 = ((m6 & c_8_1) << 4) | ((m6 & c_8_2) >> 4)
            m10 = ((m10 & c_8_1) << 4) | ((m10 & c_8_2) >> 4)
            m14 = ((m14 & c_8_1) << 4) | ((m14 & c_8_2) >> 4)

            m13 = !m13
            m15 = !m15
            m1 ^= !m9 & s_bitslices[(r + 2) * 4 + 1]
            m3 ^= !m11 & s_bitslices[(r + 2) * 4 + 1 + 2]
            t0 = s_bitslices[(r + 2) * 4 + 1] ^ (m1 & m5)
            t1 = s_bitslices[(r + 2) * 4 + 1 + 2] ^ (m3 & m7)
            m1 ^= m9 & m13
            m3 ^= m11 & m15
            m13 ^= !m5 & m9
            m15 ^= !m7 & m11
            m5 ^= m1 & m9
            m7 ^= m3 & m11
            m9 ^= m1 & !m13
            m11 ^= m3 & !m15
            m1 ^= m5 | m13
            m3 ^= m7 | m15
            m13 ^= m5 & m9
            m15 ^= m7 & m11
            m5 ^= t0 & m1
            m7 ^= t1 & m3
            m9 ^= t0
            m11 ^= t1

            m3 ^= m5
            m7 ^= m9
            m11 ^= m1 ^ m13
            m15 ^= m1
            m1 ^= m7
            m5 ^= m11
            m9 ^= m3 ^ m15
            m13 ^= m3

            m3 = ((m3 & c_8_1) << 4) | ((m3 & c_8_2) >> 4)
            m7 = ((m7 & c_8_1) << 4) | ((m7 & c_8_2) >> 4)
            m11 = ((m11 & c_8_1) << 4) | ((m11 & c_8_2) >> 4)
            m15 = ((m15 & c_8_1) << 4) | ((m15 & c_8_2) >> 4)

            m12 = !m12
            m14 = !m14
            m0 ^= !m8 & s_bitslices[(r + 3) * 4]
            m2 ^= !m10 & s_bitslices[(r + 3) * 4 + 2]
            t0 = s_bitslices[(r + 3) * 4] ^ (m0 & m4)
            t1 = s_bitslices[(r + 3) * 4 + 2] ^ (m2 & m6)
            m0 ^= m8 & m12
            m2 ^= m10 & m14
            m12 ^= !m4 & m8
            m14 ^= !m6 & m10
            m4 ^= m0 & m8
            m6 ^= m2 & m10
            m8 ^= m0 & !m12
            m10 ^= m2 & !m14
            m0 ^= m4 | m12
            m2 ^= m6 | m14
            m12 ^= m4 & m8
            m14 ^= m6 & m10
            m4 ^= t0 & m0
            m6 ^= t1 & m2
            m8 ^= t0
            m10 ^= t1

            m2 ^= m4
            m6 ^= m8
            m10 ^= m0 ^ m12
            m14 ^= m0
            m0 ^= m6
            m4 ^= m10
            m8 ^= m2 ^ m14
            m12 ^= m2

            m2 = ((m2 & c_16_1) << 8) | ((m2 & c_16_2) >> 8)
            m6 = ((m6 & c_16_1) << 8) | ((m6 & c_16_2) >> 8)
            m10 = ((m10 & c_16_1) << 8) | ((m10 & c_16_2) >> 8)
            m14 = ((m14 & c_16_1) << 8) | ((m14 & c_16_2) >> 8)

            m13 = !m13
            m15 = !m15
            m1 ^= !m9 & s_bitslices[(r + 3) * 4 + 1]
            m3 ^= !m11 & s_bitslices[(r + 3) * 4 + 1 + 2]
            t0 = s_bitslices[(r + 3) * 4 + 1] ^ (m1 & m5)
            t1 = s_bitslices[(r + 3) * 4 + 1 + 2] ^ (m3 & m7)
            m1 ^= m9 & m13
            m3 ^= m11 & m15
            m13 ^= !m5 & m9
            m15 ^= !m7 & m11
            m5 ^= m1 & m9
            m7 ^= m3 & m11
            m9 ^= m1 & !m13
            m11 ^= m3 & !m15
            m1 ^= m5 | m13
            m3 ^= m7 | m15
            m13 ^= m5 & m9
            m15 ^= m7 & m11
            m5 ^= t0 & m1
            m7 ^= t1 & m3
            m9 ^= t0
            m11 ^= t1

            m3 ^= m5
            m7 ^= m9
            m11 ^= m1 ^ m13
            m15 ^= m1
            m1 ^= m7
            m5 ^= m11
            m9 ^= m3 ^ m15
            m13 ^= m3

            m3 = ((m3 & c_16_1) << 8) | ((m3 & c_16_2) >> 8)
            m7 = ((m7 & c_16_1) << 8) | ((m7 & c_16_2) >> 8)
            m11 = ((m11 & c_16_1) << 8) | ((m11 & c_16_2) >> 8)
            m15 = ((m15 & c_16_1) << 8) | ((m15 & c_16_2) >> 8)

            m12 = !m12
            m14 = !m14
            m0 ^= !m8 & s_bitslices[(r + 4) * 4]
            m2 ^= !m10 & s_bitslices[(r + 4) * 4 + 2]
            t0 = s_bitslices[(r + 4) * 4] ^ (m0 & m4)
            t1 = s_bitslices[(r + 4) * 4 + 2] ^ (m2 & m6)
            m0 ^= m8 & m12
            m2 ^= m10 & m14
            m12 ^= !m4 & m8
            m14 ^= !m6 & m10
            m4 ^= m0 & m8
            m6 ^= m2 & m10
            m8 ^= m0 & !m12
            m10 ^= m2 & !m14
            m0 ^= m4 | m12
            m2 ^= m6 | m14
            m12 ^= m4 & m8
            m14 ^= m6 & m10
            m4 ^= t0 & m0
            m6 ^= t1 & m2
            m8 ^= t0
            m10 ^= t1

            m2 ^= m4
            m6 ^= m8
            m10 ^= m0 ^ m12
            m14 ^= m0
            m0 ^= m6
            m4 ^= m10
            m8 ^= m2 ^ m14
            m12 ^= m2

            m2 = ((m2 & c_32_1) << 16) | ((m2 & c_32_2) >> 16)
            m6 = ((m6 & c_32_1) << 16) | ((m6 & c_32_2) >> 16)
            m10 = ((m10 & c_32_1) << 16) | ((m10 & c_32_2) >> 16)
            m14 = ((m14 & c_32_1) << 16) | ((m14 & c_32_2) >> 16)

            m13 = !m13
            m15 = !m15
            m1 ^= !m9 & s_bitslices[(r + 4) * 4 + 1]
            m3 ^= !m11 & s_bitslices[(r + 4) * 4 + 1 + 2]
            t0 = s_bitslices[(r + 4) * 4 + 1] ^ (m1 & m5)
            t1 = s_bitslices[(r + 4) * 4 + 1 + 2] ^ (m3 & m7)
            m1 ^= m9 & m13
            m3 ^= m11 & m15
            m13 ^= !m5 & m9
            m15 ^= !m7 & m11
            m5 ^= m1 & m9
            m7 ^= m3 & m11
            m9 ^= m1 & !m13
            m11 ^= m3 & !m15
            m1 ^= m5 | m13
            m3 ^= m7 | m15
            m13 ^= m5 & m9
            m15 ^= m7 & m11
            m5 ^= t0 & m1
            m7 ^= t1 & m3
            m9 ^= t0
            m11 ^= t1

            m3 ^= m5
            m7 ^= m9
            m11 ^= m1 ^ m13
            m15 ^= m1
            m1 ^= m7
            m5 ^= m11
            m9 ^= m3 ^ m15
            m13 ^= m3

            m3 = ((m3 & c_32_1) << 16) | ((m3 & c_32_2) >> 16)
            m7 = ((m7 & c_32_1) << 16) | ((m7 & c_32_2) >> 16)
            m11 = ((m11 & c_32_1) << 16) | ((m11 & c_32_2) >> 16)
            m15 = ((m15 & c_32_1) << 16) | ((m15 & c_32_2) >> 16)

            m12 = !m12
            m14 = !m14
            m0 ^= !m8 & s_bitslices[(r + 5) * 4]
            m2 ^= !m10 & s_bitslices[(r + 5) * 4 + 2]
            t0 = s_bitslices[(r + 5) * 4] ^ (m0 & m4)
            t1 = s_bitslices[(r + 5) * 4 + 2] ^ (m2 & m6)
            m0 ^= m8 & m12
            m2 ^= m10 & m14
            m12 ^= !m4 & m8
            m14 ^= !m6 & m10
            m4 ^= m0 & m8
            m6 ^= m2 & m10
            m8 ^= m0 & !m12
            m10 ^= m2 & !m14
            m0 ^= m4 | m12
            m2 ^= m6 | m14
            m12 ^= m4 & m8
            m14 ^= m6 & m10
            m4 ^= t0 & m0
            m6 ^= t1 & m2
            m8 ^= t0
            m10 ^= t1

            m2 ^= m4
            m6 ^= m8
            m10 ^= m0 ^ m12
            m14 ^= m0
            m0 ^= m6
            m4 ^= m10
            m8 ^= m2 ^ m14
            m12 ^= m2

            m2 = (m2 << 32) | (m2 >> 32)
            m6 = (m6 << 32) | (m6 >> 32)
            m10 = (m10 << 32) | (m10 >> 32)
            m14 = (m14 << 32) | (m14 >> 32)

            m13 = !m13
            m15 = !m15
            m1 ^= !m9 & s_bitslices[(r + 5) * 4 + 1]
            m3 ^= !m11 & s_bitslices[(r + 5) * 4 + 1 + 2]
            t0 = s_bitslices[(r + 5) * 4 + 1] ^ (m1 & m5)
            t1 = s_bitslices[(r + 5) * 4 + 1 + 2] ^ (m3 & m7)
            m1 ^= m9 & m13
            m3 ^= m11 & m15
            m13 ^= !m5 & m9
            m15 ^= !m7 & m11
            m5 ^= m1 & m9
            m7 ^= m3 & m11
            m9 ^= m1 & !m13
            m11 ^= m3 & !m15
            m1 ^= m5 | m13
            m3 ^= m7 | m15
            m13 ^= m5 & m9
            m15 ^= m7 & m11
            m5 ^= t0 & m1
            m7 ^= t1 & m3
            m9 ^= t0
            m11 ^= t1

            m3 ^= m5
            m7 ^= m9
            m11 ^= m1 ^ m13
            m15 ^= m1
            m1 ^= m7
            m5 ^= m11
            m9 ^= m3 ^ m15
            m13 ^= m3

            m3 = (m3 << 32) | (m3 >> 32)
            m7 = (m7 << 32) | (m7 >> 32)
            m11 = (m11 << 32) | (m11 >> 32)
            m15 = (m15 << 32) | (m15 >> 32)

            m12 = !m12
            m14 = !m14
            m0 ^= !m8 & s_bitslices[(r + 6) * 4]
            m2 ^= !m10 & s_bitslices[(r + 6) * 4 + 2]
            t0 = s_bitslices[(r + 6) * 4] ^ (m0 & m4)
            t1 = s_bitslices[(r + 6) * 4 + 2] ^ (m2 & m6)
            m0 ^= m8 & m12
            m2 ^= m10 & m14
            m12 ^= !m4 & m8
            m14 ^= !m6 & m10
            m4 ^= m0 & m8
            m6 ^= m2 & m10
            m8 ^= m0 & !m12
            m10 ^= m2 & !m14
            m0 ^= m4 | m12
            m2 ^= m6 | m14
            m12 ^= m4 & m8
            m14 ^= m6 & m10
            m4 ^= t0 & m0
            m6 ^= t1 & m2
            m8 ^= t0
            m10 ^= t1

            m2 ^= m4
            m6 ^= m8
            m10 ^= m0 ^ m12
            m14 ^= m0
            m0 ^= m6
            m4 ^= m10
            m8 ^= m2 ^ m14
            m12 ^= m2

            m13 = !m13
            m15 = !m15
            m1 ^= !m9 & s_bitslices[(r + 6) * 4 + 1]
            m3 ^= !m11 & s_bitslices[(r + 6) * 4 + 1 + 2]
            t0 = s_bitslices[(r + 6) * 4 + 1] ^ (m1 & m5)
            t1 = s_bitslices[(r + 6) * 4 + 1 + 2] ^ (m3 & m7)
            m1 ^= m9 & m13
            m3 ^= m11 & m15
            m13 ^= !m5 & m9
            m15 ^= !m7 & m11
            m5 ^= m1 & m9
            m7 ^= m3 & m11
            m9 ^= m1 & !m13
            m11 ^= m3 & !m15
            m1 ^= m5 | m13
            m3 ^= m7 | m15
            m13 ^= m5 & m9
            m15 ^= m7 & m11
            m5 ^= t0 & m1
            m7 ^= t1 & m3
            m9 ^= t0
            m11 ^= t1

            m3 ^= m5
            m7 ^= m9
            m11 ^= m1 ^ m13
            m15 ^= m1
            m1 ^= m7
            m5 ^= m11
            m9 ^= m3 ^ m15
            m13 ^= m3

            t0 = m2
            m2 = m3
            m3 = t0
            t0 = m6
            m6 = m7
            m7 = t0
            t0 = m10
            m10 = m11
            m11 = t0
            t0 = m14
            m14 = m15
            m15 = t0
        }

        state[0] = m0
        state[1] = m1
        state[2] = m2
        state[3] = m3
        state[4] = m4
        state[5] = m5
        state[6] = m6
        state[7] = m7

        state[8] = m8 ^ data_[0]
        state[9] = m9 ^ data_[1]
        state[10] = m10 ^ data_[2]
        state[11] = m11 ^ data_[3]
        state[12] = m12 ^ data_[4]
        state[13] = m13 ^ data_[5]
        state[14] = m14 ^ data_[6]
        state[15] = m15 ^ data_[7]
    }

    protected override func finish() {
        var bits = processedBytes * 8;

        var padindex = 56;

        if (processedBytes % 64 != 0) {
            padindex += buffer.capacity - buffer.position
        }

        var pad = Array<Byte>(padindex + 8, repeat: 0);

        pad[0] = 0x80

        convertUInt64ToBytesSwapOrder(bits, pad, padindex);
        padindex += 8

        transformBytes(pad, 0, padindex);
    }

    protected override func getResult(): Array<UInt8> {
        convertUInt64sToBytes(state, 8, 8)[(64 - hashSize)..64]
    }

    public override func initialize() {
        s_initial_states[match (hashSize) {
                case 28 => 0
                case 32 => 1
                case 48 => 2
                case 64 => 3
                case _ => throw Exception("Invalid hash size")
            }].copyTo(state, 0, 0, state.size);

        super.initialize();
    }
}
