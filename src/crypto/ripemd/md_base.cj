package hashlib4cj.crypto.ripemd

import hashlib4cj.*
import hashlib4cj.toolkit.*

internal abstract class MDBase <: BlockHash & ICryptoNotBuildIn {
    protected let C1 = 0x50a28be6u32
    protected let C2 = 0x5a827999u32
    protected let C3 = 0x5c4dd124u32
    protected let C4 = 0x6ed9eba1u32
    protected let C5 = 0x6d703ef3u32
    protected let C6 = 0x8f1bbcdcu32
    protected let C7 = 0x7a6d76e9u32
    protected let C8 = 0xa953fd4eu32

    protected var state: Array<UInt32>

    protected init(stateLength: Int, hashSize: Int) {
        super(hashSize, 64)
        state = Array<UInt32>(stateLength, repeat: 0u32)
        // initialize()
    }

    public open override func initialize() {
        state[0] = 0x67452301u32
        state[1] = 0xefcdab89u32
        state[2] = 0x98badcfeu32
        state[3] = 0x10325476u32
        super.initialize()
    }

    protected override func getResult(): Array<Byte> {
        return convertUInt32sToBytes(state)
    }

    protected override func finish() {
        let bits = processedBytes * 8u64
        let padIndex = match (buffer.position < 56) {
            case true => 56 - buffer.position
            case false => 120 - buffer.position
        }
        var pad = Array<Byte>(padIndex + 8, repeat: 0)

        pad[0] = 0x80
        convertUInt64ToBytes(bits, pad, padIndex)
        
        transformBytes(pad, 0, padIndex + 8)
    }
}