package hashlib4cj.hash32

import hashlib4cj.*

public class RS <: Hash & IHash32 & IBlockHash {
    private let B: UInt32 = 378551
    private var a: UInt32 = 63689
    private var currentHash: UInt32 = 0

    public init() {
        super(4, 1)
    }

    public override func initialize(): Unit {
        currentHash = 0
        a = 63689
    }

    public override func transformBytes(bytes: Array<UInt8>, index: Int, length: Int): Unit {
        // debug.assert(index >= 0 && length >= 0)
        // debug.assert(index + length <= bytes.size)
        var currentIndex = index
        for (_ in index..(index + length)) {
            let hashTemp = UInt64(currentHash) * UInt64(a) + UInt64(bytes[currentIndex])
            let aTemp = UInt64(a) * UInt64(B)

            currentHash = UInt32(hashTemp & 0xFFFFFFFF)
            a = UInt32(aTemp & 0xFFFFFFFF)
            currentIndex += 1
        }
    }

    public override func transformFinal(): HashResult {
        return HashResult(currentHash)
    }
}
