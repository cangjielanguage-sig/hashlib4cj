package hashlib4cj.crypto.sha3.skein

import hashlib4cj.*
import hashlib4cj.toolkit.*

public abstract class SkeinBase <: BlockHash & ICryptoNotBuildIn {
    //#region 常量定义
    private static let SKEIN_IV_224: Array<UInt64> = [
        0xB80929699AE0F431,
        0xD340DC14A06929DC,
        0xAE866594BDE4DC5A,
        0x339767C25A60EA1D
    ]

    private static let SKEIN_IV_256: Array<UInt64> = [
        0x388512680E660046,
        0x4B72D5DEC5A8FF01,
        0x281A9298CA5EB3A5,
        0x54CA5249F46070C4
    ]

    private static let SKEIN_IV_384: Array<UInt64> = [
        0xE5BF4D02BA62494C,
        0x7AA1EABCC3E6FC68,
        0xBBE5FC26E1038C5A,
        0x53C9903E8F88E9FA,
        0xF30D8DDDFB940C83,
        0x500FDA3C4865ABEC,
        0x2226C67F745BC5E7,
        0x015DA80077C639F7
    ]

    private static let SKEIN_IV_512: Array<UInt64> = [
        0xA8D47980544A6E32,
        0x847511533E9B1A8A,
        0x6FAEE870D8E81A00,
        0x58B0D9D6CB557F92,
        0x9BBC0051DAC1D4E9,
        0xB744E2B1D189E7CA,
        0x979350FA709C5EF3,
        0x0350125A92067BCD
    ]
    //#endregion

    protected var flags: UInt64 = 0
    protected let state: Array<UInt64> = Array<UInt64>(8, repeat: 0)

    public init(hashSize: HashSize, blockSize: Int) {
        super(hashSize.getInt(), blockSize)
        //initialize()
    }

    
    protected override func finish() {
        flags |= 0x8000000000000000

        transformBlock(buffer.getBytesZeroPadded(), 0)

        processedBytes = 8
        flags = 0xff00000000000000

        transformBlock(buffer.getBytesZeroPadded(), 0)
    }

    
    protected override func getResult(): Array<UInt8> {
        //TODO 检查一下
        return convertUInt64sToBytes(state, 0, blockSize / 8)[0..hashSize]
    }

    
    public override func initialize() {
        flags = 0x7000000000000000

        match (hashSize) {
            case 28 => SKEIN_IV_224
            case 32 => SKEIN_IV_256
            case 48 => SKEIN_IV_384
            case 64 => SKEIN_IV_512
            case _ => Array<UInt64>()
        }.copyTo(state, 0, 0, state.size)

        super.initialize()
    }

    
    public override func transformBytes(a_data: Array<UInt8>, a_index: Int, a_length: Int) {
        // Debug.assert(a_index >= 0)
        // Debug.assert(a_length >= 0)
        // Debug.assert(a_index + a_length <= a_data.size)

        if (a_length == 0) {
            return
        }

        if (buffer.isFull) {
            transformBlock(buffer.getBytes(), 0)
        }

        if (a_length + buffer.position > blockSize) {
            //TODO buffer 
            // if (buffer.feed(a_data, ref a_index, ref a_length, ref processedBytes)) {
            //     transformBlock(buffer.getBytes(), 0)
            // }
        }

        // while (a_length > blockSize) {
        //     processedBytes += UInt(blockSize)
        //     transformBlock(a_data, a_index)
        //     a_length -= blockSize
        //     a_index += blockSize
        // }

        // if (a_length > 0) {
        //     buffer.feed(a_data, ref a_index, ref a_length, ref processedBytes)
        // }
    }
}