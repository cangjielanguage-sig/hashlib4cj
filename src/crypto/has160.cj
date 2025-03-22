package hashlib4cj.crypto

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class HAS160 <: BlockHash & ICryptoNotBuildIn {
    //#region 常量定义
    private static let rot: Array<Int> = [5, 11, 7, 15, 6, 13, 8, 14, 7, 12, 9, 11, 8, 15, 6, 12, 9, 14, 5, 13]

    private static let tor: Array<Int> = [27, 21, 25, 17, 26, 19, 24, 18, 25, 20, 23, 21, 24, 17, 26, 20, 23, 18, 27, 19]

    private static let index: Array<Int> = [18, 0, 1, 2, 3, 19, 4, 5, 6, 7, 16, 8, 9, 10, 11, 17, 12, 13, 14, 15, 18, 3,
        6, 9, 12, 19, 15, 2, 5, 8, 16, 11, 14, 1, 4, 17, 7, 10, 13, 0, 18, 12, 5, 14, 7, 19, 0, 9, 2, 11, 16, 4, 13, 6,
        15, 17, 8, 1, 10, 3, 18, 7, 2, 13, 8, 19, 3, 14, 9, 4, 16, 15, 10, 5, 0, 17, 11, 6, 1, 12]
    //#endregion

    private let hash: Array<UInt32> = Array<UInt32>(5, repeat: 0)

    public init() {
        super(20, 64)
        initialize()
    }

    @OverflowWrapping
    protected override func finish() {
        let bits = UInt64(processedBytes) * 8
        var padIndex = 56 - buffer.position

        if (padIndex <= 0) {
            padIndex = 120 - buffer.position
        }

        var pad = Array<UInt8>(padIndex + 8, repeat: 0)
        pad[0] = 0x80

        convertUInt64ToBytes(bits, pad, padIndex)
        padIndex += 8

        transformBytes(pad, 0, padIndex)
    }

    protected override func getResult(): Array<UInt8> {
        return convertUInt32sToBytes(hash)
    }
    
    @OverflowWrapping
    protected override func transformBlock(inputData: Array<UInt8>, _index: Int) {
        var A = hash[0]
        var B = hash[1]
        var C = hash[2]
        var D = hash[3]
        var E = hash[4]

        let _data = Array<UInt32>(20, repeat: 0)
        //TODO
        convertBytesToUInt32s(inputData, _index, blockSize, _data)

        _data[16] = _data[0] ^ _data[1] ^ _data[2] ^ _data[3]
        _data[17] = _data[4] ^ _data[5] ^ _data[6] ^ _data[7]
        _data[18] = _data[8] ^ _data[9] ^ _data[10] ^ _data[11]
        _data[19] = _data[12] ^ _data[13] ^ _data[14] ^ _data[15]

        for (r in 0..20) {
            let T = _data[index[r]] + ((A << rot[r]) | (A >> tor[r])) + ((B & C) | ((!B) & D)) + E
            E = D
            D = C
            C = (B << 10) | (B >> 22)
            B = A
            A = T
        }

        _data[16] = _data[3] ^ _data[6] ^ _data[9] ^ _data[12]
        _data[17] = _data[2] ^ _data[5] ^ _data[8] ^ _data[15]
        _data[18] = _data[1] ^ _data[4] ^ _data[11] ^ _data[14]
        _data[19] = _data[0] ^ _data[7] ^ _data[10] ^ _data[13]

        for (r in 20..40) {
            let T = _data[index[r]] + 0x5A827999 + ((A << rot[r - 20]) | (A >> tor[r - 20])) + (B ^ C ^ D) + E
            E = D
            D = C
            C = (B << 17) | (B >> 15)
            B = A
            A = T
        }

        _data[16] = _data[5] ^ _data[7] ^ _data[12] ^ _data[14]
        _data[17] = _data[0] ^ _data[2] ^ _data[9] ^ _data[11]
        _data[18] = _data[4] ^ _data[6] ^ _data[13] ^ _data[15]
        _data[19] = _data[1] ^ _data[3] ^ _data[8] ^ _data[10]

        for (r in 40..60) {
            let T = _data[index[r]] + 0x6ED9EBA1 + ((A << rot[r - 40]) | (A >> tor[r - 40])) + (C ^ (B | !D)) + E
            E = D
            D = C
            C = (B << 25) | (B >> 7)
            B = A
            A = T
        }

        _data[16] = _data[2] ^ _data[7] ^ _data[8] ^ _data[13]
        _data[17] = _data[3] ^ _data[4] ^ _data[9] ^ _data[14]
        _data[18] = _data[0] ^ _data[5] ^ _data[10] ^ _data[15]
        _data[19] = _data[1] ^ _data[6] ^ _data[11] ^ _data[12]

        for (r in 60..80) {
            let T = _data[index[r]] + 0x8F1BBCDC + ((A << rot[r - 60]) | (A >> tor[r - 60])) + (B ^ C ^ D) + E
            E = D
            D = C
            C = (B << 30) | (B >> 2)
            B = A
            A = T
        }

        hash[0] += A
        hash[1] += B
        hash[2] += C
        hash[3] += D
        hash[4] += E
    }

    public override func initialize() {
        hash[0] = 0x67452301
        hash[1] = 0xEFCDAB89
        hash[2] = 0x98BADCFE
        hash[3] = 0x10325476
        hash[4] = 0xC3D2E1F0

        super.initialize()
    }
}
