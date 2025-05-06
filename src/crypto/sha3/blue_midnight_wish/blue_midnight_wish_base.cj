package hashlib4cj.crypto.sha3.blue_midnight_wish

import hashlib4cj.*
import hashlib4cj.toolkit.*

internal abstract class BlueMidnightWishBase <: BlockHash & ICryptoNotBuildIn {
    public init(hashSize: HashSize,blockSize: Int64) {
        super(hashSize.getInt(),blockSize)
    }

    public override open func initialize(): Unit {
        super.initialize()
    }

    protected override func finish(): Unit {
        let bits = processedBytes * 8
        var padIndex = blockSize - buffer.position - 8
        if (buffer.position >= blockSize - 8) {
            padIndex += blockSize
        }
        var pad = Array<UInt8>(padIndex + 8, repeat: 0)
        pad[0] = 0x80
        pad = convertUInt64ToBytes(bits, pad, padIndex)
        padIndex += 8
        transformBytes(pad,0,padIndex)
        finalCompression()
    }

    protected func finalCompression() : Unit
}
